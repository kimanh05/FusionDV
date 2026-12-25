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
csrw mideleg,zero
csrci mstatus,8
li t0,-1
csrw pmpaddr0,t0
li t0,31
csrw pmpcfg0,t0
csrw satp,zero
la t0,handler
csrw mtvec,t0
la t0,lower
csrw mepc,t0
li t0,0x1800
csrc mstatus,t0
li t0,512
csrs mip,t0
csrw mie,t0
mret
lower: j fail
.balign 4
handler:
csrr t0,mcause
li t1,0x8000000000000009
bne t0,t1,fail
csrr t0,mepc
la t1,lower
bne t0,t1,fail
csrr t0,mstatus
srli t0,t0,11
andi t0,t0,3
bnez t0,fail
li t0,512
csrc mip,t0
csrw mie,zero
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
