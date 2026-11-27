/* dig_soc_top: 4 KiB RAM at 0x0 holds code, read-only data, .bss and the
 * stack (top of RAM). No initialized writable data is supported (.data is
 * linked in RAM and loaded with the image, but a watchdog reset does not
 * reload it): keep mutable globals zero-initialized (.bss). */
OUTPUT_ARCH(riscv)
ENTRY(_start)
MEMORY { RAM (rwx) : ORIGIN = 0x00000000, LENGTH = 4K }
SECTIONS {
  .text : { *(.text.init) *(.text*) } > RAM
  .rodata : { *(.rodata*) *(.srodata*) } > RAM
  .data : { *(.data*) *(.sdata*) } > RAM
  . = ALIGN(4);
  _bss_start = .;
  .bss : { *(.bss*) *(.sbss*) *(COMMON) } > RAM
  . = ALIGN(4);
  _bss_end = .;
  _stack_top = ORIGIN(RAM) + LENGTH(RAM);
  ASSERT(_bss_end <= _stack_top - 512, "program + bss leave less than 512 B of stack")
}
