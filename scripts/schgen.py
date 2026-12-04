"""schgen: write Undine / Xschem schematics and symbols from a Python description.

Every instance pin gets a net label (devices/lab_pin.sym) at the pin's exact position, so connectivity is fully
drawn (Xschem's own netlister and Undine both see it) without hand-routing wires. Ports are ipin / opin / iopin
symbols whose `lab` is the net name. Undine reads the drawing back into <cell>.netlist.yaml when it sees the file.

Cells are written in Undine's cell folders (project format 4): libs/<lib>/<cell>/<cell>.sch, .sym, .intent.yaml, and
a cell of a project library is placed by its folder path, `<lib>/<cell>/<cell>.sym` (sym_ref). PDK and device symbols
keep their flat references (sky130_fd_pr/nfet_01v8.sym, devices/ipin.sym).

    import sys; sys.path.insert(0, "<project>/scripts"); from schgen import Sch, sym_ref, write_symbol

    s = Sch("ana_ota5t", libdir)                        # libdir: the library folder (libs/<lib>)
    s.port("VDD", "iopin"); s.port("INP", "ipin"); s.port("OUT", "opin")
    s.nfet("M1", d="x", g="INP", s="tail", b="VSS", W=4, L=0.5)
    s.pfet("M3", d="x", g="x", s="VDD", b="VDD", W=4, L=1, nf=2)
    s.inst("sky130_fd_pr/res_xhigh_po_0p35.sym", "R1", {"P": "a", "M": "b", "B": "VSS"},
           L="10", model="res_xhigh_po_0p35", spiceprefix="X", mult="1")
    s.inst(sym_ref("sky130_ana_ip", "ana_ota5t"), "X1", {...})  # a library cell: <lib>/<cell>/<cell>.sym
    s.code("s1", ".param x=1")                          # a code_shown block (testbenches)
    s.write()                                           # writes <libdir>/<cell>/<cell>.sch
    write_symbol(libdir, "ana_ota5t", s.ports, sides={"VDD": "N", "VSS": "S"})

Unknown symbol pins are an error (so a typo does not leave a pin floating); pins left out of `pins` are an error
too unless `allow_open=True`.
"""
from __future__ import annotations

import math
import os
import sys
from pathlib import Path

_UNDINE = Path(os.environ.get("UNDINE_SRC", Path.home() / "oca-gui-ref/upstream/undine-eda")) / "server"
if str(_UNDINE) not in sys.path:
    sys.path.insert(0, str(_UNDINE))

from undine.schematics import xschem  # noqa: E402
from undine.schematics.schematic import sym_pins  # noqa: E402
from undine.schematics.xschem import XComp, XFile, XText  # noqa: E402

try:  # Undine with cell folders (project format 4)
    from undine.store.cellpath import cell_file, sym_ref  # noqa: E402,F401
except ImportError:  # an older Undine checkout (UNDINE_SRC): the same paths, for this project's plain cell names
    def cell_file(lib_path: Path, cell: str, suffix: str) -> Path:
        """lib_path/<cell>/<cell><suffix>, as undine.store.cellpath.cell_file."""
        return Path(lib_path) / cell / f"{cell}{suffix}"

    def sym_ref(lib: str, cell: str) -> str:
        """'<lib>/<cell>/<cell>.sym', as undine.store.cellpath.sym_ref."""
        return f"{lib}/{cell}/{cell}.sym"


def write_cell_file(lib_path: Path | str, cell: str, suffix: str, text: str) -> Path:
    """Write the view `suffix` of `cell` into its cell folder (made when missing); the path written."""
    path = cell_file(Path(lib_path), cell, suffix)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text)
    return path

VERSION = "xschem version=3.4.5 file_version=1.2\n"


