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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rne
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rtz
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rdn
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rup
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
fnmadd.s f2,f0,f1,f3,rmm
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
fnmadd.s f2,f0,f1,f3,rmm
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
fnmadd.s f2,f0,f1,f3,rmm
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
fnmadd.s f2,f0,f1,f3,rmm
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
fnmadd.s f2,f0,f1,f3,rmm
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
fnmadd.s f2,f0,f1,f3,rmm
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
fnmadd.s f2,f0,f1,f3,rmm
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
fnmadd.s f2,f0,f1,f3,rmm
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
fnmadd.s f2,f0,f1,f3,rmm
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
fnmadd.s f2,f0,f1,f3,rmm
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
