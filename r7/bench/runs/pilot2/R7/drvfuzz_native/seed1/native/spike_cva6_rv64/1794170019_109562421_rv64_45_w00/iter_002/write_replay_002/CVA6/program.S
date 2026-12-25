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
li x13, 0x12aa0151ad54c3ec
li x14, 0x22a69d7e52c084b2
li x15, 0xf9270d803e3ce047
li x16, 0xccf70c99216271c4
li x17, 0x24758ba91733d706
li x18, 0x8f8639e02d69eace
li x19, 0xb463b012c0964200
li x20, 0x8e5d28f0ee8ce14f
li x8, 0x7784cfdd8492953
fmv.d.x f13, x8
li x8, 0x8cb4c07dce1e88b6
fmv.d.x f14, x8
li x8, 0x835e76b7482e9a62
fmv.d.x f15, x8
li x8, 0x8ee0b1174ac7c208
fmv.d.x f16, x8
li x8, 0xddc54f8ea12017b5
fmv.d.x f17, x8
li x8, 0x9f36164cbd9174f3
fmv.d.x f18, x8
li x8, 0x350093d1ddb22057
fmv.d.x f19, x8
li x8, 0x2ee82b1929f5ee9b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd9be9d8a5004fe95
sd x10, 0(x9)
li x10, 0x1a0a6ddcbe950eb2
sd x10, 8(x9)
li x10, 0xcf6e93ee6e1ea4a
sd x10, 16(x9)
li x10, 0x73f0b2f668c0d45
sd x10, 24(x9)
li x10, 0x65f543cd7ee0c77e
sd x10, 32(x9)
li x10, 0x251fc1e661462171
sd x10, 40(x9)
li x10, 0xfb8b8740e54ff75a
sd x10, 48(x9)
li x10, 0x2e76ab11f16785ad
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x2e
sb x9, 0(x8)
li x8, 0xffffffff7f800001
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff00000000
fmv.d.x f15, x8
li x8, 0xffffffff80000000
fmv.d.x f16, x8
li x8, 0xffffffff00000001
fmv.d.x f17, x8
li x8, 0xffffffff41a80000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffa9
li x10, 0x0
li x11, 0x8fffffba
li x12, 0x8fffffbb
li x13, 0x0
li x14, 0xaaaaaaaaaaaaaaaa
li x15, 0x15
li x16, 0x15
li x17, 0x0
li x18, 0x15
li x19, 0x15
li x20, 0x15
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup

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
