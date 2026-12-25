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
li x13, 0x85e6bfe44957689a
li x14, 0x149f9856ffdb931f
li x15, 0x99949925f9c4d68c
li x16, 0xc59f1aca01777272
li x17, 0x28bc08d4a0c0600f
li x18, 0xc3e653c532d8e172
li x19, 0x84320422a24809a7
li x20, 0x4c51d481607b7476
li x8, 0x38717100b9581a78
fmv.d.x f13, x8
li x8, 0x2c53236e49175f12
fmv.d.x f14, x8
li x8, 0xf3a8a67cd6e4309
fmv.d.x f15, x8
li x8, 0x3e1f72a14902f20c
fmv.d.x f16, x8
li x8, 0x2969606102c3d212
fmv.d.x f17, x8
li x8, 0x91aa897c6df6d64a
fmv.d.x f18, x8
li x8, 0x6869937dab1d1299
fmv.d.x f19, x8
li x8, 0x9172ff72bd1ca898
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6230eb176bc95613
sd x10, 0(x9)
li x10, 0x6b42882034b2f8a1
sd x10, 8(x9)
li x10, 0xaa5157de5d8459c8
sd x10, 16(x9)
li x10, 0xbe2dab2f991d5814
sd x10, 24(x9)
li x10, 0x2fef386a6251f57c
sd x10, 32(x9)
li x10, 0x61ecd3edd7495f7c
sd x10, 40(x9)
li x10, 0x3a8566ff1ec1ec87
sd x10, 48(x9)
li x10, 0xc76364cc8d76f285
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f16, f19, rmm
csrrs x15, fflags, x0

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
