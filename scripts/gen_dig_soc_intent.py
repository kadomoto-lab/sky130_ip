#!/usr/bin/env python3
"""Generate <cell>/<cell>.intent.yaml (Undine cell folders) for the dig-soc cells of sky130_dig_ip from the
RTL: ports (kind from direction / name, side W for inputs, E for outputs) and
notes = the header comment of the <cell>/<cell>.sv file (register map, timing).
Usage: python3 scripts/gen_dig_soc_intent.py
"""
import os, re

LIB = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "libs", "sky130_dig_ip")


def cell_file(cell, suffix):
    """libs/sky130_dig_ip/<cell>/<cell><suffix>: the cell's folder (Undine project format 4)."""
    return os.path.join(LIB, cell, cell + suffix)


CELLS = ["dig_sync2", "dig_reset_sync", "dig_pulse_sync", "dig_clk_div", "dig_debounce", "dig_edge_detect",
         "dig_lfsr", "dig_crc", "dig_sync_fifo", "dig_async_fifo", "dig_ram_sp", "dig_regbank", "dig_apb_regbank",
         "dig_gpio", "dig_apb_gpio", "dig_timer", "dig_apb_timer", "dig_wdt", "dig_apb_wdt", "dig_apb_bridge",
         "dig_cpu_rv32i", "dig_sar_ctrl"]
CLOCKS = {"clk", "wclk", "rclk", "src_clk", "dst_clk"}
EXTRA = {
    "dig_cpu_rv32i": "Verified by tb_dig_cpu_rv32i: self-checking program from scripts/rv32i_test (test.S + ctest.c, "
                     "regenerate the testbench with gen_tb.py).",
    "dig_ram_sp": "Replace with a sky130 SRAM macro (sky130_sram_macros / OpenRAM) or DFFRAM for real designs.",
}


def ports(text):
    out = []
    for m in re.finditer(r"^\s*(input|output|inout)\s+(?:logic|wire)?\s*(\[[^\]]+\])?\s*(\w+)", text, re.M):
        out.append((m.group(1), m.group(2) or "", m.group(3)))
    return out


def header(text):
    lines = []
    for ln in text.splitlines():
        if ln.startswith("`timescale"):
            continue
        if ln.startswith("//"):
            lines.append(ln[2:].rstrip()[1:] if ln[2:3] == " " else ln[2:].rstrip())
        else:
            break
    return "\n".join(lines).strip()


for c in CELLS:
    text = open(cell_file(c, ".sv")).read()
    notes = header(text)
    if c in EXTRA:
        notes += "\n\n" + EXTRA[c]
    y = ["version: 1", "notes: |"]
    y += ["  " + ln if ln else "" for ln in notes.splitlines()]
    y.append("ports:")
    for d, w, n in ports(text):
        if n in CLOCKS:
            kind = "clock"
        else:
            kind = {"input": "signal_in", "output": "signal_out", "inout": "inout"}[d]
        side = "W" if d == "input" else "E"
        y.append(f"  {n}: {{kind: {kind}, side: {side}}}")
    open(cell_file(c, ".intent.yaml"), "w").write("\n".join(y) + "\n")
    print(c, len(ports(text)), "ports")
