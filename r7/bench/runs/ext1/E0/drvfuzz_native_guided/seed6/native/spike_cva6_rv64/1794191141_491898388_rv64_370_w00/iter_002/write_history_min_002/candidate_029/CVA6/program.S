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
li x13, 0x9540c54ef60a041f
li x14, 0xf38ec167223b8c17
li x15, 0x4cb89c6e64d727a3
li x16, 0xe6fe400bea71ed30
li x17, 0x4a75f7c50744ee99
li x18, 0x315321dba1ca83b3
li x19, 0x91c6b7becd055b33
li x20, 0x979ab33fee33ec3
li x8, 0x33e98d99102c3868
fmv.d.x f13, x8
li x8, 0x5061f51ff5581aa
fmv.d.x f14, x8
li x8, 0xa5f83a7d85553503
fmv.d.x f15, x8
li x8, 0x6396987aa6b93c73
fmv.d.x f16, x8
li x8, 0xac15663eeccfa8ba
fmv.d.x f17, x8
li x8, 0x9cde39cb7defb5e2
fmv.d.x f18, x8
li x8, 0x74b0d819785738c3
fmv.d.x f19, x8
li x8, 0xc4220781ecbffe40
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb5bb2d76492317a8
sd x10, 0(x9)
li x10, 0x357e9b45d94e9412
sd x10, 8(x9)
li x10, 0xd3f29ebfdba7d8d1
sd x10, 16(x9)
li x10, 0x2682651433a263d
sd x10, 24(x9)
li x10, 0xd42b25d434addeb6
sd x10, 32(x9)
li x10, 0x9f6fe1684b49ae65
sd x10, 40(x9)
li x10, 0x22cda708cd17d6fb
sd x10, 48(x9)
li x10, 0x2696570faf0e1548
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1585312350 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2229396527 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f14, dyn # Post data-sensitive cleanup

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
