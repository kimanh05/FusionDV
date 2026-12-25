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
li t0,0x8ffffff8
li t1,0x12345
sd t1,0(t0)
ld t2,0(t0)
bne t1,t2,fail
li t3,0x76543
amoswap.d.aqrl t2,t3,(t0)
bne t1,t2,fail
lr.d.aq t2,(t0)
sc.d.rl t4,t1,(t0)
bnez t4,fail
bne t2,t3,fail
ld t2,0(t0)
bne t2,t1,fail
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
