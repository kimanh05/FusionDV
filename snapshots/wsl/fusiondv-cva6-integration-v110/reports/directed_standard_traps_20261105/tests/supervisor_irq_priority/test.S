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
li t0,0x222
csrw mideleg,t0
csrs mip,t0
csrw sie,t0
la t0,handler
csrw stvec,t0
li s0,0
csrsi sstatus,2
la t0,lower
csrw mepc,t0
li t0,0x1800
csrc mstatus,t0
li t0,0x800
csrs mstatus,t0
mret
lower: j fail
.balign 256
handler:
csrr t0,scause
li t1,1
slli t1,t1,63
bltu t0,t1,fail
sub t0,t0,t1
csrr t2,sip
csrr t3,sie
and t2,t2,t3
andi t2,t2,0x222
beqz s0,first
li t1,1
beq s0,t1,second
li t1,2
bne s0,t1,fail
li t1,5
bne t0,t1,fail
li t1,0x20
bne t2,t1,fail
csrc sie,t1
j priority_done
first: li t1,9
bne t0,t1,fail
li t1,0x222
bne t2,t1,fail
li t1,0x200
j advance
second: li t1,1
bne t0,t1,fail
li t1,0x22
bne t2,t1,fail
li t1,2
advance: csrc sie,t1
addi s0,s0,1
sret
priority_done:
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
