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
li x13, 0x64c3e9562ae78181
li x14, 0xa0817a0f6c9db6fd
li x15, 0x95ae8989856ef5f6
li x16, 0xa34d4459f1edb65b
li x17, 0x1e3493a2119c4bf7
li x18, 0x976af03116cfa525
li x19, 0xe58843c333cd77e4
li x20, 0x26faf90f8e9dca33
li x8, 0x8f8046a943d95f0d
fmv.d.x f13, x8
li x8, 0xc9542c29d8981d15
fmv.d.x f14, x8
li x8, 0x4b508ebda69cdc7
fmv.d.x f15, x8
li x8, 0x92c89ce39f99583f
fmv.d.x f16, x8
li x8, 0xa20183b1471ffcee
fmv.d.x f17, x8
li x8, 0xb9606262408bbe76
fmv.d.x f18, x8
li x8, 0xe169d5ae5a4ac774
fmv.d.x f19, x8
li x8, 0xf1e358ae9f9ca399
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8cfc7c0674998b76
sd x10, 0(x9)
li x10, 0x5d5a84c83c0e55f3
sd x10, 8(x9)
li x10, 0xfa7899af87b976bd
sd x10, 16(x9)
li x10, 0xb683d08b49ec34e2
sd x10, 24(x9)
li x10, 0xa9b96eaafe1e2c1
sd x10, 32(x9)
li x10, 0xbad9bd772b806b33
sd x10, 40(x9)
li x10, 0x27f3442704c4036e
sd x10, 48(x9)
li x10, 0x6f4bc5a0008077cc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.s f15, f16, f20, dyn # Post data-sensitive cleanup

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
