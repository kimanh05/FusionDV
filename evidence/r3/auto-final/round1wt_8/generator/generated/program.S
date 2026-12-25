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
li x13, 0x3a8398eca19d1467
li x14, 0x2a16db3b8959df07
li x15, 0x51534be132faab9e
li x16, 0x561195107812fcf1
li x17, 0xfa74057da5cb8edf
li x18, 0x222713ad58fbb397
li x19, 0x7951251d12a6e361
li x20, 0xcaef5a81c6d37dce
li x8, 0x62b5c6dfee866db5
fmv.d.x f13, x8
li x8, 0xa3cdd70ee21a96dd
fmv.d.x f14, x8
li x8, 0xe9accc8951bdfb6a
fmv.d.x f15, x8
li x8, 0xed6637ac9be4d5df
fmv.d.x f16, x8
li x8, 0x5f6279a904f00b76
fmv.d.x f17, x8
li x8, 0x8efda74995cb1f2b
fmv.d.x f18, x8
li x8, 0xc4ddd14b0f981be1
fmv.d.x f19, x8
li x8, 0xb848d371a1a78991
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x81ca4057a7007af9
sd x10, 0(x9)
li x10, 0x816ce5f0c05f2100
sd x10, 8(x9)
li x10, 0x4e38b6864d8d48ce
sd x10, 16(x9)
li x10, 0x96acb87012c9603e
sd x10, 24(x9)
li x10, 0xc9769b4f5fa83bce
sd x10, 32(x9)
li x10, 0x72773dc07319e5ee
sd x10, 40(x9)
li x10, 0xc1e9219e9cf9b0c2
sd x10, 48(x9)
li x10, 0xf2eb2320d90de92d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.wu.d x17, f20, dyn
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x20, fflags, x0
fcvt.s.wu f16, x19, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f16, x15, dyn
csrrs x18, fflags, x0
fcvt.lu.s x20, f13, rtz
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x18, rup
csrrs x16, fflags, x0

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
