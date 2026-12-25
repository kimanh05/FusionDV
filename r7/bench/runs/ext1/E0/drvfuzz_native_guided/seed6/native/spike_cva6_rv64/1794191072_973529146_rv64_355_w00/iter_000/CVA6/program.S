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
li x13, 0xfe48962983632b80
li x14, 0xad82dba416e922b9
li x15, 0x5edd2a0290fddcc7
li x16, 0x16b9d9dcd5c78f8b
li x17, 0x837a6ac2165a8baa
li x18, 0xf02d691288d80562
li x19, 0x8000c2ae826f4adc
li x20, 0x6197787f3157ee
li x8, 0xf372052f13ecd50c
fmv.d.x f13, x8
li x8, 0xfea05dd055c1455c
fmv.d.x f14, x8
li x8, 0x9e1bd7f848bbbcce
fmv.d.x f15, x8
li x8, 0x9f890a328c21d431
fmv.d.x f16, x8
li x8, 0x605b0e248964f0f4
fmv.d.x f17, x8
li x8, 0xaecd3268f9a93537
fmv.d.x f18, x8
li x8, 0x4a470833d6f7579b
fmv.d.x f19, x8
li x8, 0x45a0d95856ec6249
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7ddebfb308fcd08f
sd x10, 0(x9)
li x10, 0x3d69edba8caf855a
sd x10, 8(x9)
li x10, 0xf6e3344e818967de
sd x10, 16(x9)
li x10, 0x44e671700a57035b
sd x10, 24(x9)
li x10, 0xe249b7b244194ad
sd x10, 32(x9)
li x10, 0x9ed06496a4ba9334
sd x10, 40(x9)
li x10, 0x845e0d7dcf3d50fd
sd x10, 48(x9)
li x10, 0xa897ee80f108f283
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
fminm.d f15, f13, f15
csrrs x18, fflags, x0
fmv.d.x f14, x14
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 15
csrrci x20, instret, 26
c.andi x14, -2
fltq.s x15, f19, f14
csrrs x18, fflags, x0
c.ebreak
fmin.s f16, f18, f16
csrrs x18, fflags, x0
fence.i
fence.i
c.sub x13, x15
li x8, 2415919070
sb x16, 13(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x18
li x2, 2415919067
c.ldsp x14, 0(sp)
li x2, 2415919032
c.swsp x17, 4(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, dyn
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x19
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rdn
csrrs x16, fflags, x0
fence.i
c.add x14, x17
li x10, 2415919061
sd x15, 6(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x18, x13, -1653
li x2, 2415919069
c.ldsp x20, 0(sp)
fcvt.w.s x19, f17, rmm
csrrs x16, fflags, x0
srlw x19, x20, x18
fltq.d x20, f19, f14
csrrs x19, fflags, x0
fence.i
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x14, x19
fclass.d x19, f19
csrrs x17, fflags, x0
feq.s x15, f13, f13
csrrs x16, fflags, x0
li x10, 2415919066
lw x13, 12(x10)
remw x20, x16, x15
fle.s x14, f15, f13
csrrs x20, fflags, x0
fence.i
fadd.d f13, f14, f19, rmm
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fmul.d f19, f18, f14, rdn
csrrs x20, fflags, x0
fence.i
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, dyn
csrrs x15, fflags, x0
fadd.d f16, f17, f19, dyn
csrrs x19, fflags, x0
fence ior, iw
fli.s f20, 1.75
csrrs x13, fflags, x0
mul x13, x16, x18
xor x15, x19, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f18, f19, f14, dyn
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x14
sra x17, x20, x18
li x13, -1739694329281010120
csrrw x19, time, x13
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 14(x9)
c.mv x18, x14
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 1(x12)
fmin.s f13, f15, f18
csrrs x19, fflags, x0
li x9, 2415919032
lwu x14, 12(x9)
c.li x18, 30
fsgnjn.s f19, f18, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x16, x18, x18
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x20, x18
fcvt.s.lu f19, x15, dyn
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, -10
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x11)
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 15(x10)
csrrs x18, fflags, x0
c.and x13, x14
fdiv.s f16, f17, f18, dyn
csrrs x14, fflags, x0
fminm.s f14, f18, f14
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x20
c.andi x14, -21
fmadd.d f15, f19, f19, f14, rmm
csrrs x17, fflags, x0
c.sub x13, x15
fcvt.wu.d x17, f15, rdn
csrrs x17, fflags, x0
fence.tso
fmul.s f16, f19, f16, rtz
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 15
fminm.d f20, f17, f13
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f13, x19, dyn
csrrs x20, fflags, x0
fence.i
csrrci x13, mtval2, 31
fsgnjn.d f15, f15, f16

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
