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
li x13, 0x59c70582a735b582
li x14, 0xf301b7a907f390d8
li x15, 0xb52a25b0f7c95f4
li x16, 0x79cd2068c5cb440a
li x17, 0xa8bd992478356bff
li x18, 0xc361798e92666041
li x19, 0x16b3b04271ec0c90
li x20, 0xc710e201f32e3c51
li x8, 0xb2cd4e74a8dc98ed
fmv.d.x f13, x8
li x8, 0xbdc5e34fc0321e66
fmv.d.x f14, x8
li x8, 0xe44bc9449c0acd11
fmv.d.x f15, x8
li x8, 0x4ef2c759f53cb30d
fmv.d.x f16, x8
li x8, 0x290d43c00123837c
fmv.d.x f17, x8
li x8, 0xd3cfe372dd51f16b
fmv.d.x f18, x8
li x8, 0x81ac7a9695e33e3a
fmv.d.x f19, x8
li x8, 0x972b033f9041080c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xba4edd7a54172082
sd x10, 0(x9)
li x10, 0xdbea342b879bd687
sd x10, 8(x9)
li x10, 0x37587ee35828755e
sd x10, 16(x9)
li x10, 0xd0872f4ced9795dc
sd x10, 24(x9)
li x10, 0x8d6100eb68b936f2
sd x10, 32(x9)
li x10, 0x1c59c5764caeb619
sd x10, 40(x9)
li x10, 0x8785d3c8c28a2e54
sd x10, 48(x9)
li x10, 0x54f760e05cc9a4b0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7352801057272398399 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2163028608362927796 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f15, dyn # Post data-sensitive cleanup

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
