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
li x13, 0x57c3350a28e3888b
li x14, 0xb58adee36e5f0985
li x15, 0x294e14be58ab5b84
li x16, 0xbb82ed4871f2036a
li x17, 0xdacf5ca9eee68ba0
li x18, 0xa4c8366b5a1dd3de
li x19, 0xb67229f55c26252c
li x20, 0xf7d5a781e66b5f36
li x8, 0xfbdb7c0fc79ee5cb
fmv.d.x f13, x8
li x8, 0x5598da87491b45ee
fmv.d.x f14, x8
li x8, 0x2695e555947cf636
fmv.d.x f15, x8
li x8, 0x87b2c3b3258e17b4
fmv.d.x f16, x8
li x8, 0xabe6091fb05c9058
fmv.d.x f17, x8
li x8, 0x1fd846e350145a3e
fmv.d.x f18, x8
li x8, 0xee07adca5656db26
fmv.d.x f19, x8
li x8, 0x8da1d661e58b4c9b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3addd3ea1e7fbabb
sd x10, 0(x9)
li x10, 0x55ee37e55e3bda6c
sd x10, 8(x9)
li x10, 0x5c1b74437a19b98f
sd x10, 16(x9)
li x10, 0xad9b12f5729678c4
sd x10, 24(x9)
li x10, 0xa719699b75eb8623
sd x10, 32(x9)
li x10, 0x4b63015f9ff00074
sd x10, 40(x9)
li x10, 0xd5577e3207e880b2
sd x10, 48(x9)
li x10, 0xedf899dc2593dde6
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
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0xffffffff431b8f2f
fmv.d.x f13, x8
li x8, 0xaa61e7360d995315
fmv.d.x f14, x8
li x8, 0x0
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x1210efceb6995491
fmv.d.x f18, x8
li x8, 0x8000000000000000
fmv.d.x f19, x8
li x8, 0xffffffff6b3471fa
fmv.d.x f20, x8
li x8, 0xaa61e7360d995315
li x9, 0x8fffffce
li x10, 0x8fffffca
li x11, 0x8fffffb7
li x12, 0x0
li x13, 0x17
li x14, 0x17
li x15, 0x0
li x16, 0x17
li x17, 0x63f
li x18, 0x1
li x19, 0x17
li x20, 0x17
fdiv.d f13, f18, f14, rmm # Post data-sensitive cleanup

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
