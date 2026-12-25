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
la t0,scratch
li t1,0x8123
sh t1,6(t0)
lhu t2,6(t0)
bne t1,t2,fail
lh t2,6(t0)
li t1,-32477
bne t1,t2,fail
ld t2,0(t0)
li t1,0x8123000000000000
bne t1,t2,fail
li a0,1
j finish
fail: li a0,3
finish:
la t0,tohost
sd a0,0(t0)
fence rw,rw
halt: j halt
.section .data,"aw",@progbits
.balign 8
scratch: .dword 0,0
.section .tohost,"aw",@progbits
.balign 64
.globl tohost
tohost: .dword 0
.balign 64
.globl fromhost
fromhost: .dword 0
