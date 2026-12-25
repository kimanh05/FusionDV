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
li x13, 0x872b0a6cc3e0d878
li x14, 0x56a987828170b334
li x15, 0xb68a093cc5f347f4
li x16, 0x900e98193fd49202
li x17, 0xfffc1400cb6b78ed
li x18, 0xfef2f838c9c27570
li x19, 0x8eaf33f3333b3644
li x20, 0x940eb0ae3d0c9dd3
li x8, 0xf9deb5d99fcf6721
fmv.d.x f13, x8
li x8, 0x1ca2f7997141cc2e
fmv.d.x f14, x8
li x8, 0x9eb896935c1c623
fmv.d.x f15, x8
li x8, 0x1e46068ec32311d4
fmv.d.x f16, x8
li x8, 0xa14935b20ad0eaca
fmv.d.x f17, x8
li x8, 0x91c872f22441fbad
fmv.d.x f18, x8
li x8, 0x461a1872ad0c41ea
fmv.d.x f19, x8
li x8, 0xc81134e8104d3401
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd4ecb2701fa200cf
sd x10, 0(x9)
li x10, 0xfd518003a5a00569
sd x10, 8(x9)
li x10, 0x7f0f768996c626fe
sd x10, 16(x9)
li x10, 0xcc43fc2ee69d5e95
sd x10, 24(x9)
li x10, 0x5a6a915f870c8070
sd x10, 32(x9)
li x10, 0x90a0f902c55f505a
sd x10, 40(x9)
li x10, 0x100be30ef74a93bf
sd x10, 48(x9)
li x10, 0xa292794939d134bd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x53e17dfcbaecbeaf
fmv.d.x f13, x8
li x8, 0xfff0000000000000
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x7ff0000000000000
fmv.d.x f16, x8
li x8, 0x39d797f585fad32a
fmv.d.x f17, x8
li x8, 0xc81134e8104d3401
fmv.d.x f18, x8
li x8, 0xfffffffffffff
fmv.d.x f19, x8
li x8, 0xc81134e8104d3401
fmv.d.x f20, x8
li x8, 0x39d797f585fad32a
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffb3
li x12, 0x8fffffdc
li x13, 0xffffffff80000000
li x14, 0x55555555d5555555
li x15, 0xffffffffffffffff
li x16, 0x1
li x17, 0x0
li x18, 0x7fffffff
li x19, 0x0
li x20, 0x0
fdiv.d f20, f13, f17, dyn # Post data-sensitive cleanup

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
