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
la t0,handler
csrw mtvec,t0
li s0,0x80002000
li t0,-1
csrw pmpaddr0,t0
li t0,8
csrw pmpcfg0,t0
li t0,0x1800
csrc mstatus,t0
li t0,0x20000
csrs mstatus,t0
fault_site:
lr.d t1,(s0)
j fail
.balign 4
handler:
li t0,0x20000
csrc mstatus,t0
csrr t0,mcause
li t1,5
bne t0,t1,fail
csrr t0,mepc
la t1,fault_site
bne t0,t1,fail
csrr t0,mtval
bne t0,s0,fail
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
