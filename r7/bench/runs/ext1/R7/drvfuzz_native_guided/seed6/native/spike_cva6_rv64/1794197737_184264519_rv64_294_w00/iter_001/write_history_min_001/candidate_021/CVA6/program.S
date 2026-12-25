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
li x13, 0xbaad8d0f65354a6
li x14, 0xa68d192fb08daaac
li x15, 0xf33a32b7a612abc1
li x16, 0x321460287c0fb12
li x17, 0x3fd620e0726922fb
li x18, 0x465ce33965ce84c1
li x19, 0x31ef1e4ccfb5f5e2
li x20, 0xb739a923ea010a5d
li x8, 0x96f4fd33e686f7f8
fmv.d.x f13, x8
li x8, 0x12cca0ec160558b2
fmv.d.x f14, x8
li x8, 0xb873f4bd5cf3233a
fmv.d.x f15, x8
li x8, 0x4ce83d8aa0760662
fmv.d.x f16, x8
li x8, 0x19a9c740afb1b32b
fmv.d.x f17, x8
li x8, 0xcd807a0ca3798d68
fmv.d.x f18, x8
li x8, 0x8969373a229d34a7
fmv.d.x f19, x8
li x8, 0xc8f6e011cd281982
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ce9db7ebcaf37b5
sd x10, 0(x9)
li x10, 0x27060f508e6676c5
sd x10, 8(x9)
li x10, 0xf16878d7dd96fcc0
sd x10, 16(x9)
li x10, 0x2351f752b4e37cb3
sd x10, 24(x9)
li x10, 0x3026e17af67cc3c
sd x10, 32(x9)
li x10, 0x112f99d8aa650c04
sd x10, 40(x9)
li x10, 0xf64da8e8bc88d58e
sd x10, 48(x9)
li x10, 0x9c5c59027c7bf5ec
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.s f15, f19, f18, dyn # Post data-sensitive cleanup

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
