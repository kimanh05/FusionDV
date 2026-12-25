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
li x13, 0x39c944eb0981c1a0
li x14, 0x283c48cdddafdbfd
li x15, 0x798d702fda41b8c7
li x16, 0xed8f3b372d81b732
li x17, 0xf9b4bc59809cd505
li x18, 0xd6679aa8503d8216
li x19, 0x261e4b35c61247f1
li x20, 0x8be0032699291b06
li x8, 0x4e97afe700fb01f0
fmv.d.x f13, x8
li x8, 0x2888d5e90f9d0b24
fmv.d.x f14, x8
li x8, 0x96d26bb38e02731b
fmv.d.x f15, x8
li x8, 0x687a8e3ae43196ac
fmv.d.x f16, x8
li x8, 0xf45e5af5375fddbc
fmv.d.x f17, x8
li x8, 0x3ee772f29896e8be
fmv.d.x f18, x8
li x8, 0x2815f676acc6039c
fmv.d.x f19, x8
li x8, 0xdcc966a931f3be0a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1dc4a0236413ca67
sd x10, 0(x9)
li x10, 0xb7053493de9ab335
sd x10, 8(x9)
li x10, 0x1c320593a9f3a328
sd x10, 16(x9)
li x10, 0x8328cf1358f2f207
sd x10, 24(x9)
li x10, 0xdfc53ffdc177ce16
sd x10, 32(x9)
li x10, 0xfb8f402e2b187438
sd x10, 40(x9)
li x10, 0x5b5a3503386cd91
sd x10, 48(x9)
li x10, 0x4699e545a5cc2cb8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 79690454 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3543605075 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f19, dyn # Post data-sensitive cleanup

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
