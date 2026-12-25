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
li x13, 0xd0f05f33a7577d40
li x14, 0xb606192513aadf58
li x15, 0x8aa45b10dd633276
li x16, 0x64e32bf29c3ea32
li x17, 0x942ee9f0b6f5ce51
li x18, 0x72abb79741b3841b
li x19, 0xc3b783780a5d45e1
li x20, 0xd78cb85465d0b188
li x8, 0xb3217c2f22ba27a2
fmv.d.x f13, x8
li x8, 0x2ed11b9f22e9f6cc
fmv.d.x f14, x8
li x8, 0x8ce6fb719021a969
fmv.d.x f15, x8
li x8, 0x56ec816c86da156e
fmv.d.x f16, x8
li x8, 0x4cb5ae435d952130
fmv.d.x f17, x8
li x8, 0x3791a26b0f934665
fmv.d.x f18, x8
li x8, 0x1189fbe54e53956f
fmv.d.x f19, x8
li x8, 0x63612c8f2c69a918
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdacd229f4abf65c
sd x10, 0(x9)
li x10, 0xed78703d9fcc381f
sd x10, 8(x9)
li x10, 0x4558435cf6f1b52a
sd x10, 16(x9)
li x10, 0x4194d7a23571dfac
sd x10, 24(x9)
li x10, 0xcf8bb21592855759
sd x10, 32(x9)
li x10, 0x23c428f0f1432a3e
sd x10, 40(x9)
li x10, 0xa779138171b825d8
sd x10, 48(x9)
li x10, 0x299aad09c79e683e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8818330865461179353 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6782512612060593889 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f20, dyn # Post data-sensitive cleanup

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
