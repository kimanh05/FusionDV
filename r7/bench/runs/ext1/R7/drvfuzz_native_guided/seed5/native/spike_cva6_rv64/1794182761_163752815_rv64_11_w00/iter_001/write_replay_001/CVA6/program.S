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
li x13, 0x1ec007bd67101bb9
li x14, 0x295fce866ca0dd4a
li x15, 0x53d332d3f9cbd9a7
li x16, 0x6ff24eb880d44c9f
li x17, 0x1598d6fb7d086019
li x18, 0xc5ee1981bf389663
li x19, 0x46dd73cf5f29e9dc
li x20, 0x884b9a9ca0a37e70
li x8, 0x2d18b18703278d06
fmv.d.x f13, x8
li x8, 0xf020e508c4aae29d
fmv.d.x f14, x8
li x8, 0xb0b93034f326dadb
fmv.d.x f15, x8
li x8, 0x23b9eee71729fb20
fmv.d.x f16, x8
li x8, 0xe158c02559632753
fmv.d.x f17, x8
li x8, 0x5d6c77f94b112bc5
fmv.d.x f18, x8
li x8, 0xac89dca02da5b5f8
fmv.d.x f19, x8
li x8, 0x8761521bdee08f8a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd46f3c975c590bdf
sd x10, 0(x9)
li x10, 0xfd39cdb0a980643b
sd x10, 8(x9)
li x10, 0x5964c4402138d487
sd x10, 16(x9)
li x10, 0x2e880333e74d4f03
sd x10, 24(x9)
li x10, 0x502ef28d888e97d3
sd x10, 32(x9)
li x10, 0xf9777c55f6e46d33
sd x10, 40(x9)
li x10, 0xd7aab056520cb84c
sd x10, 48(x9)
li x10, 0x2af53546708c73ff
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x2a
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff4df7a225
fmv.d.x f14, x8
li x8, 0xffffffff4f79cbda
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x3ff0000000000000
fmv.d.x f17, x8
li x8, 0xffffffff00000001
fmv.d.x f18, x8
li x8, 0xffffffff6930a74e
fmv.d.x f19, x8
li x8, 0xffffffff4f79cbda
fmv.d.x f20, x8
li x8, 0x4df7a225
li x9, 0x8fffffb8
li x10, 0x8fffffc7
li x11, 0x8fffffde
li x12, 0x0
li x13, 0x11
li x14, 0xffffffff80000000
li x15, 0x8000000000000011
li x16, 0xaaaaaaaaaaaaaaaa
li x17, 0xffffffff80000000
li x18, 0x8000000000000000
li x19, 0xffffffff80000011
li x20, 0x7fffffffc000
fdiv.s f15, f19, f14, rdn # Post data-sensitive cleanup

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
