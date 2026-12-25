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
li x13, 0xf513055cb8a1e60c
li x14, 0x3eda3170790a4c38
li x15, 0xe4f0bc94e2727d3c
li x16, 0xbf1e3e9428637193
li x17, 0xe3d4535a65de8232
li x18, 0x2f10a7038c2c5082
li x19, 0x4405a406c81d14df
li x20, 0xd0d20c70a1f8fb87
li x8, 0xf8e567e7526514ba
fmv.d.x f13, x8
li x8, 0xc6239322acd9fc2e
fmv.d.x f14, x8
li x8, 0xd42bdbbbd4f9eb7f
fmv.d.x f15, x8
li x8, 0x666c21694f42bdff
fmv.d.x f16, x8
li x8, 0x23515086df3a3a01
fmv.d.x f17, x8
li x8, 0x7e8b86bc2024e203
fmv.d.x f18, x8
li x8, 0x8afcfd60d02b7abb
fmv.d.x f19, x8
li x8, 0x299a290c746b555e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x56b5c00dc51868eb
sd x10, 0(x9)
li x10, 0xa1512ab6dd6031b3
sd x10, 8(x9)
li x10, 0xebaf92d5cc4e2b0c
sd x10, 16(x9)
li x10, 0x2d055192e070bd3b
sd x10, 24(x9)
li x10, 0xb43a560e888ec0e1
sd x10, 32(x9)
li x10, 0x1a504b5558219c1e
sd x10, 40(x9)
li x10, 0x68ad5f36a5944a7d
sd x10, 48(x9)
li x10, 0xac87e9a53c61deaa
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f20, f13, f14
csrrs x15, fflags, x0
fdiv.d f16, f18, f17, rtz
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
