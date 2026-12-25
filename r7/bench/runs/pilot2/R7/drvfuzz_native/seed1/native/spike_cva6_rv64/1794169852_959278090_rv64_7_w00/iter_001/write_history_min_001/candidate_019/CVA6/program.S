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
li x13, 0xf1fa322d2e40ec4c
li x14, 0xccbbbe43a6bd36fb
li x15, 0xd340e2df4a997357
li x16, 0x97af83fe96754733
li x17, 0xccc95abf61a084aa
li x18, 0x9c7c66710fce0fd5
li x19, 0x7cf728ef3042bb47
li x20, 0x4a687f2ade1709c2
li x8, 0x46f9fdcfe4d50333
fmv.d.x f13, x8
li x8, 0xc7771125d779b6ca
fmv.d.x f14, x8
li x8, 0x5c074393c46a4c75
fmv.d.x f15, x8
li x8, 0xde5b815d4b1b2aa1
fmv.d.x f16, x8
li x8, 0xd57067419ebe45a9
fmv.d.x f17, x8
li x8, 0xd7c02f0a4d248949
fmv.d.x f18, x8
li x8, 0x35c2b6c61c9528cf
fmv.d.x f19, x8
li x8, 0xdfc8335f297382cc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95e365d3b0bb54ba
sd x10, 0(x9)
li x10, 0xf715e4abce20b928
sd x10, 8(x9)
li x10, 0x7ae923788d8af1d4
sd x10, 16(x9)
li x10, 0xcb7ff29ee71a642e
sd x10, 24(x9)
li x10, 0x152da875bceb4256
sd x10, 32(x9)
li x10, 0xc93b4ac0595617da
sd x10, 40(x9)
li x10, 0x59cf5ba33b69dfd8
sd x10, 48(x9)
li x10, 0x63543880d3008ef4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6996633804866042028 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3873541301099750190 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f19, dyn # Post data-sensitive cleanup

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
