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
li x13, 0x771e6e5317e0c1fd
li x14, 0xddeb7161a118825c
li x15, 0xc62a15282797decd
li x16, 0x167b8b1a609cb661
li x17, 0xfbbf01a2aca76ed0
li x18, 0xa6195c0f30c9656
li x19, 0x41bd85c6d616cf79
li x20, 0xc99f2f4b803e7543
li x8, 0x6d1b612366fbe904
fmv.d.x f13, x8
li x8, 0x1c3ec7fab8c72d91
fmv.d.x f14, x8
li x8, 0xd62293787811445a
fmv.d.x f15, x8
li x8, 0x31c1c35f49d91aed
fmv.d.x f16, x8
li x8, 0xd28e88f9f9326fdd
fmv.d.x f17, x8
li x8, 0xbae459d3ad59ec67
fmv.d.x f18, x8
li x8, 0x38d8b315b1284351
fmv.d.x f19, x8
li x8, 0x96a6d1bde6cebd82
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xec26e7dbcb4240cb
sd x10, 0(x9)
li x10, 0x9286c1f36eb64869
sd x10, 8(x9)
li x10, 0x19896a28e2131735
sd x10, 16(x9)
li x10, 0x1bf5db476455f26d
sd x10, 24(x9)
li x10, 0x6b15bbcc6a7762d
sd x10, 32(x9)
li x10, 0x3f9d253ea3b37a51
sd x10, 40(x9)
li x10, 0xcc2e83e16eaf6558
sd x10, 48(x9)
li x10, 0x4350bc482cb79e69
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f17, f14, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
flt.d x19, f16, f16
csrrs x20, fflags, x0
fadd.d f20, f19, f18, rup
csrrs x18, fflags, x0
fence.i
mulw x19, x16, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 2
subw x14, x20, x19
li x2, 2415919050
c.lwsp x18, 16(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x20
fmadd.s f14, f16, f18, f13, dyn
csrrs x15, fflags, x0
fence.i
mulw x16, x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 14(x11)
fcvt.d.lu f19, x14, dyn
csrrs x13, fflags, x0
sraiw x16, x14, 30
fdiv.s f15, f15, f19, rne
csrrs x17, fflags, x0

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
