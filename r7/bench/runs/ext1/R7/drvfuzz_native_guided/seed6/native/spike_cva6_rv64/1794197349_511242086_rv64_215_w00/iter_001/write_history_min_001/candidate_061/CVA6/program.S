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
li x13, 0xd49603c6bfbd826
li x14, 0xef407d0e679e5c23
li x15, 0x58bb58de95027ce9
li x16, 0xaa97c17fb8800c0
li x17, 0x97f32596bed725b2
li x18, 0x70f47222ff7f2ea
li x19, 0xc76737645f8c6d59
li x20, 0x37c6872490ff98c4
li x8, 0x7566dc36b57582aa
fmv.d.x f13, x8
li x8, 0xfb439855e5751805
fmv.d.x f14, x8
li x8, 0x675d56dffb6bdb68
fmv.d.x f15, x8
li x8, 0x50d941155ddf593b
fmv.d.x f16, x8
li x8, 0x7a5fc1d7f2f15fc7
fmv.d.x f17, x8
li x8, 0x15ecac5c9a722bd
fmv.d.x f18, x8
li x8, 0x2c5dda2ddd0a0c50
fmv.d.x f19, x8
li x8, 0xb33128742f22b1e1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf20ee1ce3ecb1c58
sd x10, 0(x9)
li x10, 0xbafba92606a8818b
sd x10, 8(x9)
li x10, 0x339a9e8b735ecdd4
sd x10, 16(x9)
li x10, 0x8b6522c9ad6db07b
sd x10, 24(x9)
li x10, 0x974eb90bc850e06
sd x10, 32(x9)
li x10, 0xb0401f910a46ef7f
sd x10, 40(x9)
li x10, 0x12705d06f725d5a6
sd x10, 48(x9)
li x10, 0xba4da8d450893685
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 3414568473237042231 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.d x19, f16
csrrs x18, fflags, x0
li x8, 2415919039
fld f13, 15(x8)
csrrs x14, fflags, x0
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x17, 1
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 11(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x20, x13
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 9(x10)
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
csrrs x14, fflags, x0
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f20, f16, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x14
csrrs x18, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x13
divw x17, x14, x20
csrrs x13, fflags, x0
fcvt.d.s f13, f15
csrrs x17, fflags, x0
fence.i
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 14(x12)
li x9, 2415919050
c.sw x13, 12(x9)
srli x17, x19, 33
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x18, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
and x19, x18, x19
csrrs x15, fflags, x0
fmax.d f14, f17, f18
csrrs x16, fflags, x0
fdiv.s f18, f19, f20, rdn
csrrs x15, fflags, x0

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