def _pdk_xschem() -> Path:
    roots = [os.environ.get("PDK_ROOT", ""), str(Path.home() / ".ciel"), str(Path.home() / ".volare")]
    for r in roots:
        if r and (Path(r) / "sky130A/libs.tech/xschem").is_dir():
            return Path(r) / "sky130A/libs.tech/xschem"
    raise SystemExit("schgen: no sky130A xschem library found (PDK_ROOT, ~/.ciel, ~/.volare)")


def _xschem_lib() -> Path:
    for c in [_UNDINE.parent / ".pixi/envs/default/share/xschem/xschem_library",
              Path(sys.prefix) / "share/xschem/xschem_library",            # the pixi environment running this
              Path("/usr/share/xschem/xschem_library"), Path("/usr/local/share/xschem/xschem_library")]:
        if (c / "devices").is_dir():
            return c
    raise SystemExit("schgen: Xschem's xschem_library (devices/) not found")


def search_paths(libdir: Path) -> list[Path]:
    libdir = Path(libdir).resolve()
    paths = [libdir, libdir.parent, _pdk_xschem(), _xschem_lib()]
    proj = libdir.parent.parent
    if (proj / ".undine/deps").is_dir():
        paths.append(proj / ".undine/deps")
    return paths


def _project_libs(libdir: Path) -> set[Path]:
    """The library folders next to `libdir` (libs/*): the ones whose cells are placed by their folder path."""
    return {p.resolve() for p in Path(libdir).parent.iterdir() if p.is_dir()}


FET_DEFAULT = dict(nf="1", ad="'int((nf+1)/2) * W/nf * 0.29'", pd="'2*int((nf+1)/2) * (W/nf + 0.29)'",
                   as_="'int((nf+2)/2) * W/nf * 0.29'", ps="'2*int((nf+2)/2) * (W/nf + 0.29)'",
                   nrd="'0.29 / W'", nrs="'0.29 / W'", sa="0", sb="0", sd="0", mult="1", spiceprefix="X")


