# Self-checking RV32I test program for dig_cpu_rv32i.
# tb devices: 0x10000000 TOHOST (write 1 = PASS, n > 1 = FAIL in test n)
#             0x10000004 IRQ    (write 1 / 0 drives the cpu irq input)
#             0x10000008 PUTC   (character to the simulation log)
# gp holds the current test number. a6 / a7 belong to the trap handler.

#define TOHOST 0x10000000
#define IRQCTL 0x10000004
#define TEST(n)      li gp, n
#define CHECK(r, v)  li t6, v; bne r, t6, fail

  .section .text.init
  .globl _start
_start:
  j     reset
  .align 4
trap_vector:                       # generic trap handler
  la    a6, last_cause
  csrr  a7, mcause
  sw    a7, 0(a6)
  csrr  a7, mtval
  sw    a7, 4(a6)
  csrr  a7, mepc
  sw    a7, 8(a6)
  lw    a7, 12(a6)                 # trap counter
  addi  a7, a7, 1
  sw    a7, 12(a6)
  csrr  a7, mcause
  bltz  a7, 1f                     # interrupt: clear source, return to mepc
  csrr  a7, mepc                   # exception: skip the faulting instruction
  addi  a7, a7, 4
  csrw  mepc, a7
  mret
1:li    a6, IRQCTL
  sw    zero, 0(a6)
  mret

reset:
  la    sp, _stack_top
  la    t0, trap_vector
  csrw  mtvec, t0

# ---------------------------------------------------------------- reg-reg ALU
  TEST(2)
  li    s0, 0x12345678
  li    s1, 0xF0F0F0F0
  li    s2, -7
  li    s3, 5
  add   t0, s0, s1;   CHECK(t0, 0x03254768)
  sub   t0, s0, s1;   CHECK(t0, 0x21436588)
  sub   t0, s3, s2;   CHECK(t0, 12)
  TEST(3)
  li    t1, 36                      # shift amount uses low 5 bits -> 4
  sll   t0, s0, t1;   CHECK(t0, 0x23456780)
  srl   t0, s1, t1;   CHECK(t0, 0x0F0F0F0F)
  sra   t0, s1, t1;   CHECK(t0, 0xFF0F0F0F)
  li    t1, 31
  sra   t0, s1, t1;   CHECK(t0, -1)
  srl   t0, s1, t1;   CHECK(t0, 1)
  sll   t0, s3, t1;   CHECK(t0, 0x80000000)
  sll   t0, s3, zero; CHECK(t0, 5)
  TEST(4)
  slt   t0, s2, s3;   CHECK(t0, 1)
  slt   t0, s3, s2;   CHECK(t0, 0)
  sltu  t0, s2, s3;   CHECK(t0, 0)
  sltu  t0, s3, s2;   CHECK(t0, 1)
  slt   t0, s3, s3;   CHECK(t0, 0)
  xor   t0, s0, s1;   CHECK(t0, 0xE2C4A688)
  or    t0, s0, s1;   CHECK(t0, 0xF2F4F6F8)
  and   t0, s0, s1;   CHECK(t0, 0x10305070)
  TEST(5)                           # x0 stays zero
  add   zero, s0, s1
  bne   zero, x0, fail
  addi  x0, x0, 5
  CHECK(x0, 0)

# ---------------------------------------------------------------- immediates
  TEST(6)
  addi  t0, s0, -1;    CHECK(t0, 0x12345677)
  addi  t0, zero, 2047; CHECK(t0, 2047)
  addi  t0, zero, -2048; CHECK(t0, -2048)
  slti  t0, s2, -6;    CHECK(t0, 1)
  slti  t0, s2, -8;    CHECK(t0, 0)
  sltiu t0, s3, -1;    CHECK(t0, 1)        # -1 = 0xFFFFFFFF unsigned
  sltiu t0, s2, 5;     CHECK(t0, 0)
  seqz  t0, zero;      CHECK(t0, 1)
  xori  t0, s0, -1;    CHECK(t0, 0xEDCBA987)
  ori   t0, s0, 0x0F0; CHECK(t0, 0x123456F8)
  andi  t0, s1, -16;   CHECK(t0, 0xF0F0F0F0)
  andi  t0, s1, 0x7FF; CHECK(t0, 0x000000F0)
  TEST(7)
  slli  t0, s0, 8;     CHECK(t0, 0x34567800)
  srli  t0, s1, 28;    CHECK(t0, 0xF)
  srai  t0, s1, 28;    CHECK(t0, -1)
  srai  t0, s0, 4;     CHECK(t0, 0x01234567)
  slli  t0, s3, 0;     CHECK(t0, 5)

# ---------------------------------------------------------------- lui / auipc
  TEST(8)
  lui   t0, 0xABCDE;   CHECK(t0, 0xABCDE000)
  lui   t0, 0;         CHECK(t0, 0)
  jal   t1, 1f
1:auipc t0, 0
  bne   t0, t1, fail
  auipc t0, 1
  sub   t0, t0, t1
  CHECK(t0, 0x1008)

