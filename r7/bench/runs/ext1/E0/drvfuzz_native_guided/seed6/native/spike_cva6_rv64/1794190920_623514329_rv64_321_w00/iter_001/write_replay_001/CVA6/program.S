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
li x13, 0xf5157634f3799b76
li x14, 0xb7b4fe748b039f0b
li x15, 0x7625f8a5ff6d3ddd
li x16, 0xd44205e98460ae1c
li x17, 0x4b60db09fe2c3046
li x18, 0xda4e603c00d4b81b
li x19, 0xd85982f774b78f64
li x20, 0x12c8cf4035ee050
li x8, 0x5827c979d1115cfa
fmv.d.x f13, x8
li x8, 0x678c3e4146c69a33
fmv.d.x f14, x8
li x8, 0x32f4da997810f271
fmv.d.x f15, x8
li x8, 0x42cd1a942957621c
fmv.d.x f16, x8
li x8, 0xf0b4a9877d82ade0
fmv.d.x f17, x8
li x8, 0xf6de40caed7cbaa6
fmv.d.x f18, x8
li x8, 0xb42e1245b144d00
fmv.d.x f19, x8
li x8, 0x8e214d434ce605d2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb226c516ad887fa
sd x10, 0(x9)
li x10, 0xdaf690e442665d6e
sd x10, 8(x9)
li x10, 0x24afdb741efcd8c9
sd x10, 16(x9)
li x10, 0x83c920ad925feab9
sd x10, 24(x9)
li x10, 0xc9ce9b42665fd6ee
sd x10, 32(x9)
li x10, 0x3b864d44a9869ff4
sd x10, 40(x9)
li x10, 0xe89e518ea5858b87
sd x10, 48(x9)
li x10, 0x1e8a9624926e7041
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x1e
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x54188937c81992bb
fmv.d.x f15, x8
li x8, 0x42cd1a942957621c
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xb42e1245b144d00
fmv.d.x f19, x8
li x8, 0x64d2b04e7b5f444
fmv.d.x f20, x8
li x8, 0x54188937c81992bb
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x8000000000000000
li x14, 0x0
li x15, 0x0
li x16, 0x0
li x17, 0x8000000000000000
li x18, 0x0
li x19, 0x1
li x20, 0x12c8cf4035ee050
fdiv.d f16, f20, f15, dyn # Post data-sensitive cleanup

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
