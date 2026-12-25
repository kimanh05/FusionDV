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
li x13, 0x30c91643b6567170
li x14, 0xf61fe54c734cfff4
li x15, 0x911578fe8aca0c4a
li x16, 0x12abcb943914c81f
li x17, 0xd72c76c193336f16
li x18, 0x356a6edf9c2b4c49
li x19, 0xf1bd2fd96c9fe8fe
li x20, 0x5d5055e6a8972392
li x8, 0x60429cec54907618
fmv.d.x f13, x8
li x8, 0xbe210a6934c09c87
fmv.d.x f14, x8
li x8, 0xaa74a3ed0d83dc85
fmv.d.x f15, x8
li x8, 0xbbb457ac1b6731cf
fmv.d.x f16, x8
li x8, 0x1e24a1e063d0fdc5
fmv.d.x f17, x8
li x8, 0xc7ce8cb00e686378
fmv.d.x f18, x8
li x8, 0xc560f372edec3075
fmv.d.x f19, x8
li x8, 0x8f61b0487a80d4dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1722591a0b5ce18
sd x10, 0(x9)
li x10, 0xa69f588cac9b059a
sd x10, 8(x9)
li x10, 0x66f7fd4e4fcf2c56
sd x10, 16(x9)
li x10, 0xc4df3f8048110dfe
sd x10, 24(x9)
li x10, 0xbf5a7f00c0be81e4
sd x10, 32(x9)
li x10, 0xe4a5682f4b5339f2
sd x10, 40(x9)
li x10, 0xa4d4312db5a4c84b
sd x10, 48(x9)
li x10, 0x328ecfd857d4e5d2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
divu x17, x18, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1124805256
csrrc x14, dcsr, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919041
c.sdsp x20, 8(sp)
fcvt.l.d x20, f18, dyn
csrrs x17, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 6(x12)
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 18
fmul.d f13, f18, f18, rtz
csrrs x17, fflags, x0
fcvt.s.l f15, x16, rne
csrrs x17, fflags, x0
fmax.s f20, f14, f14
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x10)
csrrs x14, fflags, x0
fcvt.d.l f19, x19, rtz
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x16, 23
csrrwi x13, mtval, 8
fcvt.lu.s x19, f19, dyn
csrrs x20, fflags, x0
fdiv.s f20, f16, f13, rdn
csrrs x14, fflags, x0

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
