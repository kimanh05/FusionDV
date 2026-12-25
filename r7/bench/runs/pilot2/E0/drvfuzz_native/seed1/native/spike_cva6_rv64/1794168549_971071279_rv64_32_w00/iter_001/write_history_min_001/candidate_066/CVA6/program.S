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
li x13, 0x130d06162683e23f
li x14, 0x4b66508600b1e319
li x15, 0x2ffd0d7827a3b3c5
li x16, 0x44e1532d0f87ff1c
li x17, 0xab492c7212e79e4e
li x18, 0x42cf8e6f2ceec2e7
li x19, 0x9d45d7b6250d5104
li x20, 0x6a65d5b9c85deee1
li x8, 0x811ea7ef60eaf4a3
fmv.d.x f13, x8
li x8, 0xf96a19fb9fa9a9b9
fmv.d.x f14, x8
li x8, 0x7998d3379e7e5fad
fmv.d.x f15, x8
li x8, 0x91bdca7d929b02df
fmv.d.x f16, x8
li x8, 0x963e1ce9596affdb
fmv.d.x f17, x8
li x8, 0xccdd774f0676d2bc
fmv.d.x f18, x8
li x8, 0x550a657232158657
fmv.d.x f19, x8
li x8, 0xbc0fcce693092b5c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x931187dae536f2b8
sd x10, 0(x9)
li x10, 0xc0cd2ec04e6ebc5d
sd x10, 8(x9)
li x10, 0x620f29480df3aa54
sd x10, 16(x9)
li x10, 0x2e82d8af10c3c439
sd x10, 24(x9)
li x10, 0x614c3d12f572dd7b
sd x10, 32(x9)
li x10, 0x726b1049bc3d0b90
sd x10, 40(x9)
li x10, 0x873af39a6184b9e7
sd x10, 48(x9)
li x10, 0x66d69da2a2424884
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 4013120275 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1180109401 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0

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
