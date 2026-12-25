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
li t0,0x0c000000
lw t1,0(t0)
bnez t1,fail
li t1,1
sw t1,0(t0)
fence iorw,iorw
lw t2,0(t0)
bnez t2,fail
lw s0,4(t0)
li t1,1
sw t1,4(t0)
fence iorw,iorw
lw t2,4(t0)
sw s0,4(t0)
bne t1,t2,fail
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
