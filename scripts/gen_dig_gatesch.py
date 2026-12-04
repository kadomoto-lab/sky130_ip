"""gen_dig_gatesch: gate-level schematics (and symbols) of the hardened sky130_dig_ip macros, from LibreLane's netlist.

Every macro of sky130_dig_ip (dig_*/dig_*.oas) was hardened with LibreLane; its RTL stays the cell's RTL view. This script
gives a macro a schematic and a symbol so that a consumer can place it in a schematic and Undine can check its layout
with LVS. It writes into the cell folder, libs/sky130_dig_ip/<cell>/ (Undine project format 4):

- `<cell>.sch` (small macros): the final netlist (runs/undine/final/nl/<cell>.nl.v) of the run whose layout was
  imported, one instance of the PDK's sky130_stdcells/<cell>.sym per logical standard cell, every pin on a net label
  (devices/lab_pin.sym, as schgen does: no wires), the instances on a grid grouped as flops / logic / buffers / ties,
  sorted by cell type and instance name (re-running writes the same file). The supplies are the cells' VPWR / VGND
  parameters (VPB = VPWR, VNB = VGND) on the ports VPWR / VGND of the intent's `supplies`.
  Not drawn: fill, decap, tap and antenna-diode cells (pdkprofile.PHYSICAL_CELLS). Undine's standard-cell LVS takes
  their devices out of the layout (and out of the reference when a schematic draws them), so they add nothing to
  compare; fill has no devices at all.
- `<cell>.sym`: Undine's own box symbol (xschem.make_symbol, which sync_symbol draws for a cell without a symbol)
  with the ports in the schematic's order. Buses are one pin per bit, named like the layout's pin labels (`din[7]` ..
  `din[0]`, MSB first, as the netlist declares them); each bit takes its bus's side from the intent; VPWR on N,
  VGND on S (CONVENTIONS.md).
- `--symbol-only` (large macros): only `<cell>.sym`, from the same port list (the netlist's port declarations, read
  without its body), so both kinds of macro look alike.

Port order: the intent's ports in their order (bits MSB first), any port the intent lacks in the netlist's order, then
VPWR, VGND. Port directions from the netlist (input / output / inout -> ipin / opin / iopin).
`assign a = b;` in the netlist (a port driven by a net) joins the two nets under the port's name. Two ports on one net
cannot be drawn with labels (one label names one net): that is reported and the second port is left unconnected.

The netlist is found from notes/harden/<cell>.md (its changeset cs-xxxxxx and the imported / final job), under
changesets/<cs>/evidence/work/runs/<job>/ or ~/undine-projects/.changesets/sky130_ip/<cs>/work/runs/<job>/;
`--netlist PATH` gives it directly.

    pixi run python scripts/gen_dig_gatesch.py dig_crc                 # writes dig_crc/dig_crc.sch and .sym
    pixi run python scripts/gen_dig_gatesch.py dig_ram_sp --symbol-only
    pixi run python scripts/gen_dig_gatesch.py --list                 # every macro: netlist, cell counts, small / large
    pixi run python scripts/gen_dig_gatesch.py --all                  # small: .sch + .sym, large: .sym only
"""
from __future__ import annotations

import argparse
import json
import math
import re
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from schgen import VERSION, cell_file, search_paths, write_cell_file, write_symbol  # noqa: E402

from undine.pdks.pdkprofile import PHYSICAL_CELLS  # noqa: E402
from undine.schematics import xschem  # noqa: E402
from undine.schematics.schematic import sym_pins  # noqa: E402
from undine.schematics.xschem import XComp, XFile, XText  # noqa: E402

PROJECT = Path(__file__).resolve().parent.parent
LIB = "sky130_dig_ip"
LIBDIR = PROJECT / "libs" / LIB
LIMIT = 3000                                  # std cells (all placed but fill / decap) of a "small" macro
PHYSICAL = re.compile(PHYSICAL_CELLS, re.I)
STDLIB = "sky130_fd_sc_hd"
SUPPLY_SIDES = {"VPWR": "N", "VGND": "S"}
JOB = r"\d{8}-\d{6}-[0-9a-f]{4}"


def natural(s: str):
    return [int(t) if t.isdigit() else t for t in re.split(r"(\d+)", s)]


# ------------------------------------------------------------------ where the netlist is


