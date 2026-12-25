.section .text.init
.globl _start
_start:
  la t0, atomic_data
  la t3, begin_signature
  li t1, 0x12345678
  sw t1, 0(t0)
1:
  lr.w.aq t2, (t0)
  addi t4, t2, 1
  sc.w.rl t5, t4, (t0)
  bnez t5, 1b
  sd t2, 0(t3)
  sd t5, 8(t3)
  lw t6, 0(t0)
  sd t6, 16(t3)
  li t1, 0x123456789abcdef
  sd t1, 8(t0)
  addi t0, t0, 8
2:
  lr.d.aqrl t2, (t0)
  addi t4, t2, 1
  sc.d.aqrl t5, t4, (t0)
  bnez t5, 2b
  sd t2, 24(t3)
  sd t5, 32(t3)
  ld t6, 0(t0)
  sd t6, 40(t3)
  fence rw,rw
  li t1, 1
  la t0, tohost
  sd t1, 0(t0)
3: j 3b
.section .data
.balign 16
atomic_data: .dword 0,0
.globl begin_signature
.globl end_signature
begin_signature: .fill 6,8,0
end_signature:
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
