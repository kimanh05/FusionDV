.section .text
.globl _start
_start:
  li t0, 0x6000
  csrs mstatus, t0
  csrwi fcsr, 0
  li t0, 0xffffffff007fffff
  fmv.d.x f1, t0
  li t0, 0xffffffff00000001
  fmv.d.x f2, t0
  li t0, 0xffffffff007fffff
  fmv.d.x f4, t0
  csrwi fflags, 0
  fnmadd.s f3, f1, f2, f4, rdn
  csrr a0, fflags
  fmv.x.d a1, f3
  la t2, result
  sd a0, 0(t2)
  sd a1, 8(t2)
  la t0, tohost
  li t1, 1
  sd t1, 0(t0)
1: j 1b
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
.section .data
.align 3
result: .dword 0, 0