def find_run(cell: str) -> tuple[str, str, Path]:
    """(changeset, job, run dir) of the run whose layout the cell imported (notes/harden/<cell>.md)."""
    notes = PROJECT / "notes" / "harden"
    note = notes / f"{cell}.md"
    if not note.is_file() and cell.endswith("_1k"):        # dig_soc_top_1k is hardened in dig_soc_top's note
        note = notes / f"{cell[:-3]}.md"
    if not note.is_file():
        raise SystemExit(f"{cell}: no note {note}")
    t = note.read_text()
    cs = re.search(r"cs-[0-9a-f]{6}", t)
    m = (re.search(rf"import_layout\(job=({JOB})", t) or re.search(rf"imported job[^0-9]*({JOB})", t)
         or re.search(rf"final run[^0-9]*({JOB})", t) or re.search(rf"({JOB})", t))
    if not cs or not m:
        raise SystemExit(f"{cell}: {note} names no changeset / job")
    for d in (PROJECT / "changesets" / cs.group(0) / "evidence/work/runs" / m.group(1),
              PROJECT.parent / ".changesets" / PROJECT.name / cs.group(0) / "work/runs" / m.group(1)):
        if (d / "runs/undine/final").is_dir():
            return cs.group(0), m.group(1), d
    raise SystemExit(f"{cell}: run {cs.group(0)}/{m.group(1)} not found")


def final_netlist(cell: str) -> Path:
    _, _, d = find_run(cell)
    p = d / "runs/undine/final/nl" / f"{cell}.nl.v"
    if not p.is_file():
        raise SystemExit(f"{cell}: no final netlist {p}")
    return p


# ------------------------------------------------------------------ the netlist


_ID = r"(?:\\\S+|[A-Za-z_][\w$]*)"
_REF = re.compile(rf"\s*({_ID})\s*(\[\s*\d+\s*\])?\s*$")
_DECL = re.compile(r"^\s*(input|output|inout|wire)\s+(?:\[\s*(\d+)\s*:\s*(\d+)\s*\]\s*)?(.*)$", re.S)
_INST = re.compile(rf"^\s*({_ID})\s+({_ID})\s*\((.*)\)\s*$", re.S)
_PIN = re.compile(rf"\.\s*({_ID})\s*\(\s*([^()]*?)\s*\)")


def _unescape(name: str) -> str:
    return name[1:] if name.startswith("\\") else name


def _ref(text: str, where: str) -> str:
    """A net reference (`a`, `a[3]`, `\\a.b[2] `) as a plain name `a[3]`."""
    m = _REF.match(text)
    if not m:
        raise SystemExit(f"{where}: cannot read net reference {text!r} (constants / concatenations are not handled)")
    return _unescape(m.group(1)) + (re.sub(r"\s", "", m.group(2)) if m.group(2) else "")


class Netlist:
    def __init__(self, path: Path, header_only: bool = False):
        text = re.sub(r"//[^\n]*|/\*.*?\*/", " ", path.read_text(), flags=re.S)
        m = re.search(rf"\bmodule\s+({_ID})\s*\((.*?)\)\s*;(.*?)\bendmodule\b", text, re.S)
        if not m:
            raise SystemExit(f"{path}: no module")
        self.module = _unescape(m.group(1))
        self.port_order = [_unescape(p.strip()) for p in m.group(2).split(",") if p.strip()]
        self.ports: dict[str, tuple[str, list[str]]] = {}   # port -> (direction, its bits in declared order)
        self.insts: list[tuple[str, str, dict[str, str]]] = []   # (instance, cell, {pin: net})
        self.assigns: list[tuple[str, str]] = []
        for stmt in m.group(3).split(";"):
            s = stmt.strip()
            if not s:
                continue
            d = _DECL.match(s)
            if d:
                if d.group(1) == "wire":
                    continue
                for name in (_unescape(n.strip()) for n in d.group(4).split(",") if n.strip()):
                    if d.group(2) is None:
                        bits = [name]
                    else:
                        a, b = int(d.group(2)), int(d.group(3))
                        bits = [f"{name}[{i}]" for i in (range(a, b - 1, -1) if a >= b else range(a, b + 1))]
                    self.ports[name] = ({"input": "ipin", "output": "opin"}.get(d.group(1), "iopin"), bits)
                continue
            if header_only:
                continue
            if s.startswith("assign"):
                lhs, rhs = s[len("assign"):].split("=", 1)
                self.assigns.append((_ref(lhs, path.name), _ref(rhs, path.name)))
                continue
            i = _INST.match(s)
            if not i:
                raise SystemExit(f"{path.name}: cannot read statement {s[:120]!r}")
            pins = {_unescape(p): _ref(n, f"{path.name}: {i.group(2)}") for p, n in _PIN.findall(i.group(3)) if n}
            self.insts.append((_unescape(i.group(2)), _unescape(i.group(1)), pins))