# ---------------------------------------------------------------- branches
  TEST(9)
  li    t1, 1
  li    t2, -1
  beq   t1, t2, fail
  bne   t1, t1, fail
  blt   t1, t2, fail
  bge   t2, t1, fail
  bltu  t2, t1, fail
  bgeu  t1, t2, fail
  TEST(10)
  li    s4, 0
  beq   t1, t1, 1f
  j     fail
1:addi  s4, s4, 1
  bne   t1, t2, 1f
  j     fail
1:addi  s4, s4, 1
  blt   t2, t1, 1f
  j     fail
1:addi  s4, s4, 1
  bge   t1, t2, 1f
  j     fail
1:addi  s4, s4, 1
  bge   t1, t1, 1f
  j     fail
1:addi  s4, s4, 1
  bltu  t1, t2, 1f
  j     fail
1:addi  s4, s4, 1
  bgeu  t2, t1, 1f
  j     fail
1:addi  s4, s4, 1
  bgeu  t1, t1, 1f
  j     fail
1:addi  s4, s4, 1
  CHECK(s4, 8)
  TEST(11)                          # backward branch loop: sum 1..100
  li    t0, 0
  li    t1, 100
1:add   t0, t0, t1
  addi  t1, t1, -1
  bnez  t1, 1b
  CHECK(t0, 5050)

# ---------------------------------------------------------------- jumps
  TEST(12)
  jal   ra, sub1
  CHECK(a0, 0x55)
  la    t0, sub1
  jalr  ra, 0(t0)
  CHECK(a0, 0x55)
  la    t0, sub1
  addi  t0, t0, -3
  jalr  ra, 4(t0)                   # target sub1 + 1: bit 0 cleared
  CHECK(a0, 0x55)
  jal   t1, 1f                      # link value
2:j     fail
1:la    t2, 2b
  bne   t1, t2, fail
  jal   zero, 1f                    # rd = x0
  j     fail
1:

# ---------------------------------------------------------------- loads / stores
  TEST(13)
  la    s5, buf
  li    t0, 0x8899AABB
  sw    t0, 0(s5)
  lw    t1, 0(s5);  CHECK(t1, 0x8899AABB)
  lb    t1, 0(s5);  CHECK(t1, 0xFFFFFFBB)
  lb    t1, 1(s5);  CHECK(t1, 0xFFFFFFAA)
  lb    t1, 2(s5);  CHECK(t1, 0xFFFFFF99)
  lb    t1, 3(s5);  CHECK(t1, 0xFFFFFF88)
  lbu   t1, 0(s5);  CHECK(t1, 0xBB)
  lbu   t1, 1(s5);  CHECK(t1, 0xAA)
  lbu   t1, 2(s5);  CHECK(t1, 0x99)
  lbu   t1, 3(s5);  CHECK(t1, 0x88)
  lh    t1, 0(s5);  CHECK(t1, 0xFFFFAABB)
  lh    t1, 2(s5);  CHECK(t1, 0xFFFF8899)
  lhu   t1, 0(s5);  CHECK(t1, 0xAABB)
  lhu   t1, 2(s5);  CHECK(t1, 0x8899)
  TEST(14)
  li    t0, 0x01234567
  sw    t0, 4(s5)
  lb    t1, 4(s5);  CHECK(t1, 0x67)
  lh    t1, 6(s5);  CHECK(t1, 0x0123)
  sw    zero, 8(s5)
  li    t0, 0x11
  sb    t0, 8(s5)
  li    t0, 0x22
  sb    t0, 9(s5)
  li    t0, 0x333
  sb    t0, 10(s5)                  # only the low byte
  li    t0, 0x44
  sb    t0, 11(s5)
  lw    t1, 8(s5);  CHECK(t1, 0x44332211)
  li    t0, 0xBEEFCAFE
  sh    t0, 12(s5)
  li    t0, 0x1234DEAD
  sh    t0, 14(s5)
  lw    t1, 12(s5); CHECK(t1, 0xDEADCAFE)
  TEST(15)                          # negative offsets, load-use
  addi  t2, s5, 16
  li    t0, -2
  sw    t0, -4(t2)
  lw    t1, -4(t2)
  addi  t1, t1, 2
  CHECK(t1, 0)
  lw    t1, 12(s5)
  lw    t1, 8(s5)
  CHECK(t1, 0x44332211)
  lw    t1, -16(t2)
  lw    t1, 0(s5)
  CHECK(t1, 0x8899AABB)
  la    t0, const_word              # load from .rodata
  lw    t1, 0(t0)
  CHECK(t1, 0xC001D00D)

