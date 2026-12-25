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
la t0,handler
csrw mtvec,t0
trap_pc: ecall
j fail
.balign 4
handler:
read_cause: csrr t1,mcause
read_epc: csrr s0,mepc
read_tval: csrr s1,mtval
la t0,trap_pc
bne t0,s0,fail
li t2,11
bne t1,t2,fail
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
