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
li x13, 0x2072a6ddec6ca913
li x14, 0xbeacc87daaecf949
li x15, 0x49308cd8c4ef3f79
li x16, 0xd365fa90f4f306c5
li x17, 0x13323fffb319eb5b
li x18, 0x93e7ac3780918cbd
li x19, 0x73af9efe822b166a
li x20, 0x33d3d8657dbc49f5
li x8, 0x122c2ac3ae7c33e5
fmv.d.x f13, x8
li x8, 0x647ae9bae65c8874
fmv.d.x f14, x8
li x8, 0x844f23f132d04b9c
fmv.d.x f15, x8
li x8, 0x8245565afe7f2d21
fmv.d.x f16, x8
li x8, 0x9270f959e44dc97c
fmv.d.x f17, x8
li x8, 0xfdfb0617c553ba84
fmv.d.x f18, x8
li x8, 0x5f35ec3489813cff
fmv.d.x f19, x8
li x8, 0x6d81d57a10fa38ca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb5a93b1f14613fe2
sd x10, 0(x9)
li x10, 0x6637a85d7446cf31
sd x10, 8(x9)
li x10, 0x4bc0b7d4232e9c1d
sd x10, 16(x9)
li x10, 0x6444db5b5ec75f15
sd x10, 24(x9)
li x10, 0x801ea937018fc6db
sd x10, 32(x9)
li x10, 0x6ac73a733243e028
sd x10, 40(x9)
li x10, 0x9de92ffe797ba85f
sd x10, 48(x9)
li x10, 0x29a38bed5d126d24
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4855658703974887458 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3207576701788722809 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f14, dyn # Post data-sensitive cleanup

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
