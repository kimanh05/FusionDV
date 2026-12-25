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
li x13, 0x2b493d0c09cece1b
li x14, 0x6e81a0aabce0ff76
li x15, 0x939134f94bd8235
li x16, 0x34dcadef5506a707
li x17, 0xee866c43da3af
li x18, 0xc30c631685f69a04
li x19, 0x7bc993a79352eca3
li x20, 0xfa884f5c5566f25b
li x8, 0x6a44b0539eb9e6bb
fmv.d.x f13, x8
li x8, 0x6836984a8c21793c
fmv.d.x f14, x8
li x8, 0xa33868b35ccbeb22
fmv.d.x f15, x8
li x8, 0x96ec348e8b5b8478
fmv.d.x f16, x8
li x8, 0xe73f41900921c1d
fmv.d.x f17, x8
li x8, 0xba435ebea026bd26
fmv.d.x f18, x8
li x8, 0x15c1e0215d1b7b96
fmv.d.x f19, x8
li x8, 0x5bf3661fdecb3beb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2a70b8bed27ca324
sd x10, 0(x9)
li x10, 0x773717258d5a8f01
sd x10, 8(x9)
li x10, 0xbe7532d89c11e145
sd x10, 16(x9)
li x10, 0xb927863a7ce4992f
sd x10, 24(x9)
li x10, 0x55189bcd7d4866c7
sd x10, 32(x9)
li x10, 0x851a385db98050bd
sd x10, 40(x9)
li x10, 0x603964f4a36b7ce8
sd x10, 48(x9)
li x10, 0x22474fcff5b111fe
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.d f16, f17, f13, rtz
csrrs x17, fflags, x0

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
