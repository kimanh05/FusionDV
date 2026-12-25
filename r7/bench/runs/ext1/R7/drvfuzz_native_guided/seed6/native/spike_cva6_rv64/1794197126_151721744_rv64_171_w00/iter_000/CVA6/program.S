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
li x13, 0x6d196630de57044c
li x14, 0x60ed6719c5af863f
li x15, 0x8213c004770d15b
li x16, 0xb254db8ba1bcb5aa
li x17, 0x9f6d93fb727ae83
li x18, 0x6d5e93c107776d4d
li x19, 0xd6e3b4b1a984f25a
li x20, 0x4e41e0cf7106447e
li x8, 0xbef11061625fcbde
fmv.d.x f13, x8
li x8, 0xaeb55de33ddea451
fmv.d.x f14, x8
li x8, 0xa661a93d0fc4bb44
fmv.d.x f15, x8
li x8, 0x811fc18bb9c3c01d
fmv.d.x f16, x8
li x8, 0x240d44175c5b5b86
fmv.d.x f17, x8
li x8, 0x13fa902d40d7f005
fmv.d.x f18, x8
li x8, 0x9d307865cf1bd560
fmv.d.x f19, x8
li x8, 0xe4ed5281c7c6d886
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x81a2389c0dfc646a
sd x10, 0(x9)
li x10, 0xcfa1c5d143d8ca9e
sd x10, 8(x9)
li x10, 0xac21af2005404ea
sd x10, 16(x9)
li x10, 0x432b4599b638be24
sd x10, 24(x9)
li x10, 0x962759f3e524560
sd x10, 32(x9)
li x10, 0x49ea7fc9e6a90f4e
sd x10, 40(x9)
li x10, 0x18b2c66553497d43
sd x10, 48(x9)
li x10, 0x66900c8ef579e6f7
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x20
fence.i
li x12, 2415919050
fsw f17, 3(x12)
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x19, fflags, x0
fcvt.lu.s x17, f18, rne
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x11)
fsgnjx.d f18, f20, f15
csrrs x15, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x17
fle.s x16, f17, f19
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.w.x f17, x20
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x13, -875
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.s f19, f20, rtz
csrrs x15, fflags, x0
li x12, 2415919062
sd x17, 9(x12)
fadd.d f13, f16, f19, rne
csrrs x15, fflags, x0
c.lui x15, 0xd
divu x15, x13, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x14, 14
fminm.d f19, f15, f17
csrrs x14, fflags, x0
srli x15, x18, 5
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 17
fence.i
divuw x19, x18, x15
li x14, 1676454835249044782
csrrc x16, mtval, x14
li x12, 2415919057
c.ld x14, 8(x12)
fence or, irw
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 5(x10)
csrrs x16, fflags, x0
fminm.d f19, f13, f14
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x19, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f16, f19, f16
csrrs x20, fflags, x0
xori x14, x16, 1087
c.slli x17, 3
fence.i
sllw x19, x19, x18
fmaxm.d f20, f16, f17
csrrs x14, fflags, x0
fence.i
fcvt.w.d x14, f17, rdn
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x15
mulh x16, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f14, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919062
fsd f15, 16(x12)
csrrs x20, fflags, x0
fdiv.s f17, f17, f20, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f20, f15, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f18, min
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5054363419989694184 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919035
sd x13, 13(x12)
fence.i
csrrsi x15, fflags, 20
fcvt.w.s x14, f19, rup
csrrs x16, fflags, x0
sllw x19, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x15, 61
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x14, x13
li x12, 2415919044
c.lw x15, 16(x12)
fsgnjn.d f17, f19, f19
csrrs x17, fflags, x0
c.lui x17, 0xf
fsgnj.d f14, f13, f18
csrrs x18, fflags, x0
fmv.x.d x13, f14
csrrs x15, fflags, x0
li x10, 2415919070
lhu x16, 13(x10)
c.lui x13, 0x11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, rtz
csrrs x17, fflags, x0
csrrci x15, dcsr, 4
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x19, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 26
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fleq.s x20, f15, f16
csrrs x14, fflags, x0
li x2, 2415919046
c.ldsp x13, 0(sp)
sltiu x13, x17, -125
fmaxm.d f17, f18, f20
csrrs x18, fflags, x0
fclass.s x17, f14
csrrs x16, fflags, x0
fence.i
divu x19, x16, x16
li x17, -9223372036854775808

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