class Sch:
    COLW, ROWH = 400, 320

    def __init__(self, cell: str, libdir: Path | str, cols: int | None = None):
        self.cell = cell
        self.libdir = Path(libdir)
        self.resolver = xschem.SymbolResolver(search_paths(self.libdir))
        self.ports: list[tuple[str, str]] = []
        self.items: list[tuple[str, str, dict, dict, bool]] = []   # sym, name, pins, props, allow_open
        self.codes: list[tuple[str, str, str]] = []
        self.cols = cols

    # ---- description
    def port(self, name: str, kind: str = "iopin") -> None:
        assert kind in ("ipin", "opin", "iopin"), kind
        self.ports.append((name, kind))

    def inst(self, sym: str, name: str, pins: dict[str, str], allow_open: bool = False, **props) -> None:
        parts = sym.split("/")
        if len(parts) == 2 and (self.libdir.parent / parts[0]).resolve() in _project_libs(self.libdir):
            raise SystemExit(f"schgen: {self.cell}/{name}: {sym} is the flat reference of the layout before cell "
                             f"folders; place the cell as {sym_ref(parts[0], parts[1][:-4])} (sym_ref)")
        if "as_" in props:
            props["as"] = props.pop("as_")
        self.items.append((sym, name, dict(pins), {k: str(v) for k, v in props.items()}, allow_open))

    def _fet(self, kind: str, name, d, g, s, b, W, L, nf=1, mult=1, model=None, **extra):
        model = model or kind
        p = dict(FET_DEFAULT)
        p.update(W=str(W), L=str(L), nf=str(nf), mult=str(mult), model=model)
        p.update({k: str(v) for k, v in extra.items()})
        p["as"] = p.pop("as_")
        self.items.append((f"sky130_fd_pr/{kind}.sym", name, {"D": d, "G": g, "S": s, "B": b}, p, False))

    def nfet(self, name, d, g, s, b="VSS", W=1, L=0.15, nf=1, mult=1, model="nfet_01v8", **kw):
        sym = {"nfet_01v8": "nfet_01v8", "nfet_01v8_lvt": "nfet_01v8_lvt", "nfet_g5v0d10v5": "nfet_g5v0d10v5",
               "nfet_03v3_nvt": "nfet_03v3_nvt", "nfet_05v0_nvt": "nfet_05v0_nvt"}[model]
        self._fet(sym, name, d, g, s, b, W, L, nf, mult, model, **kw)

    def pfet(self, name, d, g, s, b="VDD", W=1, L=0.15, nf=1, mult=1, model="pfet_01v8", **kw):
        sym = {"pfet_01v8": "pfet_01v8", "pfet_01v8_lvt": "pfet_01v8_lvt", "pfet_01v8_hvt": "pfet_01v8_hvt",
               "pfet_g5v0d10v5": "pfet_g5v0d10v5"}[model]
        self._fet(sym, name, d, g, s, b, W, L, nf, mult, model, **kw)

    def code(self, name: str, text: str, shown: bool = True) -> None:
        self.codes.append((name, text, "devices/code_shown.sym" if shown else "devices/code.sym"))

    # ---- drawing
    def build(self) -> XFile:
        f = XFile(version=VERSION)
        comps: list[XComp] = []
        n = 0
        # ports first, in order: the subcircuit's pin order
        for i, (pname, kind) in enumerate(self.ports):
            comps.append(XComp(f"devices/{kind}.sym", -300 if kind == "ipin" else -160, i * 30, 0,
                               0, {"name": f"p{i + 1}", "lab": pname}))
        cols = self.cols or max(1, math.ceil(math.sqrt(max(1, len(self.items)))))
        labs: list[XComp] = []
        for k, (sym, name, pins, props, allow_open) in enumerate(self.items):
            x, y = (k % cols) * self.COLW, (k // cols) * self.ROWH
            symf = self.resolver.load(sym, self.libdir)
            if symf is None:
                raise SystemExit(f"schgen: {self.cell}: symbol {sym} not found")
            spins = sym_pins(symf)
            names = [p.name for p in spins]
            unknown = set(pins) - set(names)
            if unknown:
                raise SystemExit(f"schgen: {self.cell}/{name}: {sym} has no pin(s) {sorted(unknown)}; pins: {names}")
            missing = [p for p in names if p not in pins]
            if missing and not allow_open:
                raise SystemExit(f"schgen: {self.cell}/{name}: pins not connected: {missing}")
            comps.append(XComp(sym, x, y, 0, 0, {"name": name, **props}))
            for p in spins:
                if p.name not in pins:
                    continue
                net = pins[p.name]
                px, py = x + p.x, y + p.y
                if abs(p.y) > abs(p.x):
                    rot, flip = (1, 0) if p.y > 0 else (3, 0)
                else:
                    rot, flip = (0, 0) if p.x <= 0 else (0, 1)
                n += 1
                labs.append(XComp("devices/lab_pin.sym", px, py, rot, flip, {"name": f"l{n}", "lab": net}))
        base_y = (math.ceil(len(self.items) / cols) + 1) * self.ROWH
        for i, (cname, text, sym) in enumerate(self.codes):
            comps.append(XComp(sym, i * 500, base_y, 0, 0, {"name": cname, "only_toplevel": "false",
                                                             "value": text}))
        f.comps = comps + labs
        return f

    def write(self) -> Path:
        return write_cell_file(self.libdir, self.cell, ".sch", xschem.dump(self.build()))


def write_symbol(libdir: Path | str, cell: str, ports: list[tuple[str, str]],
                 sides: dict[str, str] | None = None, extra_props: dict | None = None) -> Path:
    """A box symbol for the ports (via Undine's own make_symbol). sides: name -> N / S / E / W."""
    f = xschem.make_symbol(ports, sides)
    if extra_props:
        f.global_props.update(extra_props)
    return write_cell_file(libdir, cell, ".sym", xschem.dump(f))