# ---------------------------------------------------------------- fence, csr
  TEST(16)
  fence
  fence.i
  li    t0, 0xA5A5A5A5
  csrw  mscratch, t0
  csrr  t1, mscratch;        CHECK(t1, 0xA5A5A5A5)
  li    t0, 0x0000FFFF
  csrrc t1, mscratch, t0;    CHECK(t1, 0xA5A5A5A5)
  csrr  t1, mscratch;        CHECK(t1, 0xA5A50000)
  csrrs t1, mscratch, t0;    CHECK(t1, 0xA5A50000)
  csrr  t1, mscratch;        CHECK(t1, 0xA5A5FFFF)
  csrrwi t1, mscratch, 0x15; CHECK(t1, 0xA5A5FFFF)
  csrrsi t1, mscratch, 0x0A; CHECK(t1, 0x15)
  csrrci t1, mscratch, 0x01; CHECK(t1, 0x1F)
  csrr  t1, mscratch;        CHECK(t1, 0x1E)
  csrr  t1, misa;            CHECK(t1, 0x40000100)
  csrr  t1, mtvec
  la    t0, trap_vector
  bne   t0, t1, fail
  csrr  t1, mhartid;         CHECK(t1, 0)

# ---------------------------------------------------------------- traps
  TEST(17)                          # ecall
  la    s6, last_cause
  sw    zero, 12(s6)
1:ecall
  lw    t1, 0(s6);  CHECK(t1, 11)
  lw    t1, 8(s6)
  la    t0, 1b
  bne   t0, t1, fail
  TEST(18)                          # ebreak
1:ebreak
  lw    t1, 0(s6);  CHECK(t1, 3)
  lw    t1, 8(s6)
  la    t0, 1b
  bne   t0, t1, fail
  TEST(19)                          # illegal instruction
  .word 0x00000000
  lw    t1, 0(s6);  CHECK(t1, 2)
  lw    t1, 4(s6);  CHECK(t1, 0)
  .word 0xFFFFFFFF
  lw    t1, 0(s6);  CHECK(t1, 2)
  lw    t1, 4(s6);  CHECK(t1, 0xFFFFFFFF)
  TEST(20)                          # misaligned load / store
  li    t2, 0x55
  addi  t0, s5, 2
  lw    t2, 0(t0)                   # traps, t2 unchanged
  lw    t1, 0(s6);  CHECK(t1, 4)
  lw    t1, 4(s6);  bne t1, t0, fail
  CHECK(t2, 0x55)
  addi  t0, s5, 1
  lh    t2, 0(t0)
  lw    t1, 0(s6);  CHECK(t1, 4)
  sw    t2, 0(t0)
  lw    t1, 0(s6);  CHECK(t1, 6)
  lw    t1, 4(s6);  bne t1, t0, fail
  lw    t1, 0(s5);  CHECK(t1, 0x8899AABB)   # memory unchanged
  lw    t1, 12(s6); CHECK(t1, 7)            # seven traps so far
  csrr  t1, mstatus                         # MIE still 0, MPP = 11
  andi  t1, t1, 0x8
  CHECK(t1, 0)

# ---------------------------------------------------------------- interrupt
  TEST(21)
  li    t0, 0x800
  csrw  mie, t0
  li    t1, IRQCTL
  li    t0, 1
  sw    t0, 0(t1)                   # assert irq while MIE = 0: not taken
  nop
  nop
  lw    t0, 12(s6); CHECK(t0, 7)
  csrr  t0, mip
  li    t2, 0x800
  bne   t0, t2, fail
  csrsi mstatus, 0x8                # enable: taken right after this instruction
  nop
  nop
  lw    t0, 12(s6); CHECK(t0, 8)
  lw    t0, 0(s6);  CHECK(t0, 0x8000000B)
  csrr  t0, mstatus                 # MIE restored by mret
  andi  t0, t0, 0x8
  CHECK(t0, 8)
  TEST(22)                          # interrupt during a loop, loop result intact
  li    t1, IRQCTL
  li    t0, 1
  li    s7, 0
  li    s8, 300
1:addi  s7, s7, 3
  bne   s7, s8, 2f
  sw    t0, 0(t1)                   # raise irq in the middle of the loop
2:li    t2, 600
  bne   s7, t2, 1b
  lw    t0, 12(s6); CHECK(t0, 9)
  CHECK(s7, 600)
  TEST(24)                          # irq raised by a store, next instruction a load
  li    t1, IRQCTL
  li    t0, 1
  sw    t0, 0(t1)
1:lw    t2, 0(s5)                   # irq taken before this load; it runs after mret
  lw    t0, 12(s6); CHECK(t0, 10)
  CHECK(t2, 0x8899AABB)
  lw    t0, 8(s6)                   # mepc = the load
  la    t1, 1b
  bne   t0, t1, fail
  csrci mstatus, 0x8

# ---------------------------------------------------------------- compiled C
  TEST(23)
  call  c_test
  bnez  a0, fail_c

pass:
  li    t0, TOHOST
  li    t1, 1
  sw    t1, 0(t0)
1:j     1b

fail_c:
  slli  gp, a0, 8
  addi  gp, gp, 23
fail:
  li    t0, TOHOST
  sw    gp, 0(t0)
1:j     1b

sub1:
  li    a0, 0x55
  ret

  .section .rodata
  .align 2
const_word: .word 0xC001D00D

  .data
  .align 4
last_cause: .word 0, 0, 0, 0       # mcause, mtval, mepc, count
buf:        .space 64
