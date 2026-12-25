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
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_0:
fdiv.d f2,f0,f1,rne
flags_0:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_1:
fdiv.d f2,f0,f1,rne
flags_1:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_2:
fdiv.d f2,f0,f1,rne
flags_2:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_3:
fdiv.d f2,f0,f1,rne
flags_3:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_4:
fdiv.d f2,f0,f1,rne
flags_4:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_5:
fdiv.d f2,f0,f1,rne
flags_5:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_6:
fdiv.d f2,f0,f1,rne
flags_6:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_7:
fdiv.d f2,f0,f1,rne
flags_7:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_8:
fdiv.d f2,f0,f1,rne
flags_8:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x4000000000000000
fmv.d.x f1,t0
case_9:
fdiv.d f2,f0,f1,rne
flags_9:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x0
fmv.d.x f1,t0
case_10:
fdiv.d f2,f0,f1,rne
flags_10:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_11:
fdiv.d f2,f0,f1,rtz
flags_11:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_12:
fdiv.d f2,f0,f1,rtz
flags_12:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_13:
fdiv.d f2,f0,f1,rtz
flags_13:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_14:
fdiv.d f2,f0,f1,rtz
flags_14:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_15:
fdiv.d f2,f0,f1,rtz
flags_15:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_16:
fdiv.d f2,f0,f1,rtz
flags_16:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_17:
fdiv.d f2,f0,f1,rtz
flags_17:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_18:
fdiv.d f2,f0,f1,rtz
flags_18:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_19:
fdiv.d f2,f0,f1,rtz
flags_19:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x4000000000000000
fmv.d.x f1,t0
case_20:
fdiv.d f2,f0,f1,rtz
flags_20:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x0
fmv.d.x f1,t0
case_21:
fdiv.d f2,f0,f1,rtz
flags_21:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_22:
fdiv.d f2,f0,f1,rdn
flags_22:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_23:
fdiv.d f2,f0,f1,rdn
flags_23:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_24:
fdiv.d f2,f0,f1,rdn
flags_24:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_25:
fdiv.d f2,f0,f1,rdn
flags_25:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_26:
fdiv.d f2,f0,f1,rdn
flags_26:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_27:
fdiv.d f2,f0,f1,rdn
flags_27:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_28:
fdiv.d f2,f0,f1,rdn
flags_28:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_29:
fdiv.d f2,f0,f1,rdn
flags_29:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_30:
fdiv.d f2,f0,f1,rdn
flags_30:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x4000000000000000
fmv.d.x f1,t0
case_31:
fdiv.d f2,f0,f1,rdn
flags_31:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x0
fmv.d.x f1,t0
case_32:
fdiv.d f2,f0,f1,rdn
flags_32:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_33:
fdiv.d f2,f0,f1,rup
flags_33:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_34:
fdiv.d f2,f0,f1,rup
flags_34:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_35:
fdiv.d f2,f0,f1,rup
flags_35:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_36:
fdiv.d f2,f0,f1,rup
flags_36:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_37:
fdiv.d f2,f0,f1,rup
flags_37:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_38:
fdiv.d f2,f0,f1,rup
flags_38:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_39:
fdiv.d f2,f0,f1,rup
flags_39:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_40:
fdiv.d f2,f0,f1,rup
flags_40:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_41:
fdiv.d f2,f0,f1,rup
flags_41:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x4000000000000000
fmv.d.x f1,t0
case_42:
fdiv.d f2,f0,f1,rup
flags_42:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x0
fmv.d.x f1,t0
case_43:
fdiv.d f2,f0,f1,rup
flags_43:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_44:
fdiv.d f2,f0,f1,rmm
flags_44:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_45:
fdiv.d f2,f0,f1,rmm
flags_45:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_46:
fdiv.d f2,f0,f1,rmm
flags_46:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_47:
fdiv.d f2,f0,f1,rmm
flags_47:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_48:
fdiv.d f2,f0,f1,rmm
flags_48:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_49:
fdiv.d f2,f0,f1,rmm
flags_49:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_50:
fdiv.d f2,f0,f1,rmm
flags_50:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_51:
fdiv.d f2,f0,f1,rmm
flags_51:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_52:
fdiv.d f2,f0,f1,rmm
flags_52:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x4000000000000000
fmv.d.x f1,t0
case_53:
fdiv.d f2,f0,f1,rmm
flags_53:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x0
fmv.d.x f1,t0
case_54:
fdiv.d f2,f0,f1,rmm
flags_54:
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
