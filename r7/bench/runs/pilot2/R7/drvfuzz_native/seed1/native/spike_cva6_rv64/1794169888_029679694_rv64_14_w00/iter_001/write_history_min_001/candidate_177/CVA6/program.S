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
li x13, 0xa2d1d91682275eb5
li x14, 0x1c9e3857b9a2f88f
li x15, 0xa6ef25be3bfceac4
li x16, 0x914924510409fcf3
li x17, 0x16b2d82e00c4e42
li x18, 0xb89582c91638b39b
li x19, 0x332cd6582d812dd7
li x20, 0x98455246aa002e41
li x8, 0x65e9314b78fbe129
fmv.d.x f13, x8
li x8, 0x6ce2c6391105a570
fmv.d.x f14, x8
li x8, 0x7344666d6801fab2
fmv.d.x f15, x8
li x8, 0xa936b9359fbb0a9a
fmv.d.x f16, x8
li x8, 0x6fcab6a06bef5af2
fmv.d.x f17, x8
li x8, 0xc6d614c58492469e
fmv.d.x f18, x8
li x8, 0x711c56f67f58d504
fmv.d.x f19, x8
li x8, 0xe0d1aa79f8cb7466
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6f6267cf168467bf
sd x10, 0(x9)
li x10, 0xa4cc9509a998a2be
sd x10, 8(x9)
li x10, 0x33a9fe20e399d634
sd x10, 16(x9)
li x10, 0xc36becb0f8fbcbed
sd x10, 24(x9)
li x10, 0xe0bb4c73799cd03
sd x10, 32(x9)
li x10, 0x7749b0c7bd929ae1
sd x10, 40(x9)
li x10, 0xb6a295b5acf3199f
sd x10, 48(x9)
li x10, 0xa3d7f2917ad0d5f8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.s f18, f19, f14, dyn # Post data-sensitive cleanup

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
