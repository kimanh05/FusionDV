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
li t1,0x24000000
csrw pmpaddr0,t1
li t2,0x24000100
csrw pmpaddr1,t2
li t2,0x8900
csrw pmpcfg0,t2
csrr t3,pmpcfg0
bne t3,t2,fail
addi t2,t1,4
csrw pmpaddr0,t2
csrr t3,pmpaddr0
bne t3,t1,fail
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
