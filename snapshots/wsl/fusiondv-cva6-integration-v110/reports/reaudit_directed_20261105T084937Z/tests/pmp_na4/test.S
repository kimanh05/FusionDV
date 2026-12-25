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
li t0,0x1f
csrw pmpcfg0,t0
csrr t1,pmpcfg0
bne t1,t0,fail
li t2,0x17
csrw pmpcfg0,t2
csrr t1,pmpcfg0
bne t1,t0,fail
csrw pmpcfg0,zero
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
