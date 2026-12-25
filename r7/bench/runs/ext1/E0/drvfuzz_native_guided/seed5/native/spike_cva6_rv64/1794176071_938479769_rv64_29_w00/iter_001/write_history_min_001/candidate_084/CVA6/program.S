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
li x13, 0x2e515c43ee41ecd8
li x14, 0xd42bf29f2cc14253
li x15, 0x3b9f69752135b010
li x16, 0x54bbc8db95897b0
li x17, 0xe4d428b485a045ee
li x18, 0x7568edb28fb878aa
li x19, 0x25a2fb13e18bd006
li x20, 0x9c02b703b5db2806
li x8, 0x73538055d4f7eba7
fmv.d.x f13, x8
li x8, 0xc8c1b43fe644aaa9
fmv.d.x f14, x8
li x8, 0xd3a79c8e7e340f47
fmv.d.x f15, x8
li x8, 0x9347e9e731a8f067
fmv.d.x f16, x8
li x8, 0xdcbb415860b7e5fc
fmv.d.x f17, x8
li x8, 0x72fc4610bb83c212
fmv.d.x f18, x8
li x8, 0x9b5abc76aeab0e5c
fmv.d.x f19, x8
li x8, 0x12ab9a7b1afd06c3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x130635b6665a1b40
sd x10, 0(x9)
li x10, 0xf174fcf2c49f4969
sd x10, 8(x9)
li x10, 0xd4c861a89ad36a1b
sd x10, 16(x9)
li x10, 0x1bed15f80077674c
sd x10, 24(x9)
li x10, 0xf364555533c9a0c2
sd x10, 32(x9)
li x10, 0x6dadb2625711e13d
sd x10, 40(x9)
li x10, 0x1c547a65f5bd8433
sd x10, 48(x9)
li x10, 0x9bc5d2e0d907f3de
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, dyn # Post data-sensitive cleanup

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
