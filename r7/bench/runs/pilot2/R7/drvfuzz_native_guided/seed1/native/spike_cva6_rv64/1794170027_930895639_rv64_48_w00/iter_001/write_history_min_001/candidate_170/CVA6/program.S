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
li x13, 0x6e98da82ef31469d
li x14, 0x41dfe7a8ef5079a7
li x15, 0xa8a91d042d957170
li x16, 0x54e2d9e123ac0e61
li x17, 0x6b706a62c06a9a53
li x18, 0x98c5e2569196740f
li x19, 0xec44c9b370592f59
li x20, 0x4bd1165de2356824
li x8, 0x124c7a8abd8cfec3
fmv.d.x f13, x8
li x8, 0xcca1320740900bf0
fmv.d.x f14, x8
li x8, 0x77c4cd283d7106b2
fmv.d.x f15, x8
li x8, 0xe5872cc637c55016
fmv.d.x f16, x8
li x8, 0xb5792f97dbd8e00e
fmv.d.x f17, x8
li x8, 0xcf860a46ef40f282
fmv.d.x f18, x8
li x8, 0x21dbc5648e4931a0
fmv.d.x f19, x8
li x8, 0xe9694f86d7956afb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x74aad60ac6b54b79
sd x10, 0(x9)
li x10, 0xeb3913e609f90593
sd x10, 8(x9)
li x10, 0x80180348da55d8ed
sd x10, 16(x9)
li x10, 0xbee1ecdb0a0fa643
sd x10, 24(x9)
li x10, 0xae9292c55f6361fd
sd x10, 32(x9)
li x10, 0xab647cc7efadb389
sd x10, 40(x9)
li x10, 0x92aec58691c7d1c5
sd x10, 48(x9)
li x10, 0xabb4a12d4635c277
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, dyn # Post data-sensitive cleanup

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
