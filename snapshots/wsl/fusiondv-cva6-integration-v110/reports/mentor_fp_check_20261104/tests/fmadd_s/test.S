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
li t0,0xffffffff3f800001
fmv.d.x f0,t0
li t0,0xffffffff3f7ffffe
fmv.d.x f1,t0
li t0,0xffffffffbf800000
fmv.d.x f3,t0
case_0:
fmadd.s f2,f0,f1,f3,rne
flags_0:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_1:
fmadd.s f2,f0,f1,f3,rne
flags_1:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff80000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_2:
fmadd.s f2,f0,f1,f3,rne
flags_2:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_3:
fmadd.s f2,f0,f1,f3,rne
flags_3:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffbf800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_4:
fmadd.s f2,f0,f1,f3,rne
flags_4:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_5:
fmadd.s f2,f0,f1,f3,rne
flags_5:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffff800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_6:
fmadd.s f2,f0,f1,f3,rne
flags_6:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7fc00001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_7:
fmadd.s f2,f0,f1,f3,rne
flags_7:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_8:
fmadd.s f2,f0,f1,f3,rne
flags_8:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_9:
fmadd.s f2,f0,f1,f3,rne
flags_9:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800001
fmv.d.x f0,t0
li t0,0xffffffff3f7ffffe
fmv.d.x f1,t0
li t0,0xffffffffbf800000
fmv.d.x f3,t0
case_10:
fmadd.s f2,f0,f1,f3,rtz
flags_10:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_11:
fmadd.s f2,f0,f1,f3,rtz
flags_11:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff80000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_12:
fmadd.s f2,f0,f1,f3,rtz
flags_12:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_13:
fmadd.s f2,f0,f1,f3,rtz
flags_13:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffbf800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_14:
fmadd.s f2,f0,f1,f3,rtz
flags_14:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_15:
fmadd.s f2,f0,f1,f3,rtz
flags_15:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffff800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_16:
fmadd.s f2,f0,f1,f3,rtz
flags_16:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7fc00001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_17:
fmadd.s f2,f0,f1,f3,rtz
flags_17:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_18:
fmadd.s f2,f0,f1,f3,rtz
flags_18:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_19:
fmadd.s f2,f0,f1,f3,rtz
flags_19:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800001
fmv.d.x f0,t0
li t0,0xffffffff3f7ffffe
fmv.d.x f1,t0
li t0,0xffffffffbf800000
fmv.d.x f3,t0
case_20:
fmadd.s f2,f0,f1,f3,rdn
flags_20:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_21:
fmadd.s f2,f0,f1,f3,rdn
flags_21:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff80000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_22:
fmadd.s f2,f0,f1,f3,rdn
flags_22:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_23:
fmadd.s f2,f0,f1,f3,rdn
flags_23:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffbf800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_24:
fmadd.s f2,f0,f1,f3,rdn
flags_24:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_25:
fmadd.s f2,f0,f1,f3,rdn
flags_25:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffff800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_26:
fmadd.s f2,f0,f1,f3,rdn
flags_26:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7fc00001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_27:
fmadd.s f2,f0,f1,f3,rdn
flags_27:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_28:
fmadd.s f2,f0,f1,f3,rdn
flags_28:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_29:
fmadd.s f2,f0,f1,f3,rdn
flags_29:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800001
fmv.d.x f0,t0
li t0,0xffffffff3f7ffffe
fmv.d.x f1,t0
li t0,0xffffffffbf800000
fmv.d.x f3,t0
case_30:
fmadd.s f2,f0,f1,f3,rup
flags_30:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_31:
fmadd.s f2,f0,f1,f3,rup
flags_31:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff80000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_32:
fmadd.s f2,f0,f1,f3,rup
flags_32:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_33:
fmadd.s f2,f0,f1,f3,rup
flags_33:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffbf800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_34:
fmadd.s f2,f0,f1,f3,rup
flags_34:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_35:
fmadd.s f2,f0,f1,f3,rup
flags_35:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffff800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_36:
fmadd.s f2,f0,f1,f3,rup
flags_36:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7fc00001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_37:
fmadd.s f2,f0,f1,f3,rup
flags_37:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_38:
fmadd.s f2,f0,f1,f3,rup
flags_38:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_39:
fmadd.s f2,f0,f1,f3,rup
flags_39:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800001
fmv.d.x f0,t0
li t0,0xffffffff3f7ffffe
fmv.d.x f1,t0
li t0,0xffffffffbf800000
fmv.d.x f3,t0
case_40:
fmadd.s f2,f0,f1,f3,rmm
flags_40:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_41:
fmadd.s f2,f0,f1,f3,rmm
flags_41:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff80000000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_42:
fmadd.s f2,f0,f1,f3,rmm
flags_42:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff3f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_43:
fmadd.s f2,f0,f1,f3,rmm
flags_43:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffbf800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_44:
fmadd.s f2,f0,f1,f3,rmm
flags_44:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_45:
fmadd.s f2,f0,f1,f3,rmm
flags_45:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffffff800000
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_46:
fmadd.s f2,f0,f1,f3,rmm
flags_46:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7fc00001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_47:
fmadd.s f2,f0,f1,f3,rmm
flags_47:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff7f800001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_48:
fmadd.s f2,f0,f1,f3,rmm
flags_48:
csrr t6,fflags
fmv.x.d t3,f2
csrw fflags,zero
li t0,0xffffffff00000001
fmv.d.x f0,t0
li t0,0xffffffff3f800000
fmv.d.x f1,t0
li t0,0xffffffff3f800000
fmv.d.x f3,t0
case_49:
fmadd.s f2,f0,f1,f3,rmm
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
