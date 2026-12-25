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
li x13, 0xc8a5c265b0b71be8
li x14, 0x40b0d9666e6ee5bf
li x15, 0x1542dc8a2640f014
li x16, 0xe69dec464c1e3682
li x17, 0x3a3dc92282e5953
li x18, 0x7b580b02e4e4feb5
li x19, 0xb4bbb5bd10e3bffc
li x20, 0x4f8ad2223cb269e6
li x8, 0x5ec488767633b1b3
fmv.d.x f13, x8
li x8, 0xe569fcf13a4f7af
fmv.d.x f14, x8
li x8, 0xe66baf796961297c
fmv.d.x f15, x8
li x8, 0x4c6573f106371d7d
fmv.d.x f16, x8
li x8, 0xfa747691e521c2ca
fmv.d.x f17, x8
li x8, 0x1b355e3773e022a8
fmv.d.x f18, x8
li x8, 0xc4f23ebc5afad3d6
fmv.d.x f19, x8
li x8, 0xada77fb5067c182c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x69938a27e2cf5511
sd x10, 0(x9)
li x10, 0x75c90bb8b2b4b6df
sd x10, 8(x9)
li x10, 0x2b5002c220d0fc8
sd x10, 16(x9)
li x10, 0xa094f6f80d2dbf73
sd x10, 24(x9)
li x10, 0x5706875da1fb6ce
sd x10, 32(x9)
li x10, 0xf749b895107d43e9
sd x10, 40(x9)
li x10, 0x669b0de902078a34
sd x10, 48(x9)
li x10, 0x679b052ec151bbab
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff80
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
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x67
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x10000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x1
fmv.d.x f17, x8
li x8, 0xfffffffffffff
fmv.d.x f18, x8
li x8, 0xffffffffffffffff
fmv.d.x f19, x8
li x8, 0x10000000000001
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x8fffffb9
li x11, 0x8fffffac
li x12, 0x8fffffc0
li x13, 0x10
li x14, 0xffffffffffffffe1
li x15, 0xffffffffffffffaa
li x16, 0x10
li x17, 0x1
li x18, 0x10
li x19, 0x11
li x20, 0x0
fdiv.s f15, f17, f17, dyn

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
