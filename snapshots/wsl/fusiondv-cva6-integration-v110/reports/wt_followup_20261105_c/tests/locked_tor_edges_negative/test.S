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
la t0,handler
csrw mtvec,t0
li s0,0x80008000
li t0,0x5a
sb t0,-1(s0)
sb t0,0(s0)
sb t0,15(s0)
sb t0,16(s0)
srli t0,s0,2
csrw pmpaddr0,t0
addi t0,t0,4
csrw pmpaddr1,t0
li t0,0x8900
csrw pmpcfg0,t0
li s1,0x1800
li s2,0x20800
li s3,0x20000
csrc mstatus,s1
csrs mstatus,s2
inside_lower: lbu t1,0(s0)
csrc mstatus,s3
li t2,0x5a
bne t1,t2,fail
csrc mstatus,s1
csrs mstatus,s2
inside_upper: lbu t1,15(s0)
csrc mstatus,s3
li t2,0x5a
bne t1,t2,fail
csrc mstatus,s1
csrs mstatus,s2
outside_lower: lbu t1,-1(s0)
csrc mstatus,s3
j fail
resume_outside_lower:
csrc mstatus,s1
csrs mstatus,s2
outside_upper: lbu t1,16(s0)
csrc mstatus,s3
j fail
resume_outside_upper:
j done
.balign 4
handler:
csrc mstatus,s3
csrr t1,mcause
li t2,7
bne t1,t2,fail
csrr t1,mepc
la t2,outside_lower
bne t1,t2,upper_fault
la t2,resume_outside_lower
j resume
upper_fault: la t2,outside_upper
bne t1,t2,fail
la t2,resume_outside_upper
resume: jr t2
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
