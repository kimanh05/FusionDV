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
li t0,5
csrw 0x326,t0
csrr t1,0x326
bne t0,t1,fail
csrw 0x326,zero
csrr t1,0x326
bnez t1,fail
li t0,0x12345
csrw 0xb06,t0
csrr t1,0xb06
bne t0,t1,fail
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
