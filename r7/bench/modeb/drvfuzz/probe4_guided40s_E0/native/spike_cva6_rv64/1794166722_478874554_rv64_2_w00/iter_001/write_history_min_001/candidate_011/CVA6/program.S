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
li x13, 0x8a3b77e743dd7e6a
li x14, 0xd3479672e4dffd42
li x15, 0xb699d1dbdf8d7830
li x16, 0x55428fb7e4d92deb
li x17, 0x366cd2da6e3ef1ba
li x18, 0x55274348962c2320
li x19, 0x5f25f7a1a03d939e
li x20, 0x1e424f80571259dc
li x8, 0xd09da4449ed78859
fmv.d.x f13, x8
li x8, 0x32008af415f826a7
fmv.d.x f14, x8
li x8, 0x4a063dcbf56f821f
fmv.d.x f15, x8
li x8, 0x44ed2ab3d9b2f73c
fmv.d.x f16, x8
li x8, 0x62895101cee4167c
fmv.d.x f17, x8
li x8, 0xa63bec3adc67c4e3
fmv.d.x f18, x8
li x8, 0x848ba0aa114ace48
fmv.d.x f19, x8
li x8, 0xb5e65b796ce5ab8b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8ec1c1b48a202c6
sd x10, 0(x9)
li x10, 0x9671a860ab56a718
sd x10, 8(x9)
li x10, 0x401bf8ce414838ed
sd x10, 16(x9)
li x10, 0x62eb5faaf43f4cb3
sd x10, 24(x9)
li x10, 0xbbd8b5ea813371a8
sd x10, 32(x9)
li x10, 0xe81d9ee3a2830e6
sd x10, 40(x9)
li x10, 0xc77fb7393c9b9334
sd x10, 48(x9)
li x10, 0xc46760bf5fe13cae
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
