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
li x13, 0x1d1b5d5c3524cab2
li x14, 0xfff2012eaf42e96e
li x15, 0x6cfee08415ca821d
li x16, 0x600c526f44afe8df
li x17, 0xfcb0dcf63a4af2b8
li x18, 0xca34cd29677f0082
li x19, 0x4414a07698ef0e3c
li x20, 0x581a832c291d81b7
li x8, 0xf91198623ebc91c2
fmv.d.x f13, x8
li x8, 0xc6aca4df92300fdd
fmv.d.x f14, x8
li x8, 0x675a143a09256e9
fmv.d.x f15, x8
li x8, 0x22b07c90c8ba88e8
fmv.d.x f16, x8
li x8, 0xe3432dc8b94117c8
fmv.d.x f17, x8
li x8, 0x2de452342c55f6c7
fmv.d.x f18, x8
li x8, 0xde9b4c7b3d44108f
fmv.d.x f19, x8
li x8, 0x6f8182a45135469b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb3033afa97b6138b
sd x10, 0(x9)
li x10, 0x7b3c7846a51ed002
sd x10, 8(x9)
li x10, 0x54e1ed0380a1a53e
sd x10, 16(x9)
li x10, 0x4845bdae6cf12f69
sd x10, 24(x9)
li x10, 0x57254c623483dff2
sd x10, 32(x9)
li x10, 0x75d981142ad78f2
sd x10, 40(x9)
li x10, 0x4982dc5b37e9d5a4
sd x10, 48(x9)
li x10, 0xb34bd112d28ef5e8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.s f13, f14, f13, dyn # Post data-sensitive cleanup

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
