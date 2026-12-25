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
li x13, 0x3477b63774abdfac
li x14, 0x6f6fd038dd15b7f1
li x15, 0xb09a3aa3adb63c48
li x16, 0x377db3e1994d9936
li x17, 0xefda9b4462bf91ed
li x18, 0xab39ac6f99214dec
li x19, 0xaf45f92296201e52
li x20, 0x727b84522a203120
li x8, 0xa5687044e13a00af
fmv.d.x f13, x8
li x8, 0x5a98902857c63891
fmv.d.x f14, x8
li x8, 0xdac6afa4bbad1f8b
fmv.d.x f15, x8
li x8, 0xbd56912e37340a75
fmv.d.x f16, x8
li x8, 0x247a6159606193f9
fmv.d.x f17, x8
li x8, 0xc1c771ed2485451d
fmv.d.x f18, x8
li x8, 0xf6ab12e80c5182b
fmv.d.x f19, x8
li x8, 0x37f318bc61856725
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6b81976ff7f7d73d
sd x10, 0(x9)
li x10, 0xfabe3953ef64e66f
sd x10, 8(x9)
li x10, 0xacdd8d66eed91fc1
sd x10, 16(x9)
li x10, 0xec900f77f60329ee
sd x10, 24(x9)
li x10, 0xe9eeecb60e1f4c3
sd x10, 32(x9)
li x10, 0x84b0bd1ba9c4969a
sd x10, 40(x9)
li x10, 0xb54615ea2d16f2bc
sd x10, 48(x9)
li x10, 0xb301efb7d85c4726
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f15, f19, rtz
csrrs x13, fflags, x0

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
