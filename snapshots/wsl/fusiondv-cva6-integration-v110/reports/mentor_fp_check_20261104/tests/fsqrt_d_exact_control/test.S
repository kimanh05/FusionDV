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
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_0:
fsqrt.d f2,f0,rne
flags_0:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_1:
fsqrt.d f2,f0,rtz
flags_1:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_2:
fsqrt.d f2,f0,rdn
flags_2:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_3:
fsqrt.d f2,f0,rup
flags_3:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_4:
fsqrt.d f2,f0,rmm
flags_4:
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
