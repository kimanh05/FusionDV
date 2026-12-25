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
li x13, 0x5bb7395bfe45ccb3
li x14, 0x876eca6bf2a55b25
li x15, 0xe7f23ed6e4ec973
li x16, 0xa10e5a26c1842723
li x17, 0x6c3e789473aae526
li x18, 0x5a91df6dfd1764e2
li x19, 0x9af0c780dcd9ab03
li x20, 0xaae8a9a519f932c3
li x8, 0xf0fdc2de7243571d
fmv.d.x f13, x8
li x8, 0xd010ed158d37a46e
fmv.d.x f14, x8
li x8, 0x1996a68488a5e016
fmv.d.x f15, x8
li x8, 0xfb07260dd1cb8e4b
fmv.d.x f16, x8
li x8, 0x64741c768c6c35a0
fmv.d.x f17, x8
li x8, 0x62ee480ad32488a4
fmv.d.x f18, x8
li x8, 0xee6e6ee1b275c7a9
fmv.d.x f19, x8
li x8, 0x7943241ae108eb84
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe88dd3f5799e18f1
sd x10, 0(x9)
li x10, 0x8a72187d20b8c2b6
sd x10, 8(x9)
li x10, 0x51e8073e07e63091
sd x10, 16(x9)
li x10, 0xf22480f87998e0f7
sd x10, 24(x9)
li x10, 0xf037bd825590a343
sd x10, 32(x9)
li x10, 0xcada97e0b781afc9
sd x10, 40(x9)
li x10, 0xb06cc23795a00d56
sd x10, 48(x9)
li x10, 0xfcfec3a6aa5b4150
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.d f15, f16, f19, dyn
csrrs x15, fflags, x0
fdiv.s f14, f15, f17, rdn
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
