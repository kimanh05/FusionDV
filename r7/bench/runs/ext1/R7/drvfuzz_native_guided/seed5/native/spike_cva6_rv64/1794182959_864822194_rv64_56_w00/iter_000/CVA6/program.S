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
li x13, 0xcdbc4e64b42a78ee
li x14, 0x70b2ec833e5c2132
li x15, 0xa14f2b56f22e112a
li x16, 0x5080bd4b3c0bb492
li x17, 0x3a77dd288359dc9a
li x18, 0x8e4c4d57ccec693a
li x19, 0x228fd9a12e6853f6
li x20, 0x2329562c0d81bef0
li x8, 0x42de4ab6982402df
fmv.d.x f13, x8
li x8, 0xa7bb71013ba8cc6
fmv.d.x f14, x8
li x8, 0x71607c6c7718a787
fmv.d.x f15, x8
li x8, 0x2f36c5fcd4f5b4eb
fmv.d.x f16, x8
li x8, 0xb4a8b6c64daa335
fmv.d.x f17, x8
li x8, 0x8835554772c35d7d
fmv.d.x f18, x8
li x8, 0xc899d43ae05c087d
fmv.d.x f19, x8
li x8, 0xe2b815c848414496
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15d01f8a00a31a57
sd x10, 0(x9)
li x10, 0xf66b81bdf6948867
sd x10, 8(x9)
li x10, 0x57e7b3183a8c175a
sd x10, 16(x9)
li x10, 0x23cc0be09b13ef16
sd x10, 24(x9)
li x10, 0xb56a51b1ad003cf8
sd x10, 32(x9)
li x10, 0x843cd1876122889d
sd x10, 40(x9)
li x10, 0xc523d67c3034ef77
sd x10, 48(x9)
li x10, 0xc53aff9913afa56d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slti x14, x18, -1700
li x15, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x15, 539
fleq.s x14, f15, f20
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 2(x12)
remw x20, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f16, x14, rdn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f14, x17
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x14, x14
fmv.x.w x15, f14
csrrs x19, fflags, x0
fcvt.d.wu f13, x18
csrrs x15, fflags, x0
li x11, 2415919051
sd x19, 12(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f20, f20
csrrs x19, fflags, x0
li x14, 3889758411898893089
csrrs x18, time, x14
fence.i
c.mv x13, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 11(x8)
sraiw x14, x16, 10
fmadd.d f18, f20, f18, f18, dyn
csrrs x13, fflags, x0
fence.i
fltq.d x19, f13, f17
csrrs x20, fflags, x0
c.srai x14, 28
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1724664204 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2701070910 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x13, -1480
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, rmm
csrrs x13, fflags, x0
mulw x17, x16, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x20, 1328
fmsub.d f19, f15, f16, f16, dyn
csrrs x16, fflags, x0
fence.i
fle.d x13, f13, f16
csrrs x20, fflags, x0
fclass.s x18, f19
csrrs x20, fflags, x0
divw x16, x19, x20
subw x13, x15, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, -4
li x20, 11
csrrw x18, fflags, x20
fround.d f15, f15, dyn
csrrs x13, fflags, x0
fnmsub.s f16, f13, f20, f16, rne
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x18, f14, rtz
csrrs x20, fflags, x0
fcvt.d.wu f13, x20
csrrs x14, fflags, x0
mulhu x15, x13, x16
fadd.d f20, f18, f15, rup
csrrs x20, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 13(x8)
fcvt.s.w f15, x13, rdn
csrrs x20, fflags, x0
mulw x13, x16, x19
fence.i
fsgnjn.d f19, f16, f17
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.sub x15, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 9
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, -22
remu x18, x19, x16
fnmsub.d f15, f15, f20, f16, dyn
csrrs x19, fflags, x0
li x13, -2373294186595460446
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, instret, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, dyn
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x14
sll x17, x19, x13
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 8(x10)
srliw x16, x16, 8
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rtz
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
slt x20, x18, x16
mulhu x16, x16, x13
fence.i
li x2, 2415919057
c.lwsp x20, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x18
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fminm.d f16, f18, f19
csrrs x18, fflags, x0
fcvt.s.wu f13, x13, rne
csrrs x15, fflags, x0
andi x16, x14, -155
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
c.addw x13, x13
li x11, 2415919054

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
