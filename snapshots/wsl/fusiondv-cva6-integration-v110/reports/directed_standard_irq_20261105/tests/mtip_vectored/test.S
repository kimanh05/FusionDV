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
csrw mtvec,t0
csrr t1,mtvec
bne t0,t1,fail
li t0,0x02004000
sd zero,0(t0)
fence iorw,iorw
li t0,128
csrw mie,t0
wait_start:
csrsi mstatus,8
li t2,256
poll: addi t2,t2,-1
bnez t2,poll
wait_end: j fail
.balign 256
vector_table:
j fail
j fail
j fail
j fail
j fail
j fail
j fail
j handler
j fail
j fail
j fail
j fail
handler:
csrr t0,mcause
li t1,0x8000000000000007
bne t0,t1,fail
csrr t0,mtval
bnez t0,fail
csrr t0,mepc
la t1,wait_start
bltu t0,t1,fail
la t1,wait_end
bltu t1,t0,fail
csrr t0,mstatus
andi t0,t0,0x88
li t1,128
bne t0,t1,fail
li t0,0x02004000
li t1,-1
sd t1,0(t0)
fence iorw,iorw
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
