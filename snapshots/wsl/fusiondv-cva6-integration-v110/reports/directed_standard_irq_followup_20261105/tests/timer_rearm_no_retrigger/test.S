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
la t0,handler
csrw mtvec,t0
li s0,0
li s1,0x02004000
sd zero,0(s1)
fence iorw,iorw
li t0,0x80
csrw mie,t0
csrsi mstatus,8
li t2,512
wait_timer: addi t2,t2,-1
bnez t2,wait_timer
li t0,1
bne s0,t0,fail
csrr t0,mip
andi t0,t0,0x80
bnez t0,fail
j irq_done
.balign 4
handler:
bnez s0,fail
csrr t0,mcause
li t1,0x8000000000000007
bne t0,t1,fail
li s0,1
li t1,-1
sd t1,0(s1)
fence iorw,iorw
mret
irq_done:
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