def cell_kind(cell: str) -> str:
    """The standard cell's short name: sky130_fd_sc_hd__dfrtp_2 -> dfrtp_2."""
    return cell.split("__", 1)[1] if "__" in cell else cell


def is_physical(cell: str) -> bool:
    return bool(PHYSICAL.search(cell_kind(cell)))


def std_count(nl: Netlist) -> dict:
    """Placed cells by class: logical, tap, diode (std = all but fill / decap, LibreLane's design__instance__count__stdcell)."""
    c = {"logic": 0, "tap": 0, "diode": 0, "fill_decap": 0}
    for _, cell, _ in nl.insts:
        k = cell_kind(cell)
        if not is_physical(cell):
            c["logic"] += 1
        elif k.startswith("tap"):
            c["tap"] += 1
        elif "diode" in k:
            c["diode"] += 1
        else:
            c["fill_decap"] += 1
    c["std"] = c["logic"] + c["tap"] + c["diode"]
    return c


# ------------------------------------------------------------------ ports


def load_intent(cell: str) -> dict:
    p = cell_file(LIBDIR, cell, ".intent.yaml")
    if not p.is_file():
        return {}
    import yaml
    return yaml.safe_load(p.read_text()) or {}


def cell_ports(nl: Netlist, intent: dict) -> tuple[list[tuple[str, str]], dict[str, str], list[str]]:
    """([(port bit, ipin | opin | iopin)] in order, {port bit: side}, the supply ports)."""
    iports = intent.get("ports") or {}
    supplies = list((intent.get("supplies") or {"VPWR": "supply", "VGND": "ground"}).keys())
    names = [n for n in iports if n in nl.ports] + [n for n in nl.port_order if n not in iports and n not in supplies]
    missing = [n for n in iports if n not in nl.ports]
    if missing:
        print(f"  note: intent ports not in the netlist: {missing}")
    ports, sides = [], {}
    for n in names:
        kind, bits = nl.ports[n]
        side = (iports.get(n) or {}).get("side") if isinstance(iports.get(n), dict) else None
        for b in bits:
            ports.append((b, kind))
            if side in xschem.SIDES:
                sides[b] = side
    for s in supplies:
        ports.append((s, "iopin"))
        sides[s] = SUPPLY_SIDES.get(s, "N" if (intent.get("supplies") or {}).get(s) == "supply" else "S")
    return ports, sides, supplies


def supply_nets(supplies: list[str], intent: dict) -> tuple[str, str]:
    roles = intent.get("supplies") or {}
    hi = next((s for s in supplies if roles.get(s) == "supply"), "VPWR")
    lo = next((s for s in supplies if roles.get(s) == "ground"), "VGND")
    return hi, lo


# ------------------------------------------------------------------ the schematic


_GROUPS = [("sequential", re.compile(r"^(df|dl[a-z]*x|dlx|dlr|sdf|edf)")),   # flops / latches (dlygate is a buffer)
           ("tie", re.compile(r"^conb")),
           ("buffers and clock tree", re.compile(r"^(buf|clkbuf|clkdlybuf|dlygate|dlymetal|bufbuf|clkinv|probe)")),
           ("logic", re.compile(r""))]


def group_of(cell: str) -> int:
    k = cell_kind(cell)
    return next(i for i, (_, rx) in enumerate(_GROUPS) if rx.match(k))


class _UF:
    def __init__(self):
        self.p: dict[str, str] = {}

    def find(self, a: str) -> str:
        self.p.setdefault(a, a)
        while self.p[a] != a:
            self.p[a] = self.p[self.p[a]]
            a = self.p[a]
        return a

    def union(self, a: str, b: str) -> None:
        self.p[self.find(a)] = self.find(b)


def _grid10(v: float) -> int:
    return int(math.ceil(v / 10) * 10)


def _safe(name: str) -> str:
    return re.sub(r"[^A-Za-z0-9_]", "_", name)


