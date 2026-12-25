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
li x13, 0x4a53e0aa2e99bf59
li x14, 0x441441125cd3bb41
li x15, 0xbc7905f7f5366995
li x16, 0x69fafeef270b6844
li x17, 0x270bd7d545c7caa8
li x18, 0x604b00b278bbf767
li x19, 0x6f64fdfc0da53a45
li x20, 0x40b3235f7c8ff771
li x8, 0x60e638387da25107
fmv.d.x f13, x8
li x8, 0xa44d5c1e8221ddcf
fmv.d.x f14, x8
li x8, 0xa8c5dde5a35e5c6a
fmv.d.x f15, x8
li x8, 0x32117f334dbd8261
fmv.d.x f16, x8
li x8, 0x8d6a4c8f3ecff39f
fmv.d.x f17, x8
li x8, 0xe5bd03cfca9037ba
fmv.d.x f18, x8
li x8, 0x45cde0ad3ffa3694
fmv.d.x f19, x8
li x8, 0xcfae3546b0873823
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x52cfddc25567b677
sd x10, 0(x9)
li x10, 0xa5d6a31d19dd24f6
sd x10, 8(x9)
li x10, 0xc7ea1c1879da6d01
sd x10, 16(x9)
li x10, 0xfa8247d66ad56508
sd x10, 24(x9)
li x10, 0xda980f20c1e94a2b
sd x10, 32(x9)
li x10, 0xe706a19d40f94179
sd x10, 40(x9)
li x10, 0x838a309863d48bbb
sd x10, 48(x9)
li x10, 0xf23b5cb19596c767
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0xffffffff00000001
fmv.d.x f13, x8
li x8, 0x15
fmv.d.x f14, x8
li x8, 0xffffffff7f800000
fmv.d.x f15, x8
li x8, 0xffffffff00000000
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0x0
fmv.d.x f18, x8
li x8, 0x8000000000000000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x8fffffc1
li x10, 0x8fffffac
li x11, 0x0
li x12, 0x8fffffb0
li x13, 0x0
li x14, 0x5555555555555555
li x15, 0xffffffffffffffff
li x16, 0x15
li x17, 0xffffffffffffffff
li x18, 0x15
li x19, 0x15
li x20, 0x15
fsqrt.s f19, f18, rdn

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
