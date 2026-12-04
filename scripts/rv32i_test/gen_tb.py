#!/usr/bin/env python3
"""Build the RV32I self-test (test.S + ctest.c) and generate the testbench
libs/sky130_dig_ip/tb_dig_cpu_rv32i/tb_dig_cpu_rv32i.sv (its cell folder) with the program as inline initial
assignments of the tb memory.

Usage: python3 gen_tb.py   (needs ~/opt/riscv64/bin/riscv64-unknown-elf-gcc)
"""
import os, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
TOOL = os.path.expanduser("~/opt/riscv64/bin/riscv64-unknown-elf-")
OUT = os.path.join(HERE, "..", "..", "libs", "sky130_dig_ip", "tb_dig_cpu_rv32i", "tb_dig_cpu_rv32i.sv")
MEM_WORDS = 4096  # 16 KiB


def run(cmd):
    print(" ".join(cmd))
    subprocess.run(cmd, check=True)


def main():
    elf = os.path.join(HERE, "test.elf")
    binf = os.path.join(HERE, "test.bin")
    run([TOOL + "gcc", "-march=rv32i_zicsr_zifencei", "-mabi=ilp32", "-O2", "-Wl,--no-warn-rwx-segments", "-nostdlib", "-nostartfiles",
         "-ffreestanding", "-fno-builtin", "-T", os.path.join(HERE, "link.ld"), "-o", elf,
         os.path.join(HERE, "test.S"), os.path.join(HERE, "ctest.c")])
    run([TOOL + "objcopy", "-O", "binary", elf, binf])
    with open(os.path.join(HERE, "test.dis"), "w") as f:
        subprocess.run([TOOL + "objdump", "-d", "-M", "no-aliases", elf], check=True, stdout=f)
    data = open(binf, "rb").read()
    data += b"\0" * (-len(data) % 4)
    words = [int.from_bytes(data[i:i + 4], "little") for i in range(0, len(data), 4)]
    if len(words) > MEM_WORDS:
        sys.exit("program too large")
    init = "\n".join(f"    mem[{i}] = 32'h{w:08x};" for i, w in enumerate(words) if w)
    tpl = open(os.path.join(HERE, "tb_template.sv")).read()
    open(OUT, "w").write(tpl.replace("    // @PROGRAM@", init).replace("@NWORDS@", str(len(words))))
    print(f"{len(words)} words -> {os.path.normpath(OUT)}")


if __name__ == "__main__":
    main()
