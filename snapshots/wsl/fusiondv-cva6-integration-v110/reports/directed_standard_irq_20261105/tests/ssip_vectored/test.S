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
la t0,vector_table
ori t0,t0,1
csrw stvec,t0
csrr t1,stvec
bne t0,t1,fail
li t0,-1
csrw pmpaddr0,t0
li t0,31
csrw pmpcfg0,t0
csrw satp,zero
li t0,2
csrw mideleg,t0
csrs mip,t0
csrw sie,t0
csrr t1,sip
and t1,t1,t0
bne t1,t0,fail
csrsi sstatus,2
la t0,wait_start
csrw mepc,t0
li t0,0x1800
csrc mstatus,t0
li t0,0x800
csrs mstatus,t0
mret
j fail
wait_start:
li t2,256
poll: addi t2,t2,-1
bnez t2,poll
wait_end: j fail
.balign 256
vector_table:
j fail
j handler
j fail
j fail
j fail
j fail
j fail
j fail
j fail
j fail
j fail
j fail
handler:
csrr t0,scause
li t1,0x8000000000000001
bne t0,t1,fail
csrr t0,stval
bnez t0,fail
csrr t0,sepc
la t1,wait_start
bltu t0,t1,fail
la t1,wait_end
bltu t1,t0,fail
csrr t0,sstatus
andi t0,t0,0x122
li t1,288
bne t0,t1,fail
csrw sie,zero
csrci sip,2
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
