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
li s0,0x02000000
li t0,1
sw t0,0(s0)
fence iorw,iorw
li s1,0x2010fff
li t1,0xff
sb t1,0(s1)
fence iorw,iorw
check_reserved: lbu s2,0(s1)
check_msip: lw s3,0(s0)
sw zero,0(s0)
fence iorw,iorw
check_clear: lw s4,0(s0)
bne s3,t0,fail
bnez s4,fail
bnez s2,fail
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
