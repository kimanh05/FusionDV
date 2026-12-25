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
la t0,_start
ld t1,0(t0)
li t2,0x12345678
lr.d.aq t3,(t0)
sc.d.rl t4,t2,(t0)
ld t5,0(t0)
sd t1,0(t0)
bnez t4,fail
bne t3,t1,fail
bne t5,t2,fail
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
