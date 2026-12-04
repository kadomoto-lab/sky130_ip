"""Shared helpers for the ana-ref generators (gen_ana_ref*.py): device shorthands, testbench sources, intent files.

Used with scripts/schgen.py; run the generators with the pixi Python of the Undine checkout.
"""
from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from schgen import Sch, sym_ref, write_cell_file, write_symbol  # noqa: E402,F401

import yaml  # noqa: E402

PROJ = HERE.parent
LIB = PROJ / "libs" / "sky130_ana_ip"
LIBNAME = "sky130_ana_ip"


# ---------------------------------------------------------------- devices
def res(s: Sch, name, p, m, L, kind="xhigh_po_0p35", b="VSS", mult=1):
    """sky130 poly resistor of fixed width (kind = xhigh_po_0p35 / high_po_0p35 / xhigh_po_1p41 / ...)."""
    s.inst(f"sky130_fd_pr/res_{kind}.sym", name, {"P": p, "M": m, "B": b},
           L=L, model=f"res_{kind}", spiceprefix="X", mult=mult)


def mim(s: Sch, name, top, bot, W, L, MF=1):
    """MIM capacitor (cap_mim_m3_1, ~2 fF/um^2): c0 = top (metal4 side), c1 = bottom."""
    s.inst("sky130_fd_pr/cap_mim_m3_1.sym", name, {"c0": top, "c1": bot},
           model="cap_mim_m3_1", W=W, L=L, MF=MF, spiceprefix="X")


def pnp(s: Sch, name, c, b, e, m=1, model="pnp_05v5_W3p40L3p40"):
    s.inst("sky130_fd_pr/pnp_05v5.sym", name, {"collector": c, "base": b, "emitter": e},
           model=model, m=m, spiceprefix="X")


# ---------------------------------------------------------------- testbench parts
def vsrc(s: Sch, name, p, m, value):
    s.inst("devices/vsource.sym", name, {"p": p, "m": m}, value=value, savecurrent="false")


def isrc(s: Sch, name, p, m, value):
    """Current `value` flows from p through the source to m (out of m into the circuit)."""
    s.inst("devices/isource.sym", name, {"p": p, "m": m}, value=value)


def cap(s: Sch, name, p, m, value):
    s.inst("devices/capa.sym", name, {"p": p, "m": m}, value=value, m="1")


def resi(s: Sch, name, p, m, value):
    s.inst("devices/res.sym", name, {"P": p, "M": m}, value=value, m="1")


def dut(s: Sch, cell, name, pins):
    s.inst(sym_ref(LIBNAME, cell), name, pins)


# ---------------------------------------------------------------- cells
def symbol(cell, ports, sides=None):
    sd = {}
    for n, k in ports:
        if n in ("VDD", "VDD33", "VIN", "AVDD"):
            sd[n] = "N"
        elif n in ("VSS", "GND", "AVSS"):
            sd[n] = "S"
        else:
            sd[n] = "W" if k == "ipin" else "E"
    sd.update(sides or {})
    write_symbol(LIB, cell, ports, sides=sd)
    return sd


KIND = {"VDD": "supply", "VDD33": "supply", "VIN": "supply", "VSS": "ground"}


def intent(cell, ports, sides, notes, items, kinds=None, supplies=None):
    """Write <cell>/<cell>.intent.yaml. ports: [(name, ipin|opin|iopin)], kinds: name -> port kind override,
    items: list of dicts (id, kind, text, spec...)."""
    kinds = kinds or {}
    pk = {}
    for n, k in ports:
        kd = kinds.get(n) or KIND.get(n) or {"ipin": "signal_in", "opin": "signal_out", "iopin": "inout"}[k]
        pk[n] = {"kind": kd, "side": sides[n]}
    sup = supplies or {n: ("ground" if v["kind"] == "ground" else "supply")
                       for n, v in pk.items() if v["kind"] in ("supply", "ground")}
    doc = {"version": 1, "notes": notes.strip() + "\n", "ports": pk, "supplies": sup, "items": []}
    for it in items:
        it = dict(it)
        it.setdefault("source", {"by": "agent:ana-ref"})
        doc["items"].append(it)
    write_cell_file(LIB, cell, ".intent.yaml", dump_yaml(doc))


class _Dumper(yaml.SafeDumper):
    """Safe dumper that never writes anchors / aliases (&id001 / *id001: a list such as CORNERS3 shared by several
    specs is written out in full each time) and writes multi-line strings (notes) as literal blocks."""

    def ignore_aliases(self, data):
        return True


def _str(dumper, s):
    if "\n" in s:
        s = "\n".join(line.rstrip() for line in s.split("\n"))   # trailing blanks would force a quoted style
        return dumper.represent_scalar("tag:yaml.org,2002:str", s, style="|")
    return dumper.represent_scalar("tag:yaml.org,2002:str", s)


_Dumper.add_representer(str, _str)


def dump_yaml(doc) -> str:
    return yaml.dump(doc, Dumper=_Dumper, sort_keys=False, width=110, allow_unicode=True)


def spec(id, text, measure, testbench, mn=None, mx=None, **kw):
    sp = {"measure": measure, "testbench": testbench}
    if mn is not None:
        sp["min"] = mn
    if mx is not None:
        sp["max"] = mx
    sp.update(kw)
    return {"id": id, "kind": "spec", "text": text, "spec": sp}


def ctx(id, text):
    return {"id": id, "kind": "context", "text": text}
