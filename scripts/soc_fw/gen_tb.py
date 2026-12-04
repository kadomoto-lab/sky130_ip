#!/usr/bin/env python3
"""Build the dig_soc_top demo firmware (crt0.S + main.c, soc.h, link.ld) and
generate libs/sky130_dig_ip/tb_dig_soc_top/tb_dig_soc_top.sv (its cell folder) from tb_template.sv with the
program image as inline hierarchical writes into dut.u_ram.mem.

Usage: python3 gen_tb.py   (needs ~/opt/riscv64/bin/riscv64-unknown-elf-gcc)
Outputs here: fw.elf, fw.bin, fw.dis, fw.hex (one 32-bit word per line, for
$readmemh or a boot ROM generator).
"""
import os, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
TOOL = os.path.expanduser("~/opt/riscv64/bin/riscv64-unknown-elf-")
OUT = os.path.join(HERE, "..", "..", "libs", "sky130_dig_ip", "tb_dig_soc_top", "tb_dig_soc_top.sv")
RAM_WORDS = 1024  # 4 KiB, dig_soc_top RAM_WORDS
CFLAGS = ["-march=rv32i_zicsr", "-mabi=ilp32", "-Os", "-Wall", "-Wextra", "-nostdlib", "-nostartfiles",
          "-ffreestanding", "-fno-builtin", "-Wl,--no-warn-rwx-segments"]


def run(cmd, **kw):
    print(" ".join(cmd))
    subprocess.run(cmd, check=True, **kw)


def main():
    elf, binf = os.path.join(HERE, "fw.elf"), os.path.join(HERE, "fw.bin")
    run([TOOL + "gcc", *CFLAGS, "-T", os.path.join(HERE, "link.ld"), "-o", elf,
         os.path.join(HERE, "crt0.S"), os.path.join(HERE, "main.c")])
    run([TOOL + "objcopy", "-O", "binary", elf, binf])
    with open(os.path.join(HERE, "fw.dis"), "w") as f:
        subprocess.run([TOOL + "objdump", "-d", elf], check=True, stdout=f)
    subprocess.run([TOOL + "size", elf], check=True)
    data = open(binf, "rb").read()
    data += b"\0" * (-len(data) % 4)
    words = [int.from_bytes(data[i:i + 4], "little") for i in range(0, len(data), 4)]
    if len(words) > RAM_WORDS:
        sys.exit("program too large for the RAM")
    with open(os.path.join(HERE, "fw.hex"), "w") as f:
        f.write("".join(f"{w:08x}\n" for w in words))
    init = "\n".join(f"    dut.u_ram.mem[{i}] = 32'h{w:08x};" for i, w in enumerate(words) if w)
    tpl = open(os.path.join(HERE, "tb_template.sv")).read()
    open(OUT, "w").write(tpl.replace("    // @PROGRAM@", init).replace("@NWORDS@", str(len(words))))
    print(f"{len(words)} words ({4 * len(words)} bytes) -> {os.path.normpath(OUT)}")


if __name__ == "__main__":
    main()
