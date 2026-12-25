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
csrr s0,mstatus
li t0,0x1800
li t1,0x1000
csrc mstatus,t0
csrs mstatus,t1
read_mpp: csrr t2,mstatus
and t2,t2,t0
csrw mstatus,s0
beq t2,t1,fail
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
