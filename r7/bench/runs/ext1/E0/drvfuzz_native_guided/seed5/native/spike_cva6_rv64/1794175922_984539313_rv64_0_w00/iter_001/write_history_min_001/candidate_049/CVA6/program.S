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
li x13, 0xe7a90ff5aa3b375b
li x14, 0x7f0d3c82fc8b6ed5
li x15, 0x7dd3c57c252a2ff1
li x16, 0x7250bb67821b8202
li x17, 0xc22e01d4b249dc6e
li x18, 0x39bbf8928e7cdabe
li x19, 0xe704067ef6fa5cd0
li x20, 0x96ed779daec513d6
li x8, 0x8a34d8d96ceb4844
fmv.d.x f13, x8
li x8, 0xbfdcf69a0101407c
fmv.d.x f14, x8
li x8, 0x7412fc1f1366c947
fmv.d.x f15, x8
li x8, 0xbd27792317892e56
fmv.d.x f16, x8
li x8, 0xef341382720c92bd
fmv.d.x f17, x8
li x8, 0x46e85348bc0992bb
fmv.d.x f18, x8
li x8, 0x32e46e7573bb7d21
fmv.d.x f19, x8
li x8, 0x115eadd8a62129f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4c8519cb72299d4
sd x10, 0(x9)
li x10, 0x607b0af38ffe0a23
sd x10, 8(x9)
li x10, 0xb9e590caa11e06fd
sd x10, 16(x9)
li x10, 0xa997b6660e72855e
sd x10, 24(x9)
li x10, 0xddd76a8ba73d9aef
sd x10, 32(x9)
li x10, 0x19ba4647d92143f8
sd x10, 40(x9)
li x10, 0xb74c154ddbd95795
sd x10, 48(x9)
li x10, 0xa9fc2d12abe836c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f13, f20, dyn # Post data-sensitive cleanup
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
