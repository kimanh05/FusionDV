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
li x13, 0xcc01e3f64c6c2f08
li x14, 0x5be0860c8fe5d5c
li x15, 0x76550abd1ae93dbb
li x16, 0xcb5a5415992afb3c
li x17, 0xe78f99b12a19009e
li x18, 0x15633c6f3a5c6900
li x19, 0xf5fa278367a220fa
li x20, 0xda5dced0f5bb0291
li x8, 0x245466d95e6b3fa4
fmv.d.x f13, x8
li x8, 0x2d29fd36e61cba0d
fmv.d.x f14, x8
li x8, 0x41fc441d8db08ce
fmv.d.x f15, x8
li x8, 0xd263fb74c54523b0
fmv.d.x f16, x8
li x8, 0x1efa8c2529a0d856
fmv.d.x f17, x8
li x8, 0x40554dc2a55651af
fmv.d.x f18, x8
li x8, 0x177022ff244e5118
fmv.d.x f19, x8
li x8, 0x627ebe4e92d0bd3d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb02793ac68b8aa0b
sd x10, 0(x9)
li x10, 0x9b63a4f89e862e7
sd x10, 8(x9)
li x10, 0x8e41774ae2a23d54
sd x10, 16(x9)
li x10, 0x78e4072aa56cb3f9
sd x10, 24(x9)
li x10, 0xe44c179d600e0992
sd x10, 32(x9)
li x10, 0x87d71ee2d9fdd1b2
sd x10, 40(x9)
li x10, 0xdc34a3c0b61301e4
sd x10, 48(x9)
li x10, 0x192cab75ec28a242
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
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
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x14, x14
fmax.d f18, f20, f19
csrrs x18, fflags, x0
div x18, x14, x20
fli.d f16, 0.5
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x18, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 2
mulhu x13, x16, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x15, x17
fleq.s x16, f15, f19
csrrs x19, fflags, x0
fsgnjx.s f13, f20, f14
csrrs x15, fflags, x0
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919034
c.sd x14, 16(x10)
fmadd.d f15, f16, f16, f20, rne
csrrs x17, fflags, x0
remuw x14, x19, x15
csrrsi x17, mtval2, 7
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 1(x10)
fminm.s f16, f14, f14
csrrs x17, fflags, x0
fmaxm.s f19, f20, f15
csrrs x15, fflags, x0
fcvt.s.wu f17, x16, rdn
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
feq.d x18, f18, f18
csrrs x16, fflags, x0
c.ebreak
fli.s f17, inf
csrrs x13, fflags, x0
li x9, 2415919055
c.sd x13, 0(x9)
c.slli x20, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x2, 2415919054
c.ldsp x17, 8(sp)
fcvt.w.d x20, f17, rne
csrrs x13, fflags, x0
fence.i
fcvt.lu.d x16, f18, rdn
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x19, x18
feq.d x19, f19, f15
csrrs x19, fflags, x0
c.addw x15, x13
fcvt.s.wu f15, x19, dyn
csrrs x16, fflags, x0
fsgnj.d f19, f16, f19
csrrs x18, fflags, x0
c.xor x14, x14
div x14, x13, x20
addi x18, x14, 728
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x19
fsgnj.s f13, f19, f14
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rne
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x16
srliw x18, x17, 24
c.lui x15, 0xfffff
fminm.d f13, f13, f13
csrrs x19, fflags, x0
fence.i
c.addw x15, x13
c.sub x13, x13
li x11, 2415919059
fsd f13, 16(x11)
csrrs x19, fflags, x0
fsub.d f14, f20, f16, rmm
csrrs x13, fflags, x0
fmv.x.d x18, f19
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x13, x15
divu x19, x19, x16
froundnx.s f17, f19, rtz
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
subw x18, x20, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x16, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x9)
li x11, 2415919045
c.lw x13, 4(x11)
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 16
mulhu x15, x14, x13
remuw x20, x14, x15
fence.i
fadd.d f16, f18, f18, rmm
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
fli.s f13, 1.75
csrrs x17, fflags, x0
c.nop
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -1395
remw x16, x14, x14
fsqrt.d f19, f20, rne
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rtz
csrrs x13, fflags, x0
flt.s x18, f13, f14
csrrs x16, fflags, x0
li x18, -4856470783436076440
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch1, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f17 # Post data-sensitive cleanup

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
