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
jal ra,patch_target
li t0,1
bne a1,t0,fail
la t0,patch_target
li t1,0x0000806700200593
sd t1,0(t0)
fence rw,rw
jal ra,patch_target
mv s1,a1
li t0,1
beq s1,t0,before_ok
li t0,2
bne s1,t0,fail
before_ok: fence.i
jal ra,patch_target
li t0,2
bne a1,t0,fail
j fence_done
.balign 8
patch_target:
addi a1,zero,1
ret
fence_done:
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
