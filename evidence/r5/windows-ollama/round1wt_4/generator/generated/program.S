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
li x13, 0x787d4ed596a11a32
li x14, 0x9514d8bb96c7bea2
li x15, 0x32bd3e5df7b6d3cb
li x16, 0x5f30726b780320ed
li x17, 0x4e6283bd995436ae
li x18, 0xd333fa48894a716c
li x19, 0x5cac7df625b6ecf6
li x20, 0x274be7daaafd8180
li x8, 0x9d35d1a0a2e3f829
fmv.d.x f13, x8
li x8, 0x92aeb8c421275f4d
fmv.d.x f14, x8
li x8, 0x5930f528ef586d75
fmv.d.x f15, x8
li x8, 0xdfa7b112fee37c72
fmv.d.x f16, x8
li x8, 0x803527068bbf0c13
fmv.d.x f17, x8
li x8, 0xbb4e722560b84513
fmv.d.x f18, x8
li x8, 0xadf32341ec13a2db
fmv.d.x f19, x8
li x8, 0x2de4fe0f4a72ae4f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xadc9c4326e63342
sd x10, 0(x9)
li x10, 0xfaf2ff970049cb08
sd x10, 8(x9)
li x10, 0x77e7105efca9ca14
sd x10, 16(x9)
li x10, 0x388c7152b140c203
sd x10, 24(x9)
li x10, 0xee21d1f16e688317
sd x10, 32(x9)
li x10, 0xb6f981b5f5e8e3c2
sd x10, 40(x9)
li x10, 0x1c75b240c720a626
sd x10, 48(x9)
li x10, 0xd122b07ee4fd54aa
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.wu.s x20, f20, rne
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rdn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rdn
csrrs x20, fflags, x0
fcvt.d.w f19, x20
csrrs x15, fflags, x0
fcvt.d.lu f18, x19, rne
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, rdn
csrrs x19, fflags, x0
fcvt.s.w f16, x19, dyn
csrrs x14, fflags, x0
fcvt.l.s x17, f16, rdn
csrrs x17, fflags, x0
fcvt.wu.s x15, f14, rmm
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, rup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f16, x19, dyn
csrrs x20, fflags, x0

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
