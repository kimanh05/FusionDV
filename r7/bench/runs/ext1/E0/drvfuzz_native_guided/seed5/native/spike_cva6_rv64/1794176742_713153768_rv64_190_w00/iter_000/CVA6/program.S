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
li x13, 0xbb796fccbc6a6e81
li x14, 0x868b2533f2118618
li x15, 0x7df067b2a4f5c49c
li x16, 0xdfb93f0ac5534b20
li x17, 0xb24d112e2f861f28
li x18, 0x852c5af852079604
li x19, 0x6b2b0727c7749368
li x20, 0xbe646cf99ddecc5f
li x8, 0x8b6f0b948c1009a1
fmv.d.x f13, x8
li x8, 0xa6c3def5e42ac51c
fmv.d.x f14, x8
li x8, 0xb2011bcc683a64ff
fmv.d.x f15, x8
li x8, 0x9df1b21e66606d65
fmv.d.x f16, x8
li x8, 0x69234d9cc7fe5074
fmv.d.x f17, x8
li x8, 0xf8175c702b75778c
fmv.d.x f18, x8
li x8, 0x7f7671e6d267dc46
fmv.d.x f19, x8
li x8, 0x5deecd9777f65579
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x763e1fd288dac69f
sd x10, 0(x9)
li x10, 0xfefd85ab313d9e5e
sd x10, 8(x9)
li x10, 0x79f0e6a6f526577
sd x10, 16(x9)
li x10, 0x8cf426ff3a493e1
sd x10, 24(x9)
li x10, 0xe0f8f92ae7310c1a
sd x10, 32(x9)
li x10, 0xe1d8d580ae99876d
sd x10, 40(x9)
li x10, 0xc9b7b0391df67dee
sd x10, 48(x9)
li x10, 0xae1e457e0ea01640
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x15, x19, x15
c.or x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.d x18, f19, rdn
csrrs x17, fflags, x0
fround.d f20, f20, rne
csrrs x16, fflags, x0
li x2, 2415919059
c.sdsp x20, 8(sp)
fli.d f17, 1.0
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 41
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x8)
fnmsub.s f19, f17, f13, f15, rtz
csrrs x16, fflags, x0
fli.d f19, 8.0
csrrs x18, fflags, x0
fence.i
fence.i
remw x17, x18, x19
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x20, f19, f19
csrrs x15, fflags, x0
c.add x19, x15
li x11, 2415919068
c.sw x14, 0(x11)
remw x16, x15, x15
li x10, 2415919052
c.sw x15, 8(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3582071772665293173 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -589976908485602570 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x16, x20, -636
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919063
fld f19, 13(x10)
csrrs x16, fflags, x0
fcvt.l.s x18, f15, dyn
csrrs x18, fflags, x0
li x12, 2415919039
sd x15, 10(x12)
fmsub.d f19, f20, f16, f15, rdn
csrrs x19, fflags, x0
remuw x18, x17, x16
fmsub.s f15, f19, f20, f20, dyn
csrrs x15, fflags, x0
fsgnjn.d f19, f15, f15
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 13(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x20
rem x16, x15, x14
fmadd.d f20, f19, f19, f17, rtz
csrrs x15, fflags, x0
mul x19, x18, x17
fltq.s x18, f20, f19
csrrs x17, fflags, x0
c.add x16, x13
fmv.d.x f16, x17
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919071
lw x14, 11(x10)
fnmsub.d f17, f19, f16, f16, rdn
csrrs x13, fflags, x0
froundnx.d f14, f15, rdn
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919062
lhu x17, 16(x8)
froundnx.d f14, f15, rup
csrrs x18, fflags, x0
fence.i
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 5(x11)
csrrs x18, fflags, x0
fence.i
mulhu x15, x13, x20
div x20, x17, x13
li x12, 2415919066
lw x20, 7(x12)
fcvt.l.s x14, f17, dyn
csrrs x17, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 14(x9)
fsgnjx.s f18, f17, f14
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 29
c.li x20, 5
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fle.s x17, f20, f13
csrrs x20, fflags, x0
fence.i
fcvt.s.wu f20, x20, rne
csrrs x16, fflags, x0
li x10, 2415919041
sd x19, 16(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x19, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f20, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x20
c.addw x14, x15
fmaxm.s f19, f14, f16
csrrs x15, fflags, x0
li x9, 2415919049
lh x20, 6(x9)
fcvt.d.wu f16, x16
csrrs x14, fflags, x0
sltiu x14, x18, -347
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x13, x13
srlw x15, x19, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x14, x14, 585
fsgnj.s f17, f13, f15
csrrs x14, fflags, x0
fli.d f14, 32768.0
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x15, x16, x13
li x20, 82
csrrc x13, fcsr, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access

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
