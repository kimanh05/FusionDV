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
li x13, 0x7293019383dac869
li x14, 0x3e3fbdbffeef2a74
li x15, 0x1ea2124f73de27cb
li x16, 0x6b29a57af0db09f8
li x17, 0xcc033080a39efe46
li x18, 0x992bdee764b23182
li x19, 0x9e9015e7e6639b48
li x20, 0x85da14438fc64abf
li x8, 0x6088adcc53a6303a
fmv.d.x f13, x8
li x8, 0xcfa6c3dabb689478
fmv.d.x f14, x8
li x8, 0xe8a5abaf619d9b8e
fmv.d.x f15, x8
li x8, 0x2c57d69a37fd99d4
fmv.d.x f16, x8
li x8, 0x55c8b97ec4db9dda
fmv.d.x f17, x8
li x8, 0x754209b1d3ade89f
fmv.d.x f18, x8
li x8, 0xeb5b87dd14b0d00c
fmv.d.x f19, x8
li x8, 0xe1763c6b3002216d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c70924208f0c17a
sd x10, 0(x9)
li x10, 0x80646d30626ccb4f
sd x10, 8(x9)
li x10, 0x2b265fe36f9ff5e
sd x10, 16(x9)
li x10, 0xd58fbe58ff8c5951
sd x10, 24(x9)
li x10, 0x36cca6acea9b84c2
sd x10, 32(x9)
li x10, 0xacd4ce067d8dde80
sd x10, 40(x9)
li x10, 0x830701d2c9eb0481
sd x10, 48(x9)
li x10, 0x7953a7d2bc6d0154
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x2, 2415919064
c.lwsp x13, 4(sp)
fcvt.lu.s x17, f18, rdn
csrrs x16, fflags, x0
li x10, 2415919039
fld f13, 12(x10)
csrrs x18, fflags, x0
fsub.d f16, f17, f16, dyn
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x14, -1349
addi x13, x14, -1893
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
fsgnjx.s f20, f18, f15
csrrs x15, fflags, x0
fltq.s x16, f17, f17
csrrs x16, fflags, x0
li x8, 2415919036
c.sd x14, 8(x8)
mul x19, x13, x16
fence.i
srli x16, x16, 29
fnmsub.s f15, f20, f17, f17, dyn
csrrs x19, fflags, x0
fence.i
fcvt.l.d x18, f15, rdn
csrrs x18, fflags, x0
li x2, 2415919053
c.swsp x19, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fminm.d f20, f19, f18
csrrs x17, fflags, x0
fmadd.d f18, f15, f18, f19, rtz
csrrs x16, fflags, x0
divuw x15, x15, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, rdn
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f18, f18, f19, f19, rtz
csrrs x16, fflags, x0
fence.i
li x16, 1141586176
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, dcsr, x16
slt x13, x15, x17
fleq.d x17, f13, f15
csrrs x15, fflags, x0
sltu x20, x13, x19
li x10, 2415919067
c.lw x13, 8(x10)
andi x18, x17, 458
divuw x19, x13, x19
csrrci x14, frm, 2
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, rmm
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x17, x14, x16
c.andi x13, -18
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 14(x11)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x20, x15, x13
fmsub.d f13, f19, f17, f20, rtz
csrrs x16, fflags, x0
fleq.d x18, f17, f19
csrrs x17, fflags, x0
fltq.s x20, f17, f13
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x16, x18
c.ebreak
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 3(x9)
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f14, f17, f18, f18, rdn
csrrs x16, fflags, x0
srai x20, x14, 49
fclass.d x13, f18
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rtz
csrrs x16, fflags, x0
li x11, 2415919072
c.ld x13, 8(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
csrrwi x13, time, 27
c.srai x14, 16
divw x15, x18, x16
flt.s x14, f15, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x19, x18, x17
fminm.d f16, f14, f16
csrrs x20, fflags, x0
fmadd.s f15, f14, f16, f15, rne
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 22
fmaxm.d f20, f16, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sub x17, x20, x14
c.addi x17, -7
fence iw, orw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.w x13, f15
csrrs x17, fflags, x0
li x15, -9223372036854775801
csrrw x13, mcause, x15
fence.i
mulhu x20, x13, x14
sltu x18, x17, x20
fcvt.d.w f16, x20
csrrs x13, fflags, x0
c.andi x15, 27
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 4(sp)
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x17, x18, x14
slli x20, x20, 61
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x17, 0xc
li x10, 2415919043
c.sd x13, 8(x10)
li x14, -9223372036854775808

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
