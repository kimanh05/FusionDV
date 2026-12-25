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
li x13, 0xcf84fa4c43df40f0
li x14, 0xdab4f67f1a5ef8ce
li x15, 0xa16753b44190fac6
li x16, 0x896c2175dc75bc94
li x17, 0xaf350c68a26229a3
li x18, 0x713c73c1286223f1
li x19, 0xf63f7d30c0031caf
li x20, 0x2301652ddd95dd51
li x8, 0x2a372746bb18e7e2
fmv.d.x f13, x8
li x8, 0xffd5dc05d0cea7d6
fmv.d.x f14, x8
li x8, 0xcb91ce0c046d6644
fmv.d.x f15, x8
li x8, 0x92628b55df9e8a5c
fmv.d.x f16, x8
li x8, 0x4bffc715ff7690ff
fmv.d.x f17, x8
li x8, 0x5eb8c0912b96452c
fmv.d.x f18, x8
li x8, 0x2ee79990b031f6f2
fmv.d.x f19, x8
li x8, 0x11079ae8045f30e7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xab6ebe7c34071b93
sd x10, 0(x9)
li x10, 0xc0dfa42cd88f3744
sd x10, 8(x9)
li x10, 0x769ebee1cd9ecfe9
sd x10, 16(x9)
li x10, 0xde4237907776eb52
sd x10, 24(x9)
li x10, 0x6ba6f1330b2b34df
sd x10, 32(x9)
li x10, 0xf43c310ccf924b8b
sd x10, 40(x9)
li x10, 0xa2bd7307e3c776ff
sd x10, 48(x9)
li x10, 0xb459d2e938c708a0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
add x20, x15, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x20
fnmadd.s f13, f13, f16, f16, rup
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
fence.i
c.slli x13, 34
fcvt.s.w f19, x16, rne
csrrs x19, fflags, x0
fltq.d x19, f19, f20
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.slli x19, 34
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x15
csrrs x17, fflags, x0
fcvt.d.wu f17, x20
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 42
fence.i
fsqrt.s f18, f18, dyn
csrrs x16, fflags, x0
fence.i
fmin.d f13, f13, f13
csrrs x16, fflags, x0
fence.i
fle.d x19, f15, f15
csrrs x15, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 4(x9)
fcvt.s.wu f19, x15, rup
csrrs x19, fflags, x0
feq.s x15, f17, f18
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x15, f19, f15
csrrs x14, fflags, x0
fence.i
fcvt.s.d f17, f13, dyn
csrrs x16, fflags, x0
srl x19, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 4(x9)
feq.d x17, f15, f17
csrrs x20, fflags, x0
fnmadd.s f17, f14, f14, f20, rne
csrrs x14, fflags, x0
addw x17, x17, x17
addw x17, x14, x14
feq.s x16, f15, f16
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x15, fflags, x0
fnmadd.d f19, f16, f19, f16, dyn
csrrs x14, fflags, x0
sltu x15, x18, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x17, -1617
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x16
fence.i
remuw x19, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x13, f13, dyn
csrrs x16, fflags, x0
mulhu x13, x18, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x14, 0
fence.i
li x9, 2415919059
fld f13, 4(x9)
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
fltq.s x17, f20, f20
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
sll x15, x19, x16
fminm.s f18, f20, f17
csrrs x18, fflags, x0
fmaxm.s f13, f19, f16
csrrs x18, fflags, x0
addi x17, x18, -854
remw x14, x14, x14
c.addi x16, -9
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f15, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.d x17, f19, dyn
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x16
fmsub.s f16, f15, f13, f20, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919072
c.ldsp x14, 16(sp)
li x9, 2415919068
c.ld x15, 16(x9)
li x2, 2415919067
c.swsp x15, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x18, x19, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x9)
fle.s x13, f16, f19
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x20, 613
fadd.s f19, f13, f16, rne
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x19
fsgnj.d f19, f18, f16
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, dyn
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x16, x19
li x10, 2415919043
c.sd x14, 16(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
c.addi16sp sp, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, 22
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f20 # Post data-sensitive cleanup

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
