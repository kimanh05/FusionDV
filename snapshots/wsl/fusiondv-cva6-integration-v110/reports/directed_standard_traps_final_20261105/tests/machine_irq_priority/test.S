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
csrci mstatus,8
csrw mideleg,zero
la t0,handler
csrw mtvec,t0
li t0,0x02000000
li t1,1
sw t1,0(t0)
li t0,0x02004000
sd zero,0(t0)
fence iorw,iorw
li t0,0x88
csrw mie,t0
li s0,0
csrsi mstatus,8
li t0,256
wait: addi t0,t0,-1
bnez t0,wait
j fail
handler:
csrr t0,mcause
li t1,1
slli t1,t1,63
bltu t0,t1,fail
sub t0,t0,t1
csrr t2,mip
csrr t3,mie
and t2,t2,t3
andi t2,t2,0x88
beqz s0,first
li t1,7
bne t0,t1,fail
li t1,0x80
bne t2,t1,fail
li t0,0x02004000
li t1,-1
sd t1,0(t0)
fence iorw,iorw
j done
first: li t1,3
bne t0,t1,fail
li t1,0x88
bne t2,t1,fail
li t0,0x02000000
sw zero,0(t0)
fence iorw,iorw
csrci mie,8
li s0,1
mret
done:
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
