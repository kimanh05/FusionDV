    .section .text
    .globl   _start

_start:
    la       t0, trap_handler
    csrw     mtvec, t0

    csrr     t0, mstatus
    li       t1, 0x00003000         # enable FPU (FS = 0b11)
    or       t0, t0, t1
    csrw     mstatus, t0
    csrw     fcsr, x0               # clear floating-point status

    j        user_code

user_code:
li x13, 0x10c2653cd29905bf
li x14, 0x29347ecf00ed2731
li x15, 0x69e3551136b1b2d9
li x16, 0x304a70affd0415
li x17, 0xf88cdd5303af154
li x18, 0xc3a1d9f3669c7e66
li x19, 0xd3720e2e975048fd
li x20, 0x260c723d1bbfc37e
li x8, 0x4fa1e9eb777a5aab
fmv.d.x f13, x8
li x8, 0xce83a3e56be6f870
fmv.d.x f14, x8
li x8, 0xff89bd01dabae589
fmv.d.x f15, x8
li x8, 0x46441d2a1f173e34
fmv.d.x f16, x8
li x8, 0x22b2b32c1d128115
fmv.d.x f17, x8
li x8, 0xb41c8a345892d5b0
fmv.d.x f18, x8
li x8, 0x8464915e898b470c
fmv.d.x f19, x8
li x8, 0x3727fac6fd9e4762
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca79172e7038fad9
sd x10, 0(x9)
li x10, 0xc222d4cd918bb1fd
sd x10, 8(x9)
li x10, 0x1c92595de5c4abc9
sd x10, 16(x9)
li x10, 0x908ecf909e00bb3b
sd x10, 24(x9)
li x10, 0x8100fce2a579d629
sd x10, 32(x9)
li x10, 0xb5fea0ace4c606e0
sd x10, 40(x9)
li x10, 0x992e1f7f82169984
sd x10, 48(x9)
li x10, 0x516e50ad09e07b81
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fsgnjn.s f18, f13, f18
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x13, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x20, 11
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x16
fround.d f14, f14, rne
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x17, x14, x14
li x2, 2415919034
c.ldsp x16, 8(sp)
li x14, -6597907278589394470
csrrw x20, instret, x14
csrrsi x18, mcause, 4
mulw x20, x18, x16
feq.d x13, f15, f16
csrrs x15, fflags, x0
li x12, 2415919044
c.lw x13, 12(x12)
fmax.d f19, f17, f19
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 4(x10)
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
fltq.s x15, f18, f17
csrrs x13, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
xori x14, x17, 1942
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, 27
sraw x13, x18, x17
addiw x17, x17, 1564
remu x13, x14, x15
srliw x14, x18, 2
sub x13, x18, x16
rem x17, x20, x16
fence.i
fmv.x.w x16, f20
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x16, 900
srli x13, x17, 29
fence rw, ior
fnmsub.s f15, f15, f15, f17, dyn
csrrs x15, fflags, x0
li x2, 2415919066
c.lwsp x17, 16(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x15, fflags, x0
fence.i
fcvt.d.l f18, x15, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3945109257 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2699326511 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x19, 10
li x16, -740877536207800359
csrrs x18, mscratch, x16
fcvt.d.lu f17, x13, dyn
csrrs x16, fflags, x0
fleq.s x20, f20, f15
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x14
fmaxm.d f18, f15, f19
csrrs x14, fflags, x0
fminm.d f20, f18, f15
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
xori x18, x20, -1337
fmv.x.w x16, f17
csrrs x20, fflags, x0
froundnx.s f17, f13, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
srliw x15, x13, 23
fmul.s f13, f13, f19, dyn
csrrs x13, fflags, x0
mulhu x18, x19, x17
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x14, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
c.li x16, -27
fsgnj.s f16, f13, f17
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
fence.i
csrrci x15, fcsr, 13
fmadd.s f16, f15, f13, f14, rup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f17, f20, f16, rtz
csrrs x18, fflags, x0
remw x14, x16, x19
fcvt.l.d x18, f20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x16, x14, x16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x11)
mulw x19, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x18, f19, dyn
csrrs x14, fflags, x0
fminm.s f14, f14, f13
csrrs x19, fflags, x0
li x8, 2415919054
c.sw x15, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
remw x13, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraiw x16, x13, 29
c.li x18, 29
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f16, f16, f14
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x19, -1069692966355870874

exit:
    li       t0, 1                  # always report success (exit code 0)
    la       t1, tohost
    sd       t0, 0(t1)
1:
    j        1b

    .align   2
trap_handler:
    csrr     t0, mepc               # offending PC
    csrr     t1, mcause             # trap cause
    slli     t5, t1, 1              # clear interrupt bit -> synchronous cause only
    srli     t1, t5, 1

    li       t2, 2                  # default length (compressed)
    li       t3, 2                  # illegal instruction -> mtval holds encoding
    beq      t1, t3, use_mtval
    li       t3, 1                  # instruction access fault
    beq      t1, t3, update_mepc
    li       t3, 12                 # instruction page fault
    beq      t1, t3, update_mepc

    lhu      t4, 0(t0)              # fetch lower half-word of instruction
    j        decode_length

use_mtval:
    csrr     t4, mtval              # mtval contains the faulting instruction

decode_length:
    andi     t4, t4, 3
    li       t3, 3
    bne      t4, t3, compressed_len
    li       t2, 4                  # standard 32-bit instruction
    j        update_mepc

compressed_len:
    li       t2, 2                  # compressed instruction

update_mepc:
    add      t0, t0, t2             # skip offending instruction
    csrw     mepc, t0
    csrw     mcause, x0
    csrw     mtval, x0
    csrw     mip, x0
    mret

    .section .tohost,"aw",@progbits
    .align   6
    .globl   tohost
    .globl   fromhost
tohost:
    .dword  0
fromhost:
    .dword  0
