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
li x13, 0xe3ac5a94ff8081d
li x14, 0xb371f65bb678e0a6
li x15, 0xb6bc5c44c1e3f16
li x16, 0xfba30e18590061a3
li x17, 0x25c2cb554daa4ba2
li x18, 0x46b8f9593ac165ba
li x19, 0x3a6a61f3f7545c8f
li x20, 0x4bc9a8bff7079272
li x8, 0xdc9a19b6393a934f
fmv.d.x f13, x8
li x8, 0x4e1b59ec6f79b611
fmv.d.x f14, x8
li x8, 0xb11d0656288c18ca
fmv.d.x f15, x8
li x8, 0x5cf15ea956113664
fmv.d.x f16, x8
li x8, 0xcc47d99c64e255e7
fmv.d.x f17, x8
li x8, 0x3912dd6e6c8733a0
fmv.d.x f18, x8
li x8, 0x5815d5c0bb875778
fmv.d.x f19, x8
li x8, 0x406d5e36c04dc539
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3ddb324898749cc4
sd x10, 0(x9)
li x10, 0x8875ce5e74c2b7e5
sd x10, 8(x9)
li x10, 0x595635b7fda61ad3
sd x10, 16(x9)
li x10, 0xdd2f715a63c7a044
sd x10, 24(x9)
li x10, 0x4088315677747e97
sd x10, 32(x9)
li x10, 0xf916a48adbbe2a2e
sd x10, 40(x9)
li x10, 0x7af3ee1369e5032c
sd x10, 48(x9)
li x10, 0x56624e278f0d6483
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x56
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7ff0000000000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x7ff0000000000000
fmv.d.x f16, x8
li x8, 0xfff0000000000000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0xfff0000000000000
li x9, 0x8fffffc4
li x10, 0x8fffffb8
li x11, 0x0
li x12, 0x8fffffd5
li x13, 0xaaa
li x14, 0xffffffff80000000
li x15, 0x0
li x16, 0x0
li x17, 0xffffffffffffffff
li x18, 0x12
li x19, 0x12
li x20, 0x12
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
