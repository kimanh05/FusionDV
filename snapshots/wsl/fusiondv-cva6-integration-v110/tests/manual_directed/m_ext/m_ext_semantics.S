/* COV-013/014; FL-014/015; TP-009. Fixed directed cases, explicit expected results. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  li s0, 1
  li t0, 0x0000000000000000
  li t1, 0x123456789abcdef1
  mul t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 2
  li t0, 0x0000000000000001
  li t1, 0x123456789abcdef1
  mul t2,t0,t1
  li t3, 0x123456789abcdef1
  bne t2,t3,fail
  li s0, 3
  li t0, 0xffffffffffffffff
  li t1, 0x123456789abcdef1
  mul t2,t0,t1
  li t3, 0xedcba9876543210f
  bne t2,t3,fail
  li s0, 4
  li t0, 0x8000000000000000
  li t1, 0x123456789abcdef1
  mul t2,t0,t1
  li t3, 0x8000000000000000
  bne t2,t3,fail
  li s0, 5
  li t0, 0x7fffffffffffffff
  li t1, 0x123456789abcdef1
  mul t2,t0,t1
  li t3, 0x6dcba9876543210f
  bne t2,t3,fail
  li s0, 6
  li t0, 0x123456789abcdef0
  li t1, 0x123456789abcdef1
  mul t2,t0,t1
  li t3, 0xb8165f098d61fff0
  bne t2,t3,fail
  li s0, 7
  li t0, 0x0000000000000000
  li t1, 0x123456789abcdef1
  mulh t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 8
  li t0, 0x0000000000000001
  li t1, 0x123456789abcdef1
  mulh t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 9
  li t0, 0xffffffffffffffff
  li t1, 0x123456789abcdef1
  mulh t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 10
  li t0, 0x8000000000000000
  li t1, 0x123456789abcdef1
  mulh t2,t0,t1
  li t3, 0xf6e5d4c3b2a19087
  bne t2,t3,fail
  li s0, 11
  li t0, 0x7fffffffffffffff
  li t1, 0x123456789abcdef1
  mulh t2,t0,t1
  li t3, 0x091a2b3c4d5e6f78
  bne t2,t3,fail
  li s0, 12
  li t0, 0x123456789abcdef0
  li t1, 0x123456789abcdef1
  mulh t2,t0,t1
  li t3, 0x014b66dc33f6acdc
  bne t2,t3,fail
  li s0, 13
  li t0, 0x0000000000000000
  li t1, 0x123456789abcdef1
  mulhu t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 14
  li t0, 0x0000000000000001
  li t1, 0x123456789abcdef1
  mulhu t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 15
  li t0, 0xffffffffffffffff
  li t1, 0x123456789abcdef1
  mulhu t2,t0,t1
  li t3, 0x123456789abcdef0
  bne t2,t3,fail
  li s0, 16
  li t0, 0x8000000000000000
  li t1, 0x123456789abcdef1
  mulhu t2,t0,t1
  li t3, 0x091a2b3c4d5e6f78
  bne t2,t3,fail
  li s0, 17
  li t0, 0x7fffffffffffffff
  li t1, 0x123456789abcdef1
  mulhu t2,t0,t1
  li t3, 0x091a2b3c4d5e6f78
  bne t2,t3,fail
  li s0, 18
  li t0, 0x123456789abcdef0
  li t1, 0x123456789abcdef1
  mulhu t2,t0,t1
  li t3, 0x014b66dc33f6acdc
  bne t2,t3,fail
  li s0, 19
  li t0, 0x0000000000000000
  li t1, 0x123456789abcdef1
  mulhsu t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 20
  li t0, 0x0000000000000001
  li t1, 0x123456789abcdef1
  mulhsu t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 21
  li t0, 0xffffffffffffffff
  li t1, 0x123456789abcdef1
  mulhsu t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 22
  li t0, 0x8000000000000000
  li t1, 0x123456789abcdef1
  mulhsu t2,t0,t1
  li t3, 0xf6e5d4c3b2a19087
  bne t2,t3,fail
  li s0, 23
  li t0, 0x7fffffffffffffff
  li t1, 0x123456789abcdef1
  mulhsu t2,t0,t1
  li t3, 0x091a2b3c4d5e6f78
  bne t2,t3,fail
  li s0, 24
  li t0, 0x123456789abcdef0
  li t1, 0x123456789abcdef1
  mulhsu t2,t0,t1
  li t3, 0x014b66dc33f6acdc
  bne t2,t3,fail
  li s0, 25
  li t0, 0x0000000000000000
  li t1, 0x123456789abcdef1
  mulw t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 26
  li t0, 0x0000000000000001
  li t1, 0x123456789abcdef1
  mulw t2,t0,t1
  li t3, 0xffffffff9abcdef1
  bne t2,t3,fail
  li s0, 27
  li t0, 0xffffffffffffffff
  li t1, 0x123456789abcdef1
  mulw t2,t0,t1
  li t3, 0x000000006543210f
  bne t2,t3,fail
  li s0, 28
  li t0, 0x8000000000000000
  li t1, 0x123456789abcdef1
  mulw t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 29
  li t0, 0x7fffffffffffffff
  li t1, 0x123456789abcdef1
  mulw t2,t0,t1
  li t3, 0x000000006543210f
  bne t2,t3,fail
  li s0, 30
  li t0, 0x123456789abcdef0
  li t1, 0x123456789abcdef1
  mulw t2,t0,t1
  li t3, 0xffffffff8d61fff0
  bne t2,t3,fail
  li s0, 31
  li t0, 0xfffffffffffffff9
  li t1, 0x0000000000000003
  div t2,t0,t1
  li t3, 0xfffffffffffffffe
  bne t2,t3,fail
  li s0, 32
  li t0, 0xdeadbeef80000007
  li t1, 0x1234567800000003
  div t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 33
  li t0, 0x0000000000000007
  li t1, 0x0000000000000000
  div t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 34
  li t0, 0xfffffffffffffff9
  li t1, 0x0000000000000003
  divu t2,t0,t1
  li t3, 0x5555555555555553
  bne t2,t3,fail
  li s0, 35
  li t0, 0xdeadbeef80000007
  li t1, 0x1234567800000003
  divu t2,t0,t1
  li t3, 0x000000000000000c
  bne t2,t3,fail
  li s0, 36
  li t0, 0x0000000000000007
  li t1, 0x0000000000000000
  divu t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 37
  li t0, 0xfffffffffffffff9
  li t1, 0x0000000000000003
  rem t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 38
  li t0, 0xdeadbeef80000007
  li t1, 0x1234567800000003
  rem t2,t0,t1
  li t3, 0xf0e215678000000a
  bne t2,t3,fail
  li s0, 39
  li t0, 0x0000000000000007
  li t1, 0x0000000000000000
  rem t2,t0,t1
  li t3, 0x0000000000000007
  bne t2,t3,fail
  li s0, 40
  li t0, 0xfffffffffffffff9
  li t1, 0x0000000000000003
  remu t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 41
  li t0, 0xdeadbeef80000007
  li t1, 0x1234567800000003
  remu t2,t0,t1
  li t3, 0x0439b14f7fffffe3
  bne t2,t3,fail
  li s0, 42
  li t0, 0x0000000000000007
  li t1, 0x0000000000000000
  remu t2,t0,t1
  li t3, 0x0000000000000007
  bne t2,t3,fail
  li s0, 43
  li t0, 0xfffffffffffffff9
  li t1, 0x0000000000000003
  divw t2,t0,t1
  li t3, 0xfffffffffffffffe
  bne t2,t3,fail
  li s0, 44
  li t0, 0xdeadbeef80000007
  li t1, 0x1234567800000003
  divw t2,t0,t1
  li t3, 0xffffffffd5555558
  bne t2,t3,fail
  li s0, 45
  li t0, 0x0000000000000007
  li t1, 0x0000000000000000
  divw t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 46
  li t0, 0xfffffffffffffff9
  li t1, 0x0000000000000003
  divuw t2,t0,t1
  li t3, 0x0000000055555553
  bne t2,t3,fail
  li s0, 47
  li t0, 0xdeadbeef80000007
  li t1, 0x1234567800000003
  divuw t2,t0,t1
  li t3, 0x000000002aaaaaad
  bne t2,t3,fail
  li s0, 48
  li t0, 0x0000000000000007
  li t1, 0x0000000000000000
  divuw t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 49
  li t0, 0xfffffffffffffff9
  li t1, 0x0000000000000003
  remw t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 50
  li t0, 0xdeadbeef80000007
  li t1, 0x1234567800000003
  remw t2,t0,t1
  li t3, 0xffffffffffffffff
  bne t2,t3,fail
  li s0, 51
  li t0, 0x0000000000000007
  li t1, 0x0000000000000000
  remw t2,t0,t1
  li t3, 0x0000000000000007
  bne t2,t3,fail
  li s0, 52
  li t0, 0xfffffffffffffff9
  li t1, 0x0000000000000003
  remuw t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 53
  li t0, 0xdeadbeef80000007
  li t1, 0x1234567800000003
  remuw t2,t0,t1
  li t3, 0x0000000000000000
  bne t2,t3,fail
  li s0, 54
  li t0, 0x0000000000000007
  li t1, 0x0000000000000000
  remuw t2,t0,t1
  li t3, 0x0000000000000007
  bne t2,t3,fail
  li a0,1
  j finish
fail:
  slli a0,s0,1
  ori a0,a0,1
finish:
  la t0,tohost
  sd a0,0(t0)
  fence rw,rw
halt: j halt
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
