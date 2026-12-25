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
li x13, 0xd79d08faf5a02647
li x14, 0xd7c30cd012d9748c
li x15, 0xee7d80b7912e2bff
li x16, 0xe2b6ee0619cd26ce
li x17, 0xc2ba69042c2d1537
li x18, 0x6dff79312f94b21a
li x19, 0x6733587dc2018b87
li x20, 0x239ffc882aec5c0c
li x8, 0xf915160a44b9da50
fmv.d.x f13, x8
li x8, 0x971f1b9bd1571a5d
fmv.d.x f14, x8
li x8, 0x2eb6116ab0a7cf47
fmv.d.x f15, x8
li x8, 0xca62f3a315bbe00f
fmv.d.x f16, x8
li x8, 0x9c114c823da7bebc
fmv.d.x f17, x8
li x8, 0x1f15d6bc4769bd81
fmv.d.x f18, x8
li x8, 0x58c0ccb8cd3e535
fmv.d.x f19, x8
li x8, 0xaef30d57473d1d5d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x55868dcd41c1c962
sd x10, 0(x9)
li x10, 0xdd3b2b2b38e145b2
sd x10, 8(x9)
li x10, 0xcde07fb184ce2b2f
sd x10, 16(x9)
li x10, 0x6b478534e39359eb
sd x10, 24(x9)
li x10, 0x9ed41358fabac95e
sd x10, 32(x9)
li x10, 0xbe14ca6d38c4410d
sd x10, 40(x9)
li x10, 0x684dd9639dc7d0bb
sd x10, 48(x9)
li x10, 0xab92f06a36db8902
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
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0xffffffff80000000
fmv.d.x f13, x8
li x8, 0xffffffff4ab6741c
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffffacdfb07f
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0xffffffff331238b7
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffffb47b6a74
fmv.d.x f20, x8
li x8, 0x4ab6741c
li x9, 0x8fffffd4
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffb4
li x13, 0x0
li x14, 0x0
li x15, 0x0
li x16, 0x5555555555555555
li x17, 0x7fffffffffffffff
li x18, 0x15
li x19, 0x0
li x20, 0x0
fdiv.s f16, f16, f14, rmm # Post data-sensitive cleanup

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
