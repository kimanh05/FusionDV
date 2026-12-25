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
li t0,-1
csrw pmpaddr0,t0
li t0,31
csrw pmpcfg0,t0
csrw satp,zero
li t0,0
csrw medeleg,t0
la t0,handler
csrw mtvec,t0
la t0,call_site
csrw mepc,t0
li t0,0x1800
csrc mstatus,t0
li t0,2048
csrs mstatus,t0
mret
call_site: ecall
j fail
.balign 256
handler:
csrr t0,mcause
li t1,9
bne t0,t1,fail
csrr t0,mepc
la t1,call_site
bne t0,t1,fail
csrr s2,mtval
csrr t0,mstatus
srli t0,t0,11
andi t0,t0,3
li t1,1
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
