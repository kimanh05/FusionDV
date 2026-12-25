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
li t0,4
csrs mcountinhibit,t0
csrr t1,mcountinhibit
and t1,t1,t0
bne t1,t0,fail
li s0,0x1234
csrw minstret,s0
csrr s1,minstret
addi zero,zero,0
csrr s2,minstret
bne s1,s0,fail
bne s1,s2,fail
csrc mcountinhibit,t0
csrr s1,minstret
addi t2,t2,1
addi t2,t2,1
addi t2,t2,1
csrr s2,minstret
bgeu s1,s2,fail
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
