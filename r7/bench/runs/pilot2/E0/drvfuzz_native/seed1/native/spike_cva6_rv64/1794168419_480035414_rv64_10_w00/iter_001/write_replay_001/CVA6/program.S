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
li x13, 0x28a9243571831fc8
li x14, 0xbb0b669d03acebb1
li x15, 0xefed960c8e625601
li x16, 0xc66033c344811e8d
li x17, 0xbe0077176abcb520
li x18, 0x419aa948b110d248
li x19, 0xcc1ca2697869eff5
li x20, 0x920fb1bb2f90b892
li x8, 0x8bd03a857a68ffbe
fmv.d.x f13, x8
li x8, 0x9997211303fdb6a4
fmv.d.x f14, x8
li x8, 0xa15cb964089c15b3
fmv.d.x f15, x8
li x8, 0x200cd75f44a17ffe
fmv.d.x f16, x8
li x8, 0x94b5dd5227c2305a
fmv.d.x f17, x8
li x8, 0x9d09f16db8d3d81d
fmv.d.x f18, x8
li x8, 0x94fb6aa2989a0789
fmv.d.x f19, x8
li x8, 0x1b800e66059e85b3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xda24be0af7ec219a
sd x10, 0(x9)
li x10, 0xb13148c9eedc9f45
sd x10, 8(x9)
li x10, 0x2ccc5d78e37a5cf4
sd x10, 16(x9)
li x10, 0x4c90354e50aa0c24
sd x10, 24(x9)
li x10, 0x1b92514da81b9220
sd x10, 32(x9)
li x10, 0xe594891fca3c3c54
sd x10, 40(x9)
li x10, 0x14c57ac32b513233
sd x10, 48(x9)
li x10, 0x30900fe6b5cbe587
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8bd03a857a68ffbe
fmv.d.x f13, x8
li x8, 0x9997211303fdb6a4
fmv.d.x f14, x8
li x8, 0x1d09f16db8d3d81d
fmv.d.x f15, x8
li x8, 0x200cd75f44a17ffe
fmv.d.x f16, x8
li x8, 0x94b5dd5227c2305a
fmv.d.x f17, x8
li x8, 0x9d09f16db8d3d81d
fmv.d.x f18, x8
li x8, 0x94fb6aa2989a0789
fmv.d.x f19, x8
li x8, 0x1b800e66059e85b3
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x8fffffd1
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0xb
li x15, 0xefed960c8e625601
li x16, 0xc66033c344811e8d
li x17, 0xbe0077176abcb520
li x18, 0x0
li x19, 0xcc1ca2697869eff5
li x20, 0x0
fdiv.s f17, f14, f13, dyn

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
