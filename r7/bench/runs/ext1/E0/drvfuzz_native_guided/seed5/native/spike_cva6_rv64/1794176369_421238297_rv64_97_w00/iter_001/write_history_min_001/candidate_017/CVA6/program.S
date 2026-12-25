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
li x13, 0x177bf1dcf0f4e575
li x14, 0xdc1f3e7e72a196b0
li x15, 0x6ef51626130a6611
li x16, 0x5fe24df090c7b625
li x17, 0x7dbf5456c605dacd
li x18, 0xf16f8898863a8130
li x19, 0x1355884db1966468
li x20, 0x73b955e1887ae5af
li x8, 0x84c5fa173aa92dab
fmv.d.x f13, x8
li x8, 0xc1e79f7db671f903
fmv.d.x f14, x8
li x8, 0xfc95503f65985fd9
fmv.d.x f15, x8
li x8, 0x1362170b25443cd3
fmv.d.x f16, x8
li x8, 0xa905a3a9e4cb9dca
fmv.d.x f17, x8
li x8, 0x1f4e970d7d3286f0
fmv.d.x f18, x8
li x8, 0x18b322fcbcff89b3
fmv.d.x f19, x8
li x8, 0x4c4ceed64161ce7e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb3c0ceac06e95698
sd x10, 0(x9)
li x10, 0xc62bd86bfda5683d
sd x10, 8(x9)
li x10, 0xdc718202aa9f6383
sd x10, 16(x9)
li x10, 0x47e14b8c1b1eba0f
sd x10, 24(x9)
li x10, 0x2bb659d2599d32aa
sd x10, 32(x9)
li x10, 0x2c1565d420cfc526
sd x10, 40(x9)
li x10, 0x802d42969522cd23
sd x10, 48(x9)
li x10, 0xc934748d65db96de
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f18, f19, dyn
csrrs x20, fflags, x0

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
