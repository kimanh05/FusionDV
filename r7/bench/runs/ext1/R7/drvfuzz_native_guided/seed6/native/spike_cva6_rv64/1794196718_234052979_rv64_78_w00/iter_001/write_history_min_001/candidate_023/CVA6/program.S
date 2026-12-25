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
li x13, 0x243ec6c27e9644d2
li x14, 0x2e6f552f71e917a0
li x15, 0xfdd1538bf6d41396
li x16, 0x98e5eed240afc1a6
li x17, 0x2fad26f597bdc333
li x18, 0xd7753f222dfab177
li x19, 0xde317b1ab2bef413
li x20, 0xfc75fbc6375f2370
li x8, 0x517819b6a2fada76
fmv.d.x f13, x8
li x8, 0x7499b8a9b161a874
fmv.d.x f14, x8
li x8, 0x559b5707eade4e0b
fmv.d.x f15, x8
li x8, 0x223967ea524f6609
fmv.d.x f16, x8
li x8, 0xa14ef775d4d8dbc
fmv.d.x f17, x8
li x8, 0xbd9c8ca5a7965f7b
fmv.d.x f18, x8
li x8, 0xe95ea311bc683c7
fmv.d.x f19, x8
li x8, 0x8207a1f39c8cfe3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x739b9dfc46f96d92
sd x10, 0(x9)
li x10, 0x123e2f8f8596f777
sd x10, 8(x9)
li x10, 0x86169455eaef2fbf
sd x10, 16(x9)
li x10, 0x6a6b793d29d69610
sd x10, 24(x9)
li x10, 0x3a42cc59f059c812
sd x10, 32(x9)
li x10, 0xa43a93138e52b16c
sd x10, 40(x9)
li x10, 0x14eb816c57775002
sd x10, 48(x9)
li x10, 0x309d5291b140a207
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
remu x14, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f18, rne # Post data-sensitive cleanup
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
