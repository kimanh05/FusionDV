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
li x13, 0xd3146ba4df90f69c
li x14, 0x5a0e317f2c05c09a
li x15, 0x523945003550f850
li x16, 0x61d2ce644b008645
li x17, 0x52821d1d000b0b8a
li x18, 0x1ab2bd3a80d151f6
li x19, 0x5d176f770b439a12
li x20, 0xe755caffb76e33cd
li x8, 0x20b1cad1847fbbe5
fmv.d.x f13, x8
li x8, 0xac7b4b8bda64857
fmv.d.x f14, x8
li x8, 0x7b1d37d542417cb2
fmv.d.x f15, x8
li x8, 0x6c0fed601dd4611e
fmv.d.x f16, x8
li x8, 0x974ac27eba3e2810
fmv.d.x f17, x8
li x8, 0x5e2e7ed13e3acf75
fmv.d.x f18, x8
li x8, 0xa050733995d626d
fmv.d.x f19, x8
li x8, 0xed5090e49cfaba9c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeff94022806c2467
sd x10, 0(x9)
li x10, 0xdd7c9e06112cb2e
sd x10, 8(x9)
li x10, 0x9c0ad32e424e5f5c
sd x10, 16(x9)
li x10, 0x1babbf76d7074989
sd x10, 24(x9)
li x10, 0xbaebb396e799d3a3
sd x10, 32(x9)
li x10, 0xd88666f9e0a2ef5a
sd x10, 40(x9)
li x10, 0xd8836f4f7d85631b
sd x10, 48(x9)
li x10, 0x4d917d81301f64a9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.li x15, 13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 0(x11)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6527692000070401596 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -9003784153539711154 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f15, f18, dyn # Post data-sensitive cleanup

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
