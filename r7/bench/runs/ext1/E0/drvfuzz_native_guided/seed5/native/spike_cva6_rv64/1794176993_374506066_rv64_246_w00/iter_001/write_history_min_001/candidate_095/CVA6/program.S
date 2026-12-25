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
li x13, 0xe782fc3287c958a2
li x14, 0xe0925a850b203bf2
li x15, 0xc4fb1664185d4c27
li x16, 0xf764e709edc0cb92
li x17, 0x68628f3fb816c69e
li x18, 0x80839ef9f2598db6
li x19, 0xdac1cd1774ca7c2c
li x20, 0x7db6c2e6a68fd2f2
li x8, 0x5e450ee44ebc28e9
fmv.d.x f13, x8
li x8, 0xbe471b59051647b9
fmv.d.x f14, x8
li x8, 0xeff48d88e5264a55
fmv.d.x f15, x8
li x8, 0x5931c667e1693695
fmv.d.x f16, x8
li x8, 0xbded5329822f338c
fmv.d.x f17, x8
li x8, 0xe5f965d5247a7a36
fmv.d.x f18, x8
li x8, 0x75da79c385757f3f
fmv.d.x f19, x8
li x8, 0xf3710552c192c941
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa20365a91e5c0174
sd x10, 0(x9)
li x10, 0x467a20671addfe38
sd x10, 8(x9)
li x10, 0x7c237824e9b9fede
sd x10, 16(x9)
li x10, 0x9c89c3f6cdff230d
sd x10, 24(x9)
li x10, 0xab8d6ca783e62acc
sd x10, 32(x9)
li x10, 0xb6827da027cac6f0
sd x10, 40(x9)
li x10, 0xefeccf4188b756e
sd x10, 48(x9)
li x10, 0x3b0674bc43ea51af
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fclass.s x18, f15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
fsgnjn.d f14, f13, f13
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x19
remw x13, x18, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, dyn
csrrs x14, fflags, x0
fcvt.w.d x16, f16, dyn
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x18, x17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.s x20, f15, rne
csrrs x20, fflags, x0
li x12, 2415919038
fsd f20, 8(x12)
csrrs x16, fflags, x0
c.subw x13, x14
csrrci x13, cycle, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
csrrs x13, fflags, x0
fence.i
remuw x16, x16, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x15, x14, -469
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x10)
fence w, irw
fence.i
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x15
fence.i
fence.i
fmv.x.w x16, f19
csrrs x14, fflags, x0
fmul.s f17, f16, f14, dyn
csrrs x16, fflags, x0
srliw x18, x20, 8
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x13
addiw x20, x15, 1490
fsgnjn.d f15, f20, f20
csrrs x18, fflags, x0
fence.i
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x19
c.slli x18, 6
csrrwi x18, fcsr, 0
fdiv.s f15, f20, f19, rdn
csrrs x18, fflags, x0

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
