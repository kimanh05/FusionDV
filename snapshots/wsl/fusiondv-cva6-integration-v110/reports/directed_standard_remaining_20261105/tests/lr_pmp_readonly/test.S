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
csrw mie,zero
li s0,0x80002000
li s1,0xabcdef
sd s1,0(s0)
li t0,-1
csrw pmpaddr0,t0
li t0,9
csrw pmpcfg0,t0
li t0,0x1800
csrc mstatus,t0
li t0,0x20000
csrs mstatus,t0
lr.d t1,(s0)
csrc mstatus,t0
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
