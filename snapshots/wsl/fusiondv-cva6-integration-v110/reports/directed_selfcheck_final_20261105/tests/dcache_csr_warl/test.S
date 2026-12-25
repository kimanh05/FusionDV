.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
la t0,fail
csrw mtvec,t0
li t0,0x6000
csrs mstatus,t0
csrw fcsr,zero
csrr t1,0x7c1
li t0,1
bgtu t1,t0,fail
li t0,-1
csrw 0x7c1,t0
csrr t2,0x7c1
li t0,1
bne t0,t2,fail
csrw 0x7c1,zero
csrr t2,0x7c1
bnez t2,fail
csrw 0x7c1,t1
li a0,1
j finish
fail: li a0,3
finish:
la t0,tohost
sd a0,0(t0)
fence rw,rw
halt: j halt
.section .tohost,"aw",@progbits
.balign 64
.globl tohost
tohost: .dword 0
.balign 64
.globl fromhost
fromhost: .dword 0