def build_schematic(cell: str, nl: Netlist, intent: dict) -> tuple[XFile, dict]:
    ports, _sides, supplies = cell_ports(nl, intent)
    hi, lo = supply_nets(supplies, intent)
    port_bits = {p for p, _ in ports}
    problems: list[str] = []

    # nets: an assign joins its two sides under the port's name
    uf = _UF()
    for a, b in nl.assigns:
        uf.union(a, b)
    classes: dict[str, list[str]] = {}
    for n in list(uf.p):
        classes.setdefault(uf.find(n), []).append(n)
    alias: dict[str, str] = {}
    for members in classes.values():
        on_ports = sorted((m for m in members if m in port_bits), key=natural)
        if len(on_ports) > 1:
            problems.append(f"ports {on_ports} are one net in the netlist (assign): only {on_ports[0]} is drawn on it")
        name = on_ports[0] if on_ports else sorted(members, key=natural)[0]
        for m in members:
            alias[m] = name
    used: set[str] = set(port_bits)
    renamed: dict[str, str] = {}

    def net_name(n: str) -> str:
        n = alias.get(n, n)
        if n in port_bits:
            return n
        if n not in renamed:          # an inner net: a plain name (escaped names, hierarchy dots, bit selects)
            base = _safe(n)
            cand, k = base, 1
            while cand in used:
                k += 1
                cand = f"{base}_{k}"
            used.add(cand)
            renamed[n] = cand
        return renamed[n]

    resolver = xschem.SymbolResolver(search_paths(LIBDIR))
    logical = [(i, c, p) for i, c, p in nl.insts if not is_physical(c)]
    skipped = len(nl.insts) - len(logical)
    logical.sort(key=lambda t: (group_of(t[1]), natural(cell_kind(t[1])), natural(t[0])))

    syms = {}
    for _, c, _ in logical:
        if c in syms:
            continue
        if not c.startswith(STDLIB + "__"):
            raise SystemExit(f"{cell}: {c} is not a {STDLIB} cell")
        ref = f"sky130_stdcells/{cell_kind(c)}.sym"
        f = resolver.load(ref, LIBDIR)
        if f is None:
            raise SystemExit(f"{cell}: no symbol {ref}")
        pins = sym_pins(f)
        xs = [v for l in f.lines for v in (l[1], l[3])] + [v for b in f.boxes for v in (b[1], b[3])]
        ys = [v for l in f.lines for v in (l[2], l[4])] + [v for b in f.boxes for v in (b[2], b[4])]
        syms[c] = (ref, pins, (min(xs), min(ys), max(xs), max(ys)))

    # the grid: one pitch for all (the widest symbol plus room for its labels on both sides)
    longest = max([len(net_name(n)) for _, _, p in logical for n in p.values()] + [8])
    lab_w = 20 + 7 * min(longest, 28)
    colw = int(math.ceil((max(b[2] - b[0] for _, _, b in syms.values()) + 2 * lab_w) / 20) * 20)
    rowh_all = int(math.ceil((max(b[3] - b[1] for _, _, b in syms.values()) + 80) / 20) * 20)
    cols = max(1, min(40, math.ceil(math.sqrt(len(logical) * rowh_all / colw * 1.6))))

    comps: list[XComp] = []
    labs: list[XComp] = []
    texts: list[XText] = []
    # ports first, in order (the subcircuit's pin order): inputs left of the grid, the rest right of it
    pin_x = {"ipin": -lab_w - 200, "opin": cols * colw + 160, "iopin": cols * colw + 160}
    rows_at = {"ipin": 0, "opin": 0, "iopin": 0}
    for i, (pname, kind) in enumerate(ports):
        side = "ipin" if kind == "ipin" else "opin"
        y = rows_at[side] * 40
        rows_at[side] += 1
        comps.append(XComp(f"devices/{kind}.sym", pin_x[kind], y, 0, 0, {"name": f"p{i + 1}", "lab": pname}))
    texts.append(XText(f"{cell}: gate-level schematic of its hardened layout (LibreLane final netlist, "
                       f"{len(logical)} logical cells; {skipped} fill / decap / tap / diode cells not drawn). "
                       "Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.",
                       -lab_w - 200, -200, 0, 0, 0.6, 0.6, {}))

    y0, n, k = 0, 0, 0
    stats: dict[str, int] = {}
    for g in range(len(_GROUPS)):
        members = [t for t in logical if group_of(t[1]) == g]
        if not members:
            continue
        rowh = int(math.ceil((max(syms[c][2][3] - syms[c][2][1] for _, c, _ in members) + 80) / 20) * 20)
        texts.append(XText(f"{_GROUPS[g][0]} ({len(members)})", 0, y0 - 60, 0, 0, 0.5, 0.5, {}))
        for j, (iname, c, pins) in enumerate(members):
            ref, spins, (bx0, by0, bx1, by1) = syms[c]
            x = (j % cols) * colw + lab_w + _grid10(-bx0)
            y = y0 + (j // cols) * rowh + _grid10(-by0)
            names = {p.name for p in spins}
            unknown = set(pins) - names
            if unknown:
                raise SystemExit(f"{cell}/{iname}: {ref} has no pin(s) {sorted(unknown)}")
            k += 1
            comps.append(XComp(ref, x, y, 0, 0, {"name": f"x{_safe(iname)}", "VGND": lo, "VNB": lo, "VPB": hi,
                                                 "VPWR": hi, "prefix": f"{STDLIB}__"}))
            stats[cell_kind(c)] = stats.get(cell_kind(c), 0) + 1
            for p in spins:
                net = net_name(pins[p.name]) if p.name in pins else f"nc_{_safe(iname)}_{p.name}"
                px, py = x + p.x, y + p.y
                if abs(p.y) > abs(p.x):
                    rot, flip = (1, 0) if p.y > 0 else (3, 0)
                else:
                    rot, flip = (0, 0) if p.x <= 0 else (0, 1)
                n += 1
                labs.append(XComp("devices/lab_pin.sym", px, py, rot, flip, {"name": f"l{n}", "lab": net}))
        y0 += (math.ceil(len(members) / cols)) * rowh + 160

    names = [c.props["name"] for c in comps if c.sym.startswith("sky130_stdcells/")]
    if len(set(names)) != len(names):
        raise SystemExit(f"{cell}: instance names collide after making them plain")
    f = XFile(version=VERSION)
    f.comps = comps + labs
    f.texts = texts
    return f, {"instances": k, "skipped_physical": skipped, "labels": n, "ports": len(ports), "cols": cols,
               "cells": dict(sorted(stats.items())), "problems": problems}


# ------------------------------------------------------------------ main


def write_sym(cell: str, nl: Netlist, intent: dict) -> Path:
    ports, sides, _ = cell_ports(nl, intent)
    return write_symbol(LIBDIR, cell, ports, sides)


def macros() -> list[str]:
    return sorted(p.stem for p in LIBDIR.glob("dig_*/dig_*.oas") if p.stem == p.parent.name)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("cells", nargs="*")
    ap.add_argument("--symbol-only", action="store_true", help="write only <cell>.sym (large macros)")
    ap.add_argument("--netlist", help="the netlist to read (default: the imported run's final nl.v)")
    ap.add_argument("--list", action="store_true", help="every macro: its netlist and cell counts, small / large")
    ap.add_argument("--all", action="store_true", help="every macro: small ones .sch + .sym, large ones .sym only")
    ap.add_argument("--json", action="store_true", help="--list as JSON")
    a = ap.parse_args()
    if a.list:
        rows = []
        for c in macros():
            cs, job, d = find_run(c)
            cnt = std_count(Netlist(d / "runs/undine/final/nl" / f"{c}.nl.v"))
            met = json.loads((d / "runs/undine/final/metrics.json").read_text())
            std = met.get("design__instance__count__stdcell", cnt["std"])
            rows.append({"cell": c, "changeset": cs, "job": job,
                         "netlist": str((d / "runs/undine/final/nl" / f"{c}.nl.v").relative_to(PROJECT.parent)),
                         "std_cells": std, **cnt, "size": "small" if std <= LIMIT else "large"})
        if a.json:
            print(json.dumps(rows, indent=1))
        else:
            for r in rows:
                print(f"{r['cell']:20s} {r['size']:5s} std={r['std_cells']:6d} logic={r['logic']:6d} tap={r['tap']:5d} "
                      f"diode={r['diode']:4d} fill/decap={r['fill_decap']:6d}  {r['changeset']}/{r['job']}")
        return
    cells = macros() if a.all else a.cells
    if not cells:
        ap.error("name a cell (or --list / --all)")
    for c in cells:
        t0 = time.time()
        path = Path(a.netlist) if a.netlist else final_netlist(c)
        intent = load_intent(c)
        symbol_only = a.symbol_only
        if a.all:
            symbol_only = std_count(Netlist(path))["std"] > LIMIT
        nl = Netlist(path, header_only=symbol_only)
        if nl.module != c:
            raise SystemExit(f"{path}: module {nl.module}, not {c}")
        if not symbol_only:
            f, st = build_schematic(c, nl, intent)
            sch = write_cell_file(LIBDIR, c, ".sch", xschem.dump(f))
            print(f"{c}: {sch.relative_to(PROJECT)}: {st['instances']} cells, {st['labels']} labels, {st['ports']} ports"
                  f" ({st['skipped_physical']} physical cells not drawn)")
            for p in st["problems"]:
                print(f"  PROBLEM: {p}")
        sym = write_sym(c, nl, intent)
        print(f"{c}: {sym.relative_to(PROJECT)} ({time.time() - t0:.1f} s)")


if __name__ == "__main__":
    main()
