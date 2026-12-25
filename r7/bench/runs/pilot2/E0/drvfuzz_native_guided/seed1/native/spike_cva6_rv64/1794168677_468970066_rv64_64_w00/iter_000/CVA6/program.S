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
li x13, 0xb23f054c90b39da1
li x14, 0x7f16051e078c44ea
li x15, 0xcc8f3c9fb95f757e
li x16, 0x49de6d83cf8c754
li x17, 0xe9b315270b144b18
li x18, 0xb2e3297d955e3e00
li x19, 0x9212e3fb141e6bf3
li x20, 0x84cf4ff9091dc53b
li x8, 0x1fa6fd84761196c0
fmv.d.x f13, x8
li x8, 0x1a97a419bd4bef90
fmv.d.x f14, x8
li x8, 0x9605227a0068671e
fmv.d.x f15, x8
li x8, 0xfad29c7bc0ef6ba8
fmv.d.x f16, x8
li x8, 0xde5a02721b28ad02
fmv.d.x f17, x8
li x8, 0x69a39f924ca86a0f
fmv.d.x f18, x8
li x8, 0xadf435800602eb8e
fmv.d.x f19, x8
li x8, 0x98e5ef18bd70ebe2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x51d4d7ebc7997f12
sd x10, 0(x9)
li x10, 0xb7a104e2c16f95b1
sd x10, 8(x9)
li x10, 0xa64a7ffc9ed1539d
sd x10, 16(x9)
li x10, 0xf92a78c69237898e
sd x10, 24(x9)
li x10, 0x89c5535947fec934
sd x10, 32(x9)
li x10, 0x9a7f7bb8c5fceb37
sd x10, 40(x9)
li x10, 0x27102ff3c5be307e
sd x10, 48(x9)
li x10, 0x92d950169184a3e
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
remw x14, x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
andi x14, x20, 1383
flt.s x16, f13, f14
csrrs x19, fflags, x0
li x11, 2415919065
c.sw x13, 4(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fdiv.d f16, f20, f16, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f17, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x15, f16
csrrs x20, fflags, x0
c.mv x19, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f14, x15
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addiw x15, 4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fminm.d f18, f20, f16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f15, f19, f18
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x14, 28
li x2, 2415919067
c.swsp x17, 12(sp)
fle.d x17, f14, f15
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f20, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f13, f17
csrrs x18, fflags, x0
fmul.s f15, f13, f14, rmm
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919041
ld x14, 15(x12)
fmsub.s f13, f20, f20, f20, rmm
csrrs x14, fflags, x0
csrrci x17, mcause, 6
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, rtz
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x14, x16, -1753
fence.i
li x15, -7627116277410598747
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x16
fminm.d f13, f15, f20
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x17, x14, -189
c.mv x18, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f20, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 19
c.or x14, x14
fmul.d f16, f20, f14, rtz
csrrs x16, fflags, x0
fence.i
fmv.d.x f13, x20
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919050
fld f13, 7(x8)
csrrs x17, fflags, x0
li x2, 2415919033
c.swsp x13, 12(sp)
divuw x20, x13, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x15, mscratch, 17
fcvt.w.d x19, f16, dyn
csrrs x17, fflags, x0
mulw x14, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x18, x15, x15
fmadd.d f16, f14, f20, f20, dyn
csrrs x19, fflags, x0
fltq.d x14, f14, f18
csrrs x14, fflags, x0
c.li x20, 4
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 28
fence ow, ow
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x17, x19, x14
fminm.d f16, f20, f20
csrrs x20, fflags, x0
fsub.s f19, f14, f14, rdn
csrrs x19, fflags, x0
c.and x13, x13
mulhu x14, x14, x15
c.and x15, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, -13
fcvt.wu.d x19, f13, rmm
csrrs x13, fflags, x0
c.addi16sp sp, 16
fence.i
li x12, 2415919038
c.sw x13, 0(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x20, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, rup
csrrs x20, fflags, x0
remu x16, x15, x15
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 4(x10)
fcvt.d.lu f18, x20, rtz
csrrs x19, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 13(x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f16 # Post data-sensitive cleanup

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
