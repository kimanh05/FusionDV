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
li s0,0x20000000
li s1,0x20000400
csrw pmpaddr0,s0
csrw pmpaddr1,s1
li s2,0x8900
csrw pmpcfg0,s2
csrr t1,pmpcfg0
bne t1,s2,fail
addi t0,s0,16
csrw pmpaddr0,t0
csrr t1,pmpaddr0
beq t1,s0,fail
csrw pmpaddr1,t0
csrr t1,pmpaddr1
bne t1,s1,fail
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
