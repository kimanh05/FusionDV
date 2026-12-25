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
li x13, 0xa1afa12433df366
li x14, 0x8752c26b43d3cd3d
li x15, 0x3392288a84893cf6
li x16, 0x99a443c46ae2955b
li x17, 0x8b4ee4e9124ec616
li x18, 0xe049a404614db506
li x19, 0xa336356f0dd18818
li x20, 0xde643744c63be7a9
li x8, 0x7a3d37b8af8990c3
fmv.d.x f13, x8
li x8, 0x4d5d857e88861782
fmv.d.x f14, x8
li x8, 0xac7866d385611d08
fmv.d.x f15, x8
li x8, 0x848a7a039899eb2e
fmv.d.x f16, x8
li x8, 0x4a38dc99082b18b2
fmv.d.x f17, x8
li x8, 0x342b0fd26a5de839
fmv.d.x f18, x8
li x8, 0xff9a7ff8b1629acd
fmv.d.x f19, x8
li x8, 0xde20c1f693c60c51
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15e55414549f8ef0
sd x10, 0(x9)
li x10, 0x2e2549b809de8b0e
sd x10, 8(x9)
li x10, 0xd3eca307dd617e2a
sd x10, 16(x9)
li x10, 0x16c80ae0ba9e56bf
sd x10, 24(x9)
li x10, 0xd5777e68c5e1778d
sd x10, 32(x9)
li x10, 0x2b0416a09d2e23a4
sd x10, 40(x9)
li x10, 0xa4a4c53947c2730f
sd x10, 48(x9)
li x10, 0xf58580ee12045ef3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x18
fence.i
fcvt.lu.s x17, f14, dyn
csrrs x15, fflags, x0
fcvt.s.l f14, x16, rtz
csrrs x15, fflags, x0
fmin.s f20, f13, f20
csrrs x13, fflags, x0
fcvt.l.d x16, f13, rtz
csrrs x13, fflags, x0
c.addi16sp sp, 16
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rmm
csrrs x19, fflags, x0
sub x15, x17, x13
mulhu x20, x16, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rmm
csrrs x19, fflags, x0
li x16, -6880287147726068285
csrrs x18, cycle, x16
fsub.s f16, f17, f17, dyn
csrrs x16, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 13(x8)
and x20, x16, x18
feq.s x19, f20, f15
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 16(x11)
csrrs x13, fflags, x0
fcvt.wu.s x13, f17, dyn
csrrs x15, fflags, x0
fsgnjx.s f20, f20, f18
csrrs x16, fflags, x0
fsgnjn.s f17, f18, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f19, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.add x16, x17
fmin.s f19, f18, f20
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x19, x18
li x16, 25
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrw x17, fflags, x16
li x10, 2415919055
lb x15, 3(x10)
sub x18, x13, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rtz
csrrs x18, fflags, x0
fence.i
csrrwi x20, mtval, 14
fence.i
slt x15, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2334942638 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3705611984 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f20, dyn # Post data-sensitive cleanup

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
