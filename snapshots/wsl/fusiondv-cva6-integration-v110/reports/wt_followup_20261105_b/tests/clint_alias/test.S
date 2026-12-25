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
li s0,0x2010000
li s1,1
sw s1,0(s0)
fence iorw,iorw
read_set: lw s3,0(s0)
sw zero,0(s0)
fence iorw,iorw
read_clear: lw s2,0(s0)
bnez s2,fail
sw s1,0(s0)
fence iorw,iorw
read_rearm: lw s4,0(s0)
sw zero,0(s0)
fence iorw,iorw
read_final: lw s2,0(s0)
bnez s2,fail
bne s3,s1,fail
bne s4,s1,fail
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
