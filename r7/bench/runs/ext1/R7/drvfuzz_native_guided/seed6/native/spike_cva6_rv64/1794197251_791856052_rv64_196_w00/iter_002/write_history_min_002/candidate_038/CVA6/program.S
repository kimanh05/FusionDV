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
li x13, 0x1c9f8b31d6070b32
li x14, 0x40a54b2b6ed38311
li x15, 0x57a91dac2f1de846
li x16, 0x4b91516be48eea60
li x17, 0x9e326b9d6644338a
li x18, 0xd93b278940cd7794
li x19, 0xa3d363ea059e25f1
li x20, 0x94e2eb3edf0d285f
li x8, 0xfdaff7c5e1da59b
fmv.d.x f13, x8
li x8, 0x9406caa2f2c352fe
fmv.d.x f14, x8
li x8, 0x9ca9c328d119b5f1
fmv.d.x f15, x8
li x8, 0x5a6a846a063b2157
fmv.d.x f16, x8
li x8, 0xb1cfedc2a152e225
fmv.d.x f17, x8
li x8, 0xdbfae22ceca84328
fmv.d.x f18, x8
li x8, 0xea75ab11ef952ab2
fmv.d.x f19, x8
li x8, 0x70aed1986fd10371
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc63841f2f7b31252
sd x10, 0(x9)
li x10, 0xa2177eb46eaa4c31
sd x10, 8(x9)
li x10, 0x4fd4e77b81f9ac80
sd x10, 16(x9)
li x10, 0xa9f1c68937ebb8e4
sd x10, 24(x9)
li x10, 0x5bbf3c38bcb4e484
sd x10, 32(x9)
li x10, 0x9b325d94fc82f420
sd x10, 40(x9)
li x10, 0x57cfc7e136f20144
sd x10, 48(x9)
li x10, 0x604a94f135aa626b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f14, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f17, f13, f14, f20, rmm
csrrs x18, fflags, x0
fnmadd.d f17, f14, f16, f18, rup
csrrs x20, fflags, x0
fsub.s f20, f20, f15, rup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 727978875026309906
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x17, cycle, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f17, f13, dyn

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
