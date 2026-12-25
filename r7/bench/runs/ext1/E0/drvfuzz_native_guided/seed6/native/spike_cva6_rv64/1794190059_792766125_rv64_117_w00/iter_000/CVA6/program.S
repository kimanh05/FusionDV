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
li x13, 0x68c3764d2e4fc52a
li x14, 0x271833c1a3ec598a
li x15, 0x52e929a58bf7d959
li x16, 0xee2d1bee7bf629cd
li x17, 0xe6a36be23a42f8e2
li x18, 0xcd50f3a90dee65db
li x19, 0x72686f203796dcfc
li x20, 0x524bbad689fc2eb1
li x8, 0x36401b71c435d8dc
fmv.d.x f13, x8
li x8, 0x27ba4416b59d799b
fmv.d.x f14, x8
li x8, 0xa2f760f33fa41f24
fmv.d.x f15, x8
li x8, 0xbb88ce9dbe616e37
fmv.d.x f16, x8
li x8, 0xd9c5db1bd9feeae5
fmv.d.x f17, x8
li x8, 0xadd4baa77694eb0b
fmv.d.x f18, x8
li x8, 0xcc3c5abf8ce1d2ce
fmv.d.x f19, x8
li x8, 0xc71e5db2c5cf302b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x37299e875687fd83
sd x10, 0(x9)
li x10, 0x10b7f5091161f4ee
sd x10, 8(x9)
li x10, 0xde194c39c32ee1b0
sd x10, 16(x9)
li x10, 0x4b156b024064d67f
sd x10, 24(x9)
li x10, 0x534d558101dd98d3
sd x10, 32(x9)
li x10, 0xcb577bb2de2bf671
sd x10, 40(x9)
li x10, 0x25596720b933b5b7
sd x10, 48(x9)
li x10, 0xdfe5784db58bb8e7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f17, f20, f20, dyn
csrrs x20, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
srai x14, x15, 37
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f16, f16, f18
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 3(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f19, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
xori x15, x13, 19
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 7(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
li x19, 70
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x16, fcsr, x19
fmadd.d f17, f16, f13, f20, dyn
csrrs x15, fflags, x0
fcvt.w.s x17, f13, rdn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x20, x13
div x14, x14, x19
sraiw x19, x20, 0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x19, x17
fclass.d x19, f17
csrrs x13, fflags, x0
fcvt.lu.s x13, f14, rup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3096807100 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2112485835 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.d f15, f15, f15, rdn
csrrs x17, fflags, x0
fence.i
fltq.d x19, f15, f14
csrrs x19, fflags, x0
mulhsu x13, x18, x20
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 0(sp)
fmin.s f17, f15, f13
csrrs x13, fflags, x0
fmv.x.d x16, f15
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x19, -296
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x17, x20, x13
c.srli x15, 6
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, 3
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, rup
csrrs x18, fflags, x0
li x2, 2415919068
c.ldsp x18, 16(sp)
mulhu x19, x18, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fleq.s x15, f13, f16
csrrs x14, fflags, x0
fence.i
fli.s f15, 0.875
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x18, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x10, 2415919039
flw f14, 1(x10)
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x13, 261
srl x20, x16, x18
fnmsub.s f19, f17, f17, f14, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f18, x18, dyn
csrrs x20, fflags, x0
fminm.d f13, f19, f17
csrrs x19, fflags, x0
fence.i
c.subw x13, x13
div x17, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f17, f14, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x15, 55
c.nop
fcvt.d.wu f14, x18
csrrs x17, fflags, x0
fclass.s x19, f20
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x14
feq.s x16, f19, f13
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x14
fence.i
li x8, 2415919040
fld f15, 2(x8)
csrrs x14, fflags, x0
fence iw, irw
fltq.s x19, f14, f17
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x17
fcvt.wu.d x15, f19, rdn
csrrs x20, fflags, x0
c.and x15, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x16, x14, x17
sra x15, x16, x20
and x15, x18, x15
fcvt.wu.d x15, f16, dyn
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rup # Post data-sensitive cleanup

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
