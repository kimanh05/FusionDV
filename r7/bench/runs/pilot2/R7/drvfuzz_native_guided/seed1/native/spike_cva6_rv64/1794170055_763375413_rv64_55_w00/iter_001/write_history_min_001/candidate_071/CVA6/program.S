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
li x13, 0xe46c6beddd24411a
li x14, 0x3a6677a1b24ddcad
li x15, 0x87f031e04d5e276
li x16, 0x95800ee0788ee3ec
li x17, 0x822fd0b658f4b10a
li x18, 0xa0fd511b34798813
li x19, 0x42a511f3bf005213
li x20, 0xeb8c0754418fe88b
li x8, 0xbd977be35bb517c3
fmv.d.x f13, x8
li x8, 0x7dc60e0bb2be273c
fmv.d.x f14, x8
li x8, 0x5cc2f829413e21f6
fmv.d.x f15, x8
li x8, 0xa50266d2ee3c1e19
fmv.d.x f16, x8
li x8, 0xd6a43cbfdd667c32
fmv.d.x f17, x8
li x8, 0x922155cd3707624b
fmv.d.x f18, x8
li x8, 0x1d5d4597da5fe725
fmv.d.x f19, x8
li x8, 0x604a28bf3eb358b6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5a66a2144a9dfc6b
sd x10, 0(x9)
li x10, 0x66ac47a2e87cb5ff
sd x10, 8(x9)
li x10, 0xfbfcbfa79997eb27
sd x10, 16(x9)
li x10, 0x6500cc6b941bcd11
sd x10, 24(x9)
li x10, 0xa405c2d5ea14f638
sd x10, 32(x9)
li x10, 0x4c7714214e9f7083
sd x10, 40(x9)
li x10, 0x3045956f063aed92
sd x10, 48(x9)
li x10, 0x19c3c3221220965b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
c.mv x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x15, x17
csrrci x14, fflags, 13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f17, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.w f13, x20
csrrs x18, fflags, x0
fsgnjn.s f13, f13, f13
csrrs x16, fflags, x0
fcvt.l.s x16, f13, dyn
csrrs x20, fflags, x0
csrrs x13, fflags, x0
fmv.w.x f18, x18
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f19, x15, rmm
csrrs x20, fflags, x0
fence.i
fmadd.s f14, f19, f20, f13, dyn
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x16
csrrwi x17, dscratch0, 28
li x11, 2415919048
sh x15, 15(x11)
csrrs x15, fflags, x0
fence.tso
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x14, 1904
fmv.x.d x16, f15
csrrs x20, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x13
c.li x18, 15
li x10, 2415919045
lbu x14, 8(x10)
fsgnjn.s f13, f15, f15
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x17, x14
fdiv.s f19, f20, f20, rtz
csrrs x13, fflags, x0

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
