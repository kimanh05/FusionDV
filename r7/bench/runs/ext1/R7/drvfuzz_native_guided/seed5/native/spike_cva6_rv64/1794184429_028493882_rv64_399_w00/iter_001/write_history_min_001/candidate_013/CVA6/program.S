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
li x13, 0xcf92c1da5f4776b6
li x14, 0x41c5d5bdc2c1738d
li x15, 0xbce175c2e54034c8
li x16, 0x175efcf90388428a
li x17, 0x606240b68f2d42b8
li x18, 0xd2cae0f33c07e965
li x19, 0x66d8c7a8191cc90a
li x20, 0x198e6fa0f06b4b14
li x8, 0x42093dcf8eeab3c9
fmv.d.x f13, x8
li x8, 0xd0558149724e3aa2
fmv.d.x f14, x8
li x8, 0xf795747ae6d32c5b
fmv.d.x f15, x8
li x8, 0x116cc606c81ca48d
fmv.d.x f16, x8
li x8, 0x5340096e997fefef
fmv.d.x f17, x8
li x8, 0x2e38fc16766534a2
fmv.d.x f18, x8
li x8, 0xa19561d2a39c9d20
fmv.d.x f19, x8
li x8, 0xdf5849ea2630c0cf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7486f7a2a943a8f1
sd x10, 0(x9)
li x10, 0x93b274445c9bb4d7
sd x10, 8(x9)
li x10, 0xeea6e374d38b4ff4
sd x10, 16(x9)
li x10, 0x628a9643c05d102
sd x10, 24(x9)
li x10, 0x9b222e4d76354f7
sd x10, 32(x9)
li x10, 0xb3458a71350e6898
sd x10, 40(x9)
li x10, 0x2c43a7c71707edc
sd x10, 48(x9)
li x10, 0x231bce23ae6616a4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, fflags, x0
fence.i
csrrci x15, cycle, 17
li x2, 2415919064
c.lwsp x16, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
csrrs x16, fflags, x0
fence.i
fsqrt.s f18, f16, rmm
csrrs x14, fflags, x0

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
