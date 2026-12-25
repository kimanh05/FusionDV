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
li x13, 0x531c2bf7087ff520
li x14, 0x1421144a473ee94d
li x15, 0x1a2ed37468a2beff
li x16, 0x73268ee8d086d5a5
li x17, 0xb533df547b174382
li x18, 0x43300190268b517b
li x19, 0x6044495f5bf95451
li x20, 0xa890382b676bcd6b
li x8, 0x76faf43aa804b5bc
fmv.d.x f13, x8
li x8, 0x3e7856cc4ac95b45
fmv.d.x f14, x8
li x8, 0xddb36a42889d39cc
fmv.d.x f15, x8
li x8, 0x31371f8d256a2480
fmv.d.x f16, x8
li x8, 0x7d4d07bf4ccb18f7
fmv.d.x f17, x8
li x8, 0x5038d226c9b91350
fmv.d.x f18, x8
li x8, 0xbc6d50324c0474a4
fmv.d.x f19, x8
li x8, 0x21879de6b689a7bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4137f3f4bd2e4732
sd x10, 0(x9)
li x10, 0xae4d4b015d0aaf6f
sd x10, 8(x9)
li x10, 0xb07416e698e8c7fa
sd x10, 16(x9)
li x10, 0x1c70eaa5bc31ea77
sd x10, 24(x9)
li x10, 0x8980275dafbc497b
sd x10, 32(x9)
li x10, 0xfedeca9e12f64930
sd x10, 40(x9)
li x10, 0x73b33cb018b0458b
sd x10, 48(x9)
li x10, 0xf91a05094be5f934
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0xffffffff00000000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x31371f8d256a2480
fmv.d.x f16, x8
li x8, 0xffffffff05332e8e
fmv.d.x f17, x8
li x8, 0xffffffffb746d49d
fmv.d.x f18, x8
li x8, 0xbc6d50324c0474a4
fmv.d.x f19, x8
li x8, 0xffffffff5e866003
fmv.d.x f20, x8
li x8, 0x5332e8e
li x9, 0x8fffffd3
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x60000000000000
li x14, 0x1421144a473ee94d
li x15, 0xffffffffffffffff
li x16, 0x3
li x17, 0x8000000000000000
li x18, 0x3
li x19, 0x8000000000000000
li x20, 0xa890382b676bcd6b
fdiv.s f20, f18, f17, dyn # Post data-sensitive cleanup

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
