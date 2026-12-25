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
li x13, 0xc1050c70662553bc
li x14, 0x51ee7723125808a5
li x15, 0xd40ff2b0721b3a02
li x16, 0x7516a9fbae24d286
li x17, 0x3724ada79ae2fd4a
li x18, 0x7d229a24c6cf6ef7
li x19, 0xab4f94e57e3dc54a
li x20, 0x8d55fb596499b15b
li x8, 0x57babc60949e587c
fmv.d.x f13, x8
li x8, 0xa91665b08b7bd2a6
fmv.d.x f14, x8
li x8, 0x680912c3446bb7c9
fmv.d.x f15, x8
li x8, 0x649bf4b791af40d3
fmv.d.x f16, x8
li x8, 0x1ded58344c377402
fmv.d.x f17, x8
li x8, 0x40def9f0e930cf3d
fmv.d.x f18, x8
li x8, 0x4fe7e3b323344380
fmv.d.x f19, x8
li x8, 0x42491fee97d747f0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8bcf4004cea3f212
sd x10, 0(x9)
li x10, 0x61b8a79b01b29e18
sd x10, 8(x9)
li x10, 0x5a848e218bf9ab5e
sd x10, 16(x9)
li x10, 0x5ca11fafe59c5c0
sd x10, 24(x9)
li x10, 0x1e3f8bac8de9f67e
sd x10, 32(x9)
li x10, 0x5b7e0c086b2cb85e
sd x10, 40(x9)
li x10, 0x32d808ba8eb01ffd
sd x10, 48(x9)
li x10, 0x2940dc1daa4872e5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x29
sb x9, 0(x8)
li x8, 0x793b375858db5c5f
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x81fdcdf3671f18c4
fmv.d.x f15, x8
li x8, 0x4030000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7f800001
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x4fe7e3b323344380
fmv.d.x f19, x8
li x8, 0xffffffff41900000
fmv.d.x f20, x8
li x8, 0x793b375858db5c5f
li x9, 0x8fffffae
li x10, 0x8fffffdd
li x11, 0x8fffffab
li x12, 0x0
li x13, 0x8000000000000000
li x14, 0x662553bc
li x15, 0x0
li x16, 0xffffffffffffffff
li x17, 0x10
li x18, 0x200
li x19, 0x10
li x20, 0x0
fdiv.d f13, f15, f13, rdn # Post data-sensitive cleanup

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
