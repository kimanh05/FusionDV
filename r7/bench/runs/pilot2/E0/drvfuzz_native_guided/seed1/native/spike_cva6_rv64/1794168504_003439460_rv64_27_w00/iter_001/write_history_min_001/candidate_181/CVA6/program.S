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
li x13, 0xff55a9d1ce30a829
li x14, 0x251ee579d0236e3e
li x15, 0x36f7d85ad0d8948a
li x16, 0xa90984f0269f507b
li x17, 0x8460eefee1113eff
li x18, 0x26cafae53193d4a1
li x19, 0xedc121063e711f11
li x20, 0x5cf0abeb8fa4f2f0
li x8, 0xacdc623e0f7a212b
fmv.d.x f13, x8
li x8, 0x811c733262b4519d
fmv.d.x f14, x8
li x8, 0xaadaa86c03434ef2
fmv.d.x f15, x8
li x8, 0x815309e5e0d253a
fmv.d.x f16, x8
li x8, 0x12ebe842f0f4d53b
fmv.d.x f17, x8
li x8, 0x8f67867c4f48736e
fmv.d.x f18, x8
li x8, 0x37a9cae198090d9
fmv.d.x f19, x8
li x8, 0x26c1395fc6e37f71
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15160264ce268ae
sd x10, 0(x9)
li x10, 0x37fecbfe5e5b3e5c
sd x10, 8(x9)
li x10, 0xc2dbd919ad067804
sd x10, 16(x9)
li x10, 0x4a85b062e62d21f1
sd x10, 24(x9)
li x10, 0x8f667a946a31220e
sd x10, 32(x9)
li x10, 0x3fe5f79d28fb4b3e
sd x10, 40(x9)
li x10, 0xb26f22d632872ebb
sd x10, 48(x9)
li x10, 0x2def3727c7e8903a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f15, f16, dyn # Post data-sensitive cleanup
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
