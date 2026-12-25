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
fmul.d f2,f0,f1,rne
flags_0:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_1:
fmul.d f2,f0,f1,rne
flags_1:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_2:
fmul.d f2,f0,f1,rne
flags_2:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_3:
fmul.d f2,f0,f1,rne
flags_3:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_4:
fmul.d f2,f0,f1,rne
flags_4:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_5:
fmul.d f2,f0,f1,rne
flags_5:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_6:
fmul.d f2,f0,f1,rne
flags_6:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_7:
fmul.d f2,f0,f1,rne
flags_7:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_8:
fmul.d f2,f0,f1,rne
flags_8:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7fefffffffffffff
fmv.d.x f0,t0
li t0,0x7fefffffffffffff
fmv.d.x f1,t0
case_9:
fmul.d f2,f0,f1,rne
flags_9:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3fe0000000000000
fmv.d.x f1,t0
case_10:
fmul.d f2,f0,f1,rne
flags_10:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_11:
fmul.d f2,f0,f1,rtz
flags_11:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_12:
fmul.d f2,f0,f1,rtz
flags_12:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_13:
fmul.d f2,f0,f1,rtz
flags_13:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_14:
fmul.d f2,f0,f1,rtz
flags_14:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_15:
fmul.d f2,f0,f1,rtz
flags_15:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_16:
fmul.d f2,f0,f1,rtz
flags_16:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_17:
fmul.d f2,f0,f1,rtz
flags_17:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_18:
fmul.d f2,f0,f1,rtz
flags_18:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_19:
fmul.d f2,f0,f1,rtz
flags_19:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7fefffffffffffff
fmv.d.x f0,t0
li t0,0x7fefffffffffffff
fmv.d.x f1,t0
case_20:
fmul.d f2,f0,f1,rtz
flags_20:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3fe0000000000000
fmv.d.x f1,t0
case_21:
fmul.d f2,f0,f1,rtz
flags_21:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_22:
fmul.d f2,f0,f1,rdn
flags_22:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_23:
fmul.d f2,f0,f1,rdn
flags_23:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_24:
fmul.d f2,f0,f1,rdn
flags_24:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_25:
fmul.d f2,f0,f1,rdn
flags_25:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_26:
fmul.d f2,f0,f1,rdn
flags_26:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_27:
fmul.d f2,f0,f1,rdn
flags_27:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_28:
fmul.d f2,f0,f1,rdn
flags_28:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_29:
fmul.d f2,f0,f1,rdn
flags_29:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_30:
fmul.d f2,f0,f1,rdn
flags_30:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7fefffffffffffff
fmv.d.x f0,t0
li t0,0x7fefffffffffffff
fmv.d.x f1,t0
case_31:
fmul.d f2,f0,f1,rdn
flags_31:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3fe0000000000000
fmv.d.x f1,t0
case_32:
fmul.d f2,f0,f1,rdn
flags_32:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_33:
fmul.d f2,f0,f1,rup
flags_33:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_34:
fmul.d f2,f0,f1,rup
flags_34:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_35:
fmul.d f2,f0,f1,rup
flags_35:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_36:
fmul.d f2,f0,f1,rup
flags_36:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_37:
fmul.d f2,f0,f1,rup
flags_37:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_38:
fmul.d f2,f0,f1,rup
flags_38:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_39:
fmul.d f2,f0,f1,rup
flags_39:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_40:
fmul.d f2,f0,f1,rup
flags_40:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_41:
fmul.d f2,f0,f1,rup
flags_41:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7fefffffffffffff
fmv.d.x f0,t0
li t0,0x7fefffffffffffff
fmv.d.x f1,t0
case_42:
fmul.d f2,f0,f1,rup
flags_42:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3fe0000000000000
fmv.d.x f1,t0
case_43:
fmul.d f2,f0,f1,rup
flags_43:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x0
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_44:
fmul.d f2,f0,f1,rmm
flags_44:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x8000000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_45:
fmul.d f2,f0,f1,rmm
flags_45:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x3ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_46:
fmul.d f2,f0,f1,rmm
flags_46:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xbff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_47:
fmul.d f2,f0,f1,rmm
flags_47:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_48:
fmul.d f2,f0,f1,rmm
flags_48:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xfff0000000000000
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_49:
fmul.d f2,f0,f1,rmm
flags_49:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff8000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_50:
fmul.d f2,f0,f1,rmm
flags_50:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7ff0000000000001
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_51:
fmul.d f2,f0,f1,rmm
flags_51:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3ff0000000000000
fmv.d.x f1,t0
case_52:
fmul.d f2,f0,f1,rmm
flags_52:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x7fefffffffffffff
fmv.d.x f0,t0
li t0,0x7fefffffffffffff
fmv.d.x f1,t0
case_53:
fmul.d f2,f0,f1,rmm
flags_53:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0x1
fmv.d.x f0,t0
li t0,0x3fe0000000000000
fmv.d.x f1,t0
case_54:
fmul.d f2,f0,f1,rmm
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
