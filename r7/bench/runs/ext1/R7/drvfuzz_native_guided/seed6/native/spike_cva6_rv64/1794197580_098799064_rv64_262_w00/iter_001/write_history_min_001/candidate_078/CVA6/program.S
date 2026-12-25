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
li x13, 0x2ce8828354782839
li x14, 0x26334263f4e5652d
li x15, 0xc29cde1ef3a63432
li x16, 0x73a4e9c1b952c2f8
li x17, 0x3ac03b331cb77bc8
li x18, 0xf811053441e7788d
li x19, 0x49cffbbc18f2e75
li x20, 0xfde6fefb16e0b8a
li x8, 0xd2b6b91777e54a4d
fmv.d.x f13, x8
li x8, 0x51ea9e3531f21a92
fmv.d.x f14, x8
li x8, 0x6b7169460e0b8e9e
fmv.d.x f15, x8
li x8, 0xaafb357d136eee13
fmv.d.x f16, x8
li x8, 0xaa1608c29e9381c8
fmv.d.x f17, x8
li x8, 0x3418f23ebd2f88b
fmv.d.x f18, x8
li x8, 0x72eb3d6df69ce557
fmv.d.x f19, x8
li x8, 0x55e80eee2dd7568a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd9168e42dec920dd
sd x10, 0(x9)
li x10, 0xfb1681f17e13b418
sd x10, 8(x9)
li x10, 0x8f98fcb67862c1ab
sd x10, 16(x9)
li x10, 0x8927a8ab98b7537
sd x10, 24(x9)
li x10, 0x77ffdde0da46341f
sd x10, 32(x9)
li x10, 0x5795525a3cd40dfa
sd x10, 40(x9)
li x10, 0x41e44978ef4b2078
sd x10, 48(x9)
li x10, 0x92c4bb3b38b1dda
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
sll x20, x18, x13
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 11(x11)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x18
li x2, 2415919038
c.swsp x17, 16(sp)
fclass.s x14, f18
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, -22
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x14, x13
feq.s x19, f19, f15
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x17
divuw x20, x19, x17
csrrci x15, instret, 5
fmv.d.x f16, x18
csrrs x14, fflags, x0
li x16, 1
csrrc x16, frm, x16
rem x19, x20, x19
mulh x19, x15, x17
csrrs x18, fflags, x0
c.sub x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sraiw x14, x18, 7
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x13, x13
fsgnjn.d f16, f19, f19
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x18, x19, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x13, x19
fmul.s f16, f19, f17, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
fence.tso
srai x17, x20, 33
fmax.d f20, f20, f20
csrrs x13, fflags, x0
fmv.w.x f13, x16
csrrs x14, fflags, x0
li x14, -7195442050384822568
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrc x15, dscratch0, x14
sltiu x14, x13, -1825
c.nop
fmv.x.d x14, f16
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f20, f19, f19, rtz
csrrs x18, fflags, x0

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
