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
csrw fflags,zero
li t0,0xffffffff00000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
case_0:
fsgnjn.s f2,f0,f1
flags_0:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff80000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
case_1:
fsgnjn.s f2,f0,f1
flags_1:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
case_2:
fsgnjn.s f2,f0,f1
flags_2:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffbf800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
case_3:
fsgnjn.s f2,f0,f1
flags_3:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
case_4:
fsgnjn.s f2,f0,f1
flags_4:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffff800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
case_5:
fsgnjn.s f2,f0,f1
flags_5:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7fc00001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
case_6:
fsgnjn.s f2,f0,f1
flags_6:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
case_7:
fsgnjn.s f2,f0,f1
flags_7:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
case_8:
fsgnjn.s f2,f0,f1
flags_8:
csrr t6,fflags
fmv.x.d t3,f2
li a0,1
j finish
fail: li a0,3
finish:
la t0,tohost
sd a0,0(t0)
fence rw,rw
halt: j halt
.section .data,"aw",@progbits
.balign 8
scratch: .dword 0,0
.section .tohost,"aw",@progbits
.balign 64
.globl tohost
tohost: .dword 0
.balign 64
.globl fromhost
fromhost: .dword 0
