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
li t0,0x0
fmv.d.x f0,t0
case_0:
fsqrt.d f2,f0,rne
flags_0:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
case_1:
fsqrt.d f2,f0,rne
flags_1:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_2:
fsqrt.d f2,f0,rne
flags_2:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
case_3:
fsqrt.d f2,f0,rne
flags_3:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
case_4:
fsqrt.d f2,f0,rne
flags_4:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
case_5:
fsqrt.d f2,f0,rne
flags_5:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
case_6:
fsqrt.d f2,f0,rne
flags_6:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
case_7:
fsqrt.d f2,f0,rne
flags_7:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
case_8:
fsqrt.d f2,f0,rne
flags_8:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x4000000000000000
fmv.d.x f0,t0
case_9:
fsqrt.d f2,f0,rne
flags_9:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
case_10:
fsqrt.d f2,f0,rtz
flags_10:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
case_11:
fsqrt.d f2,f0,rtz
flags_11:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_12:
fsqrt.d f2,f0,rtz
flags_12:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
case_13:
fsqrt.d f2,f0,rtz
flags_13:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
case_14:
fsqrt.d f2,f0,rtz
flags_14:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
case_15:
fsqrt.d f2,f0,rtz
flags_15:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
case_16:
fsqrt.d f2,f0,rtz
flags_16:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
case_17:
fsqrt.d f2,f0,rtz
flags_17:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
case_18:
fsqrt.d f2,f0,rtz
flags_18:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x4000000000000000
fmv.d.x f0,t0
case_19:
fsqrt.d f2,f0,rtz
flags_19:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
case_20:
fsqrt.d f2,f0,rdn
flags_20:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
case_21:
fsqrt.d f2,f0,rdn
flags_21:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_22:
fsqrt.d f2,f0,rdn
flags_22:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
case_23:
fsqrt.d f2,f0,rdn
flags_23:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
case_24:
fsqrt.d f2,f0,rdn
flags_24:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
case_25:
fsqrt.d f2,f0,rdn
flags_25:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
case_26:
fsqrt.d f2,f0,rdn
flags_26:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
case_27:
fsqrt.d f2,f0,rdn
flags_27:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
case_28:
fsqrt.d f2,f0,rdn
flags_28:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x4000000000000000
fmv.d.x f0,t0
case_29:
fsqrt.d f2,f0,rdn
flags_29:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
case_30:
fsqrt.d f2,f0,rup
flags_30:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
case_31:
fsqrt.d f2,f0,rup
flags_31:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_32:
fsqrt.d f2,f0,rup
flags_32:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
case_33:
fsqrt.d f2,f0,rup
flags_33:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
case_34:
fsqrt.d f2,f0,rup
flags_34:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
case_35:
fsqrt.d f2,f0,rup
flags_35:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
case_36:
fsqrt.d f2,f0,rup
flags_36:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
case_37:
fsqrt.d f2,f0,rup
flags_37:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
case_38:
fsqrt.d f2,f0,rup
flags_38:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x4000000000000000
fmv.d.x f0,t0
case_39:
fsqrt.d f2,f0,rup
flags_39:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
case_40:
fsqrt.d f2,f0,rmm
flags_40:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
case_41:
fsqrt.d f2,f0,rmm
flags_41:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
case_42:
fsqrt.d f2,f0,rmm
flags_42:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
case_43:
fsqrt.d f2,f0,rmm
flags_43:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
case_44:
fsqrt.d f2,f0,rmm
flags_44:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
case_45:
fsqrt.d f2,f0,rmm
flags_45:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
case_46:
fsqrt.d f2,f0,rmm
flags_46:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
case_47:
fsqrt.d f2,f0,rmm
flags_47:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
case_48:
fsqrt.d f2,f0,rmm
flags_48:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x4000000000000000
fmv.d.x f0,t0
case_49:
fsqrt.d f2,f0,rmm
flags_49:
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
