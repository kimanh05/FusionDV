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
li x13, 0x30a34ab33c99dca7
li x14, 0xb77cbb168786361f
li x15, 0xdca517e56b0e3e00
li x16, 0x914f8e43763cecae
li x17, 0x893698654e762fdc
li x18, 0x4dd1c1fbdd85f2e0
li x19, 0xaa898dad003299a6
li x20, 0xda7e1539609ec0e2
li x8, 0xb949fe0a209e1499
fmv.d.x f13, x8
li x8, 0xf30fd35f8430a2cd
fmv.d.x f14, x8
li x8, 0xaeab58b6c4d787e2
fmv.d.x f15, x8
li x8, 0x99b3a956afd6a7ff
fmv.d.x f16, x8
li x8, 0x609da04b30e918bb
fmv.d.x f17, x8
li x8, 0xa0da21fb363b8f2c
fmv.d.x f18, x8
li x8, 0x5a9474e95d3dd152
fmv.d.x f19, x8
li x8, 0x9d5bfe4afaf3b93d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3e1cfbeaba91b698
sd x10, 0(x9)
li x10, 0x8afc0c908068403a
sd x10, 8(x9)
li x10, 0x8b230e1f25d51d41
sd x10, 16(x9)
li x10, 0x78f85d7bf3e16ccf
sd x10, 24(x9)
li x10, 0xa226105a694af6f6
sd x10, 32(x9)
li x10, 0x33a056d2b6afd1d1
sd x10, 40(x9)
li x10, 0x712cc470f525a70f
sd x10, 48(x9)
li x10, 0x3c4d6aceef4579ea
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, dyn # Post data-sensitive cleanup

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
