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
li x13, 0xbf46c98208ceb2b7
li x14, 0xf61957ae0c1c4b38
li x15, 0xc485fcdf2c04e690
li x16, 0x5116018da93254a6
li x17, 0xe44ad7bc8813ffd9
li x18, 0x4a733777df57168c
li x19, 0xde7cb3dcf108b5e6
li x20, 0xdbcb6b785610cc5b
li x8, 0xd4567d72186e4712
fmv.d.x f13, x8
li x8, 0x161e49b0702f5126
fmv.d.x f14, x8
li x8, 0xee6759a48829d7f4
fmv.d.x f15, x8
li x8, 0x41fe6f7cb378db98
fmv.d.x f16, x8
li x8, 0xeb7c244b35704c59
fmv.d.x f17, x8
li x8, 0x2e9360b4e4b255e0
fmv.d.x f18, x8
li x8, 0x6285f20a25448534
fmv.d.x f19, x8
li x8, 0xe3e9b0ebbe997d49
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x677a1023fe7749d6
sd x10, 0(x9)
li x10, 0xfe12d5d68e4faae0
sd x10, 8(x9)
li x10, 0x8b026fcf47c9c1c5
sd x10, 16(x9)
li x10, 0x212747a91d7b8e72
sd x10, 24(x9)
li x10, 0x3c0807f6b5c4d019
sd x10, 32(x9)
li x10, 0x6c16686137cfd96
sd x10, 40(x9)
li x10, 0x63cf98612939efee
sd x10, 48(x9)
li x10, 0xa03921b940ce637a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0xd4567d72186e4712
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xee6759a48829d7f4
fmv.d.x f15, x8
li x8, 0x41fe6f7cb378db98
fmv.d.x f16, x8
li x8, 0xeb7c244b35704c59
fmv.d.x f17, x8
li x8, 0x2e9360b4e4b255e0
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff00000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x8fffffa8
li x11, 0x0
li x12, 0x0
li x13, 0x83ccc66134d39947
li x14, 0xaaaaaaaaaaaaaaaa
li x15, 0x0
li x16, 0x5116018da93254a6
li x17, 0xffffffffffffffff
li x18, 0x0
li x19, 0x0
li x20, 0x1
fsqrt.d f16, f16, dyn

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
