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
csrw mcounteren,t0
csrw scounteren,t0
csrci mcountinhibit,5
li t0,-1
csrw pmpaddr0,t0
li t0,31
csrw pmpcfg0,t0
csrw satp,zero
csrw medeleg,zero
la t0,trap_check
csrw mtvec,t0
la t0,lower
csrw mepc,t0
li t0,0x1800
csrc mstatus,t0
li t0,2048
csrs mstatus,t0
mret
lower:
csrr t1,cycle
csrr t2,instret
nop
nop
csrr t3,cycle
csrr t4,instret
sltu s0,t1,t3
sltu s1,t2,t4
and s0,s0,s1
expected_trap: .word 0
j fail
trap_check:
csrr t0,mcause
li t1,2
bne t0,t1,fail
csrr t0,mepc
la t1,expected_trap
bne t0,t1,fail
li t0,1
bne s0,t0,fail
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
