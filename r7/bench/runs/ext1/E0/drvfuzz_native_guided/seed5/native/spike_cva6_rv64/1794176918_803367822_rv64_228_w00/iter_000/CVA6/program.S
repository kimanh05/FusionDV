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
li x13, 0xbaac32088763e5c
li x14, 0xc9b40c17e29c93be
li x15, 0x79ea9647bfa2f5e
li x16, 0x2b8ab17a63d022ae
li x17, 0x54079a2b268ff31f
li x18, 0x6b80d917a84cdd12
li x19, 0x9bbcc8d9b52f35c4
li x20, 0x5edadadf025337c3
li x8, 0x78ebadfdbea05708
fmv.d.x f13, x8
li x8, 0xa07f231f28e9dac5
fmv.d.x f14, x8
li x8, 0x25e8cf83d897b344
fmv.d.x f15, x8
li x8, 0x92f6dd28522f29b9
fmv.d.x f16, x8
li x8, 0x9ac4b5bd86e2fe51
fmv.d.x f17, x8
li x8, 0xa466b768a33b56e8
fmv.d.x f18, x8
li x8, 0xb8f88db71d0e7521
fmv.d.x f19, x8
li x8, 0x41cc587e541241bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x845172edbb30297d
sd x10, 0(x9)
li x10, 0x84f5269d7cd27652
sd x10, 8(x9)
li x10, 0xf540144769fd64c2
sd x10, 16(x9)
li x10, 0x487ddd0e299137fd
sd x10, 24(x9)
li x10, 0xca165932c3e13a51
sd x10, 32(x9)
li x10, 0x97c83ebccccf8cef
sd x10, 40(x9)
li x10, 0xe36350a59dad75af
sd x10, 48(x9)
li x10, 0x731aa5fdf7a67472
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
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 5(x11)
fence.i
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x13
fleq.d x17, f14, f13
csrrs x18, fflags, x0
sub x17, x16, x16
slti x14, x16, 617
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x18, x18, x15
fminm.s f13, f20, f17
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
xor x17, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 550633578 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2749166621 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fminm.s f13, f17, f13
csrrs x18, fflags, x0
fmaxm.d f18, f14, f19
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x20
sub x18, x14, x16
li x12, 2415919045
lbu x17, 15(x12)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x17
c.ebreak
li x8, 2415919052
lwu x14, 16(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f20, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x19, fcsr, 22
divw x15, x16, x13
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x17
fcvt.l.d x18, f14, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.s f20, f19, rdn
csrrs x16, fflags, x0
fsgnjn.d f18, f18, f13
csrrs x18, fflags, x0
mulh x15, x19, x13
fence.i
c.addiw x14, 12
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x19, x16, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fcvt.wu.d x15, f19, dyn
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, 0
fcvt.w.d x13, f15, rup
csrrs x18, fflags, x0
fmsub.s f16, f20, f19, f19, rdn
csrrs x17, fflags, x0
li x8, 2415919069
sd x15, 3(x8)
fltq.s x13, f13, f20
csrrs x15, fflags, x0
fadd.s f19, f19, f19, rdn
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -32
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x18, x15
fcvt.d.l f18, x15, rne
csrrs x19, fflags, x0
li x8, 2415919041
fsw f18, 12(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
mulhsu x14, x16, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x17, x19
add x20, x20, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rtz
csrrs x15, fflags, x0
fcvt.lu.s x13, f14, rmm
csrrs x20, fflags, x0
fmul.d f20, f13, f16, dyn
csrrs x13, fflags, x0
fence.i
lui x18, 434176
fdiv.s f20, f20, f19, dyn
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, rdn
csrrs x17, fflags, x0
fence.i
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x14, x20
fsqrt.s f14, f14, rne
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x19, -993
fsgnjx.d f13, f16, f17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x19, f14, rtz
csrrs x15, fflags, x0
fcvt.d.w f18, x15
csrrs x18, fflags, x0
fdiv.s f13, f20, f16, dyn
csrrs x19, fflags, x0
mul x17, x18, x16
fminm.s f18, f13, f17
csrrs x15, fflags, x0
remu x19, x15, x16
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
fcvt.s.w f14, x15, rne
csrrs x17, fflags, x0
c.slli x14, 4
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x20
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -7973422618929124730
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch0, x13
c.xor x14, x15
fnmsub.d f16, f15, f19, f20, rup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x15
li x13, -9223372036854775808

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
