"""Helpers for the ana-sig generators (gen_ana_sig*.py): library path, testbench sources, intent files.

    from gen_ana_sig_lib import LIB, Sch, write_symbol, Tb, write_intent, spec
"""
from __future__ import annotations

import sys
from pathlib import Path

import yaml

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from schgen import Sch, cell_file, sym_ref, write_symbol  # noqa: E402,F401

LIB = HERE.parent / "libs" / "sky130_ana_ip"
LIBNAME = "sky130_ana_ip"


class Tb(Sch):
    """A testbench: Sch with shortcuts for ideal sources."""

    def __init__(self, cell: str, cols: int | None = None):
        super().__init__(cell, LIB, cols)

    def vsrc(self, name, p, m, value):
        self.inst("devices/vsource.sym", name, {"p": p, "m": m}, value=value, savecurrent="false")

    def isrc(self, name, p, m, value):
        """Current `value` flows from p through the source to m (out of m into the circuit)."""
        self.inst("devices/isource.sym", name, {"p": p, "m": m}, value=value)

    def cap(self, name, p, m, value):
        self.inst("devices/capa.sym", name, {"p": p, "m": m}, value=value, m="1")

    def res(self, name, p, m, value):
        self.inst("devices/res.sym", name, {"P": p, "M": m}, value=value, m="1")

    def ind(self, name, p, m, value):
        self.inst("devices/ind.sym", name, {"p": p, "m": m}, value=value, m="1")

    def bsrc(self, name, p, m, value):
        self.inst("devices/bsource.sym", name, {"p": p, "m": m}, VAR="V", FUNC=value)

    def dut(self, cell, name, pins):
        self.inst(sym_ref(LIBNAME, cell), name, pins)


def spec(sid, text, measure, testbench, min=None, max=None, **kw):
    s = {"measure": measure}
    if min is not None:
        s["min"] = min
    if max is not None:
        s["max"] = max
    s["testbench"] = testbench
    s.update(kw)
    return {"id": sid, "kind": "spec", "text": text, "spec": s}


class _NoAlias(yaml.SafeDumper):
    def ignore_aliases(self, data):
        return True


def write_intent(cell: str, notes: str, ports: dict, items: list, supplies: dict | None = None,
                 views: dict | None = None) -> Path:
    """ports: name -> (kind, side). Keeps the uids of items already in the file (by id)."""
    path = cell_file(LIB, cell, ".intent.yaml")
    old_uids = {}
    if path.exists():
        try:
            old = yaml.safe_load(path.read_text()) or {}
            old_uids = {it.get("id"): it.get("uid") for it in old.get("items", []) if it.get("uid")}
            old_items = old.get("items", []) or []
        except Exception:
            old_items = []
    else:
        old_items = []
    its = []
    for it in items:
        it = dict(it)
        if it["id"] in old_uids:
            it["uid"] = old_uids[it["id"]]
        it.setdefault("source", {"by": "agent:ana-sig"})
        its.append(it)
    # keep items someone else added to the file (a verifier, the person: source.by is not agent:ana-sig) unless
    # the generator now writes an item of the same id itself
    ids = {it["id"] for it in its}
    for it in old_items:
        by = (it.get("source") or {}).get("by", "")
        if it.get("id") not in ids and by != "agent:ana-sig":
            its.append(it)
    doc = {"version": 1, "notes": notes,
           "ports": {n: {"kind": k, "side": s} for n, (k, s) in ports.items()},
           "supplies": supplies or {"VDD": "supply", "VSS": "ground"},
           "items": its}
    if views:
        doc["views"] = views
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(yaml.dump(doc, Dumper=_NoAlias, sort_keys=False, width=110, allow_unicode=True))
    return path


def sides_from(ports: dict) -> dict:
    return {n: s for n, (k, s) in ports.items()}


# ---- cell registry and drawing helpers shared by the gen_ana_sig*.py generators
CELLS = {}
FINAL = set()     # cells registered with final_cell: a later @cell of the same name does not replace them


def cell(fn):
    name = fn.__name__.removeprefix("gen_")
    if name not in FINAL:
        CELLS[name] = fn
    return fn


