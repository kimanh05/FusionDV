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
li x13, 0x1056e4ffee3a0f19
li x14, 0xf4e393aaa7da2e30
li x15, 0xd2fbd6196a15fe4e
li x16, 0xc77b166b58a76c48
li x17, 0xe227f5727ff05fc3
li x18, 0xb63fd14907419fdc
li x19, 0x3adc5894a1c4039c
li x20, 0x95488dd9a86e5381
li x8, 0xd92fab207661a9ef
fmv.d.x f13, x8
li x8, 0x22cad8a1589fb499
fmv.d.x f14, x8
li x8, 0x926d2a97e24a0b37
fmv.d.x f15, x8
li x8, 0xa8db1c8f0fef4323
fmv.d.x f16, x8
li x8, 0xde7defa4981a15af
fmv.d.x f17, x8
li x8, 0xed9e58acf89f244c
fmv.d.x f18, x8
li x8, 0xde200498dbbc08a0
fmv.d.x f19, x8
li x8, 0xd2e1494b6a8177b2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xba0c551facfd95d
sd x10, 0(x9)
li x10, 0xc95c12cb5d74d818
sd x10, 8(x9)
li x10, 0xb97f7ed2e7a0827e
sd x10, 16(x9)
li x10, 0xe2af0075dab5811c
sd x10, 24(x9)
li x10, 0xc78f96765f9d3454
sd x10, 32(x9)
li x10, 0xf5c7ac6ea6d78819
sd x10, 40(x9)
li x10, 0x69353e3c3d919805
sd x10, 48(x9)
li x10, 0xdf3fd7c89a78338
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rtz
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rmm
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, dyn
csrrs x19, fflags, x0
fcvt.d.l f16, x13, dyn
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rne
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f18, x15, rtz
csrrs x18, fflags, x0
fcvt.s.w f19, x17, dyn
csrrs x19, fflags, x0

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
