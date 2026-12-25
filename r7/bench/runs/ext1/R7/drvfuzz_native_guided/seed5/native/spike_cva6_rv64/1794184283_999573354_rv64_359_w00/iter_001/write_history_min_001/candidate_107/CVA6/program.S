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
li x13, 0x34bfc9c9082e49b2
li x14, 0x362cd7ebf71f2565
li x15, 0x46a5c4eb4c8dd729
li x16, 0xa56977e49572f3ae
li x17, 0x96b48c1e57cbacff
li x18, 0x8fa5e0781ab2aeff
li x19, 0x6bcbbf6708b0b304
li x20, 0x34f8a05c92a5e23d
li x8, 0x83a547d461f63b76
fmv.d.x f13, x8
li x8, 0x9dd6ad37c2c34a0d
fmv.d.x f14, x8
li x8, 0xa57b77cf41187198
fmv.d.x f15, x8
li x8, 0xa57f43e5e4358930
fmv.d.x f16, x8
li x8, 0x34b8d62713548511
fmv.d.x f17, x8
li x8, 0xa1e32d4894da9f5f
fmv.d.x f18, x8
li x8, 0xafa0693b6c6b22ae
fmv.d.x f19, x8
li x8, 0xf63f6c47eb32e2de
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf3151f9c809145a0
sd x10, 0(x9)
li x10, 0x499a99ad3b21009e
sd x10, 8(x9)
li x10, 0xb1ce4baeb2da9f35
sd x10, 16(x9)
li x10, 0xed5544fe97c2e7d8
sd x10, 24(x9)
li x10, 0xe1a4d8d4591bf3d6
sd x10, 32(x9)
li x10, 0xffdee8acfa1d3046
sd x10, 40(x9)
li x10, 0x3928db1eeaac72f
sd x10, 48(x9)
li x10, 0x61fba9e04b2e3806
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, -3839120673698491848
csrrs x15, mscratch, x18
fmv.x.d x14, f14
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrs x15, fflags, x0
fnmsub.s f14, f18, f18, f13, dyn
csrrs x14, fflags, x0
csrrs x18, fflags, x0
fclass.s x16, f18
csrrs x13, fflags, x0
li x11, 2415919033
lwu x16, 5(x11)
rem x14, x13, x19
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
c.li x14, -32
c.andi x15, -9
li x2, 2415919058
c.sdsp x20, 8(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x16
fence.i
c.srli x15, 47
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x15
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3971513470 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 894786363 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f20, dyn # Post data-sensitive cleanup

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
