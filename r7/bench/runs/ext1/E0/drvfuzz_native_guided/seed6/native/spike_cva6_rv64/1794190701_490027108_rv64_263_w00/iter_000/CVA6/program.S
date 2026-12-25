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
li x13, 0x9a54b54709126745
li x14, 0x735aef58ba5359fe
li x15, 0x10ab09c7a2dbd5ee
li x16, 0xf887e82700a05065
li x17, 0xa8a8a3768c920490
li x18, 0x5508232c26ad4d44
li x19, 0x2bb5f5ec79f51009
li x20, 0xe91a4aca538b3251
li x8, 0xbe2195b8c2595f7b
fmv.d.x f13, x8
li x8, 0x896e9444144c09f2
fmv.d.x f14, x8
li x8, 0x81753dd2db042d7e
fmv.d.x f15, x8
li x8, 0x5dc6432964972e3a
fmv.d.x f16, x8
li x8, 0xe6a1e1ae20865c70
fmv.d.x f17, x8
li x8, 0xd70037d70ceac17d
fmv.d.x f18, x8
li x8, 0x942a9d18e331bcdf
fmv.d.x f19, x8
li x8, 0xfefbf19717ab4a52
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6109838602eb362b
sd x10, 0(x9)
li x10, 0x504ea8d574c8dbc0
sd x10, 8(x9)
li x10, 0xed10d0971631612c
sd x10, 16(x9)
li x10, 0x43c354dcc557a9de
sd x10, 24(x9)
li x10, 0xecb4d69be9819dfd
sd x10, 32(x9)
li x10, 0x33b46f6dac81f069
sd x10, 40(x9)
li x10, 0x3650a93358c8566b
sd x10, 48(x9)
li x10, 0xd9b14dfad8c977b0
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
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x14, x18
fcvt.wu.s x18, f15, rtz
csrrs x18, fflags, x0
c.addi16sp sp, 16
fmin.d f18, f16, f14
csrrs x14, fflags, x0
sraiw x13, x20, 27
fmv.x.d x13, f20
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x14, fflags, x0
mulh x13, x13, x15
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x20, x13
div x20, x16, x18
feq.d x15, f18, f13
csrrs x13, fflags, x0
flt.s x18, f15, f16
csrrs x19, fflags, x0
fsub.s f19, f19, f13, dyn
csrrs x19, fflags, x0
div x15, x17, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x14, f19, f19
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x18, x13
xor x19, x15, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x16
fmv.x.d x14, f17
csrrs x19, fflags, x0
fsgnj.s f17, f14, f15
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x19, x20, x20
fcvt.w.s x17, f14, dyn
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x15, x18
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x13, 9
fltq.d x14, f19, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f16, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x18, x17
csrrsi x14, mtval, 7
srliw x14, x17, 17
fence.i
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 11(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 16
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f17, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.s.d f15, f17, rtz
csrrs x19, fflags, x0
divw x19, x18, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x11)
fmadd.d f18, f17, f18, f20, dyn
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 16(x8)
fence.i
fleq.d x19, f14, f18
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rne
csrrs x18, fflags, x0
fmul.s f13, f19, f19, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fminm.s f19, f17, f15
csrrs x16, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 13(x10)
fence.i
fli.s f19, 1.25
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rne
csrrs x13, fflags, x0
fminm.s f14, f17, f20
csrrs x14, fflags, x0
fence.i
fcvt.l.d x17, f17, dyn
csrrs x20, fflags, x0
li x2, 2415919041
c.sdsp x20, 8(sp)
fsqrt.d f20, f14, rdn
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x18
fcvt.l.s x14, f18, rne
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
csrrsi x14, instret, 6
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x18, x14, x17
c.xor x13, x14
fmaxm.s f15, f13, f14
csrrs x15, fflags, x0
c.slli x20, 17
fdiv.d f13, f13, f16, rne
csrrs x17, fflags, x0
fnmsub.d f13, f15, f16, f18, rne
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x14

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