def final_cell(fn):
    """Register fn as THE generator of its cell, over any other @cell of that name (moved generators)."""
    name = fn.__name__.removeprefix("gen_")
    CELLS[name] = fn
    FINAL.add(name)
    return fn


def make(cellname, ports):
    """A Sch with the ports declared; ports: name -> (pin kind, intent kind, side)."""
    s = Sch(cellname, LIB)
    for n, (pk, _k, _side) in ports.items():
        s.port(n, pk)
    return s


def finish(s, ports, notes, items, views=None):
    s.write()
    write_symbol(LIB, s.cell, s.ports, sides={n: side for n, (_pk, _k, side) in ports.items()})
    write_intent(s.cell, notes, {n: (k, side) for n, (_pk, k, side) in ports.items()}, items, views=views)


AC = {"type": "ac", "sweep": "dec", "points": 20, "fstart": 1, "fstop": "1G"}


def inv(s, name, a, y, vdd="VDD", vss="VSS", wn=0.42, wp=1.0, l=0.15, pmodel="pfet_01v8", nmodel="nfet_01v8"):
    s.nfet(f"{name}N", d=y, g=a, s=vss, b=vss, W=wn, L=l, model=nmodel)
    s.pfet(f"{name}P", d=y, g=a, s=vdd, b=vdd, W=wp, L=l, model=pmodel)


def pmos_bias_src(t, name, node, supply="VDD"):
    """A compliant ~10 uA pMOS current source into `node` (used where an ideal source would run away)."""
    t.vsrc(f"V{name}g", f"{name}_g", "0", "0.98")
    t.inst("sky130_fd_pr/pfet_01v8.sym", f"M{name}", {"D": node, "G": f"{name}_g", "S": supply, "B": supply},
           **_fetp(W=2, L=2))


def _fetp(**kw):
    from schgen import FET_DEFAULT
    p = dict(FET_DEFAULT)
    p.update({k: str(v) for k, v in kw.items()})
    p.update(model="pfet_01v8")
    p["as"] = p.pop("as_")
    return p


def nor2(s, name, a, b, y, vdd="VDD", vss="VSS", wn=0.42, wp=1.0, l=0.15):
    s.nfet(f"{name}NA", d=y, g=a, s=vss, b=vss, W=wn, L=l)
    s.nfet(f"{name}NB", d=y, g=b, s=vss, b=vss, W=wn, L=l)
    s.pfet(f"{name}PA", d=f"{name.lower()}_m", g=a, s=vdd, b=vdd, W=wp, L=l)
    s.pfet(f"{name}PB", d=y, g=b, s=f"{name.lower()}_m", b=vdd, W=wp, L=l)


def nand2(s, name, a, b, y, vdd="VDD", vss="VSS", wn=0.84, wp=1.0, l=0.15):
    s.nfet(f"{name}NA", d=y, g=a, s=f"{name.lower()}_m", b=vss, W=wn, L=l)
    s.nfet(f"{name}NB", d=f"{name.lower()}_m", g=b, s=vss, b=vss, W=wn, L=l)
    s.pfet(f"{name}PA", d=y, g=a, s=vdd, b=vdd, W=wp, L=l)
    s.pfet(f"{name}PB", d=y, g=b, s=vdd, b=vdd, W=wp, L=l)


def nand3(s, name, a, b, c, y, vdd="VDD", vss="VSS", wn=1.26, wp=1.0):
    s.nfet(f"{name}NA", d=y, g=a, s=f"{name.lower()}_m1", b=vss, W=wn, L=0.15)
    s.nfet(f"{name}NB", d=f"{name.lower()}_m1", g=b, s=f"{name.lower()}_m2", b=vss, W=wn, L=0.15)
    s.nfet(f"{name}NC", d=f"{name.lower()}_m2", g=c, s=vss, b=vss, W=wn, L=0.15)
    for k, g in (("A", a), ("B", b), ("C", c)):
        s.pfet(f"{name}P{k}", d=y, g=g, s=vdd, b=vdd, W=wp, L=0.15)
