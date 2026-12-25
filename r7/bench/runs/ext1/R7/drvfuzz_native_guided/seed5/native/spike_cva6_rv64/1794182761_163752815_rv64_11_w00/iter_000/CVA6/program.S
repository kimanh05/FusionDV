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
li x13, 0x1ec007bd67101bb9
li x14, 0x295fce866ca0dd4a
li x15, 0x53d332d3f9cbd9a7
li x16, 0x6ff24eb880d44c9f
li x17, 0x1598d6fb7d086019
li x18, 0xc5ee1981bf389663
li x19, 0x46dd73cf5f29e9dc
li x20, 0x884b9a9ca0a37e70
li x8, 0x2d18b18703278d06
fmv.d.x f13, x8
li x8, 0xf020e508c4aae29d
fmv.d.x f14, x8
li x8, 0xb0b93034f326dadb
fmv.d.x f15, x8
li x8, 0x23b9eee71729fb20
fmv.d.x f16, x8
li x8, 0xe158c02559632753
fmv.d.x f17, x8
li x8, 0x5d6c77f94b112bc5
fmv.d.x f18, x8
li x8, 0xac89dca02da5b5f8
fmv.d.x f19, x8
li x8, 0x8761521bdee08f8a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd46f3c975c590bdf
sd x10, 0(x9)
li x10, 0xfd39cdb0a980643b
sd x10, 8(x9)
li x10, 0x5964c4402138d487
sd x10, 16(x9)
li x10, 0x2e880333e74d4f03
sd x10, 24(x9)
li x10, 0x502ef28d888e97d3
sd x10, 32(x9)
li x10, 0xf9777c55f6e46d33
sd x10, 40(x9)
li x10, 0xd7aab056520cb84c
sd x10, 48(x9)
li x10, 0x2af53546708c73ff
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
fcvt.d.w f14, x19
csrrs x20, fflags, x0
divuw x20, x18, x16
fmsub.d f20, f20, f20, f16, dyn
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 0(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 1
fence.i
mulh x17, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
ori x20, x18, -322
divu x13, x20, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
divuw x14, x20, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
fence iw, ior
fmaxm.s f14, f19, f19
csrrs x15, fflags, x0
csrrwi x18, dcsr, 12
c.mv x19, x16
c.addi x19, -9
remu x16, x17, x15
fence.i
fcvt.s.lu f19, x13, rne
csrrs x14, fflags, x0
sltu x16, x19, x18
fnmadd.d f16, f18, f17, f17, rdn
csrrs x14, fflags, x0
fsgnj.d f20, f19, f17
csrrs x16, fflags, x0
fsgnjx.s f17, f18, f19
csrrs x18, fflags, x0
froundnx.d f20, f15, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x20, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x18, x14, x17
sllw x15, x13, x13
fnmsub.s f20, f18, f17, f15, rmm
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x13, x18, x16
fcvt.d.wu f17, x15
csrrs x16, fflags, x0
li x11, 2415919070
lwu x14, 5(x11)
li x10, 2415919047
sb x15, 3(x10)
fsgnjn.d f14, f15, f13
csrrs x16, fflags, x0
lui x16, 147456
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x16, -1609
c.sub x15, x15
fround.s f16, f13, dyn
csrrs x13, fflags, x0
rem x15, x17, x17
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 5(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x17, x13
fli.s f17, 0.25
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x20, x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x15, x18
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1764796238 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1308074533 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.d f14, f16, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x20
fsgnj.s f18, f20, f19
csrrs x16, fflags, x0
fadd.d f13, f17, f15, rmm
csrrs x16, fflags, x0
fmin.d f14, f19, f19
csrrs x15, fflags, x0
slli x20, x13, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x14, x15
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x14, -1221
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
fence.i
fence.i
c.lui x13, 0xffff6
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 44
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 4(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
mulw x17, x18, x17
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x18
fnmsub.d f15, f14, f13, f18, rne
csrrs x18, fflags, x0
fleq.s x15, f13, f15
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fnmsub.s f17, f16, f19, f16, dyn
csrrs x17, fflags, x0
c.li x16, 4
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
fleq.s x20, f20, f13
csrrs x20, fflags, x0
fadd.s f16, f15, f16, rne
csrrs x18, fflags, x0
froundnx.d f16, f14, rne
csrrs x19, fflags, x0
sra x18, x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
c.sub x15, x14
fence.i
fcvt.d.s f18, f15
csrrs x18, fflags, x0
fcvt.w.s x17, f20, rup
csrrs x15, fflags, x0
fmul.s f14, f16, f16, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4220879061335094034 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup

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
