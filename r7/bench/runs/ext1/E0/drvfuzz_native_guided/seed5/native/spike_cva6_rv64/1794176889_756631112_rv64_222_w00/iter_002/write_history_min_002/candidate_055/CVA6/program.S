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
li x13, 0xddd66de523012bb4
li x14, 0x7af570dd0238ae4a
li x15, 0x7460991478ab5156
li x16, 0x3fbc098d0bacd568
li x17, 0xeeae74a8281fcb34
li x18, 0xa81a573333c2b266
li x19, 0xb942e5330f2ad716
li x20, 0xaaab4b065ce05acc
li x8, 0xa2fba920082e9b6
fmv.d.x f13, x8
li x8, 0xa0800397d9fe7197
fmv.d.x f14, x8
li x8, 0x8c62bb7d974075c6
fmv.d.x f15, x8
li x8, 0xf0c0cffd24af60e
fmv.d.x f16, x8
li x8, 0xb0c7ddbb62edf5cf
fmv.d.x f17, x8
li x8, 0x691cc50a3f2f4db1
fmv.d.x f18, x8
li x8, 0x7821653f754cdb56
fmv.d.x f19, x8
li x8, 0xe7d29734f0df2abc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8d585102f17d710b
sd x10, 0(x9)
li x10, 0xfdec2f3ebb1c9e91
sd x10, 8(x9)
li x10, 0x49b0cc0c74de3c78
sd x10, 16(x9)
li x10, 0x15795ae7f2a5e303
sd x10, 24(x9)
li x10, 0xa4624e34a9364fc4
sd x10, 32(x9)
li x10, 0x782cc85b8fe7d128
sd x10, 40(x9)
li x10, 0xe9eabd68f4e94e69
sd x10, 48(x9)
li x10, 0x4b2fd163ce5fa1bf
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2620450745 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 429355409 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f16, f17, dyn # Post data-sensitive cleanup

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
