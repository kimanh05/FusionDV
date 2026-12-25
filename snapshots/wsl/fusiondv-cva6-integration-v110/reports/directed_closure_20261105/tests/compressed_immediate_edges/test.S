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
.option rvc
li sp,0x80008000
c.addi16sp sp,-512
c.addi16sp sp,496
c.addi4spn s1,sp,4
c.addi4spn a0,sp,1020
c.lui t1,31
c.lui s0,1
c.andi a0,-32
c.andi a0,31
.option norvc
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
