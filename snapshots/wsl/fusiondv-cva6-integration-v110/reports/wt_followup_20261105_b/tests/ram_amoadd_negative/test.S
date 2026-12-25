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
la s0,test_data
li t0,41
sd t0,0(s0)
li t1,1
amoadd.d.aqrl t2,t1,(s0)
ld t3,0(s0)
li t4,43
bne t2,t0,fail
bne t3,t4,fail
j done
.balign 8
test_data: .dword 0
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
