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
li x13, 0x9b120bac80f47a2e
li x14, 0x9a4775f096b9a381
li x15, 0x5952d1bded1c668b
li x16, 0x4c9c548cbd40e68b
li x17, 0x71f1c6da9a38577
li x18, 0xef97d0e6ac53311c
li x19, 0xa680c07fc93bf8c5
li x20, 0x9be0b1f0bc8969c9
li x8, 0xa9d7fcf265bb8fb4
fmv.d.x f13, x8
li x8, 0x1e5647588d79fb5d
fmv.d.x f14, x8
li x8, 0x8439d77cd6f5b44
fmv.d.x f15, x8
li x8, 0xc5cd1993d449eda3
fmv.d.x f16, x8
li x8, 0x16df6fbc7bb050f0
fmv.d.x f17, x8
li x8, 0x42b64ca0dbd18dcb
fmv.d.x f18, x8
li x8, 0xcd1ee6af35d9a8d2
fmv.d.x f19, x8
li x8, 0x74c80df2131ddf97
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x79fe88b783474e75
sd x10, 0(x9)
li x10, 0xf7b2cf7a11987c08
sd x10, 8(x9)
li x10, 0x9c934752e4038013
sd x10, 16(x9)
li x10, 0xdb809f27aa2a9318
sd x10, 24(x9)
li x10, 0x35ef7c5d636844ff
sd x10, 32(x9)
li x10, 0x38a6001f4a576927
sd x10, 40(x9)
li x10, 0xbdfeb246e079fad6
sd x10, 48(x9)
li x10, 0x363639e8e54ff45
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 12(x8)
fcvt.d.wu f17, x13
csrrs x15, fflags, x0
fcvt.lu.d x14, f15, rup
csrrs x14, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, rmm
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
xori x18, x15, 1133
fdiv.s f20, f13, f17, rup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x16, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access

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
