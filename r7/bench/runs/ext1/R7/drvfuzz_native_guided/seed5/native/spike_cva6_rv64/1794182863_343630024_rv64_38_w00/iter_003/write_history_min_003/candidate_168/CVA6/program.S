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
li x13, 0x84537b1188a8e183
li x14, 0x228cf451aa34252
li x15, 0xa21bc54a51c79
li x16, 0xb2858796df7989fa
li x17, 0x5d2b160ccd946326
li x18, 0x7a5cda700de5eafa
li x19, 0xa3a76a3735a11a5e
li x20, 0xbb76bc7191037490
li x8, 0x114b6cba807d1f9c
fmv.d.x f13, x8
li x8, 0x60a6f013287f119
fmv.d.x f14, x8
li x8, 0x516c41c317d42f7d
fmv.d.x f15, x8
li x8, 0xf6f504d2056380a1
fmv.d.x f16, x8
li x8, 0xfadd5d993974cdab
fmv.d.x f17, x8
li x8, 0xd8c69e2592bb2cfe
fmv.d.x f18, x8
li x8, 0xee7abb045b9c692c
fmv.d.x f19, x8
li x8, 0x6af3ebfe399f2e07
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15bd06a8c53183c5
sd x10, 0(x9)
li x10, 0xf06a5143974e78a0
sd x10, 8(x9)
li x10, 0x2fb8cc05979b238b
sd x10, 16(x9)
li x10, 0x2b9d0db7490e2e5a
sd x10, 24(x9)
li x10, 0x1f548b9d3087fe91
sd x10, 32(x9)
li x10, 0xfc7cc46837156534
sd x10, 40(x9)
li x10, 0x1dddc1a3a32afe06
sd x10, 48(x9)
li x10, 0x984fd5ce778c3a5f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.s f19, f13, f14, dyn # Post data-sensitive cleanup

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
