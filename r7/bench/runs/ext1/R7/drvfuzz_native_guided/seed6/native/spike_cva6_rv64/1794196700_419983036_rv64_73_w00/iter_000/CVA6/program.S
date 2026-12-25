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
li x13, 0x63277ef977c05091
li x14, 0xd63f14de1b0944ec
li x15, 0xcfcf92c73cc2fcf9
li x16, 0xc88573483a5d16d8
li x17, 0x9d3d9a5d608217cb
li x18, 0xfc7f00a4bd9902af
li x19, 0xae1119319c4d5f2f
li x20, 0xe093eb8141ee2f4e
li x8, 0x1cca77f2027b3e68
fmv.d.x f13, x8
li x8, 0xf8c279dfe1c2f5c1
fmv.d.x f14, x8
li x8, 0xdaccf161b96ac08f
fmv.d.x f15, x8
li x8, 0x335f3031fe3a3617
fmv.d.x f16, x8
li x8, 0xe432a8e35b3c4cbf
fmv.d.x f17, x8
li x8, 0xc061847739fb9adf
fmv.d.x f18, x8
li x8, 0xac5731b7b8bbc2c6
fmv.d.x f19, x8
li x8, 0xc0cc18cb794c0f3e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6acdddccc78027f7
sd x10, 0(x9)
li x10, 0x829a729b14d3fd42
sd x10, 8(x9)
li x10, 0x48a9bbec1ac73f16
sd x10, 16(x9)
li x10, 0xc9f36da9897e09ca
sd x10, 24(x9)
li x10, 0xedcd29a827e46dff
sd x10, 32(x9)
li x10, 0xb5e89238a032cac1
sd x10, 40(x9)
li x10, 0x2b1fd8d80eaa7d9e
sd x10, 48(x9)
li x10, 0xb285aa5f9ce0f65b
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
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.d f17, f16, f20, rmm
csrrs x18, fflags, x0
remw x16, x14, x13
fence.i
li x11, 2415919059
lbu x16, 8(x11)
fdiv.d f17, f13, f19, dyn
csrrs x16, fflags, x0
li x18, -9223372036854775798
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x18
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
li x10, 2415919034
c.sd x15, 8(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x20, x15, -967
or x13, x15, x20
rem x19, x18, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x18, x17, x14
fence.i
fmv.d.x f13, x19
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 10
fclass.d x17, f18
csrrs x13, fflags, x0
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x18, -325
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
fence.i
fence.i
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 15(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x17
sltu x20, x16, x13
fmadd.s f13, f20, f17, f19, rne
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919071
c.sw x13, 8(x9)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 2(x9)
fmin.d f16, f20, f20
csrrs x16, fflags, x0
li x17, -9223372036854775799
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x16, mcause, x17
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x15, x19, x15
fmin.s f19, f19, f13
csrrs x20, fflags, x0
slli x17, x18, 37
c.add x20, x16
fence irw, or
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x13
addiw x19, x13, -1604
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f19, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.s f13, f14, f17, rmm
csrrs x18, fflags, x0
csrrwi x18, dpc, 25
c.addiw x15, -20
remuw x19, x15, x15
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, -14
rem x19, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2474512905011511297 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1216884420994795852 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f18, f20, f17
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x20
fsub.d f18, f14, f15, rtz
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x15
fleq.s x16, f19, f14
csrrs x15, fflags, x0
slliw x17, x19, 27
fmv.x.d x13, f16
csrrs x14, fflags, x0
fence.i
fcvt.s.w f16, x19, rdn
csrrs x18, fflags, x0
sltiu x18, x17, 1439
fcvt.l.d x17, f14, dyn
csrrs x17, fflags, x0
c.ebreak
fsub.d f19, f14, f16, rdn
csrrs x19, fflags, x0
fsgnjx.d f16, f18, f18
csrrs x16, fflags, x0
csrrwi x14, dpc, 5
xor x14, x17, x14
fmsub.d f13, f16, f18, f18, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fmv.x.w x19, f15
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, rne
csrrs x14, fflags, x0
fcvt.d.s f14, f20
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rne
csrrs x14, fflags, x0
remu x15, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f15, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x19, x14, x14
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 8(x11)
csrrs x19, fflags, x0
li x2, 2415919066
c.lwsp x20, 4(sp)
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 6(x8)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x17, f20, f18
csrrs x19, fflags, x0
fround.d f20, f20, dyn
csrrs x19, fflags, x0
sraiw x15, x19, 5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup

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
