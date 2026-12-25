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
li x13, 0x72ae8b6d7ff631e9
li x14, 0x8150e6c763b0db8c
li x15, 0x9aba70b5b86adace
li x16, 0xe3c16be75b40ce63
li x17, 0xc8e318a5ecf7afbf
li x18, 0x32cbf06019b234c9
li x19, 0xf318f634c7596623
li x20, 0x73d58df2e5fd95fa
li x8, 0x11428d043fa73f4c
fmv.d.x f13, x8
li x8, 0xf05600ce9f2e5529
fmv.d.x f14, x8
li x8, 0xb2e26a0b3ac01dd0
fmv.d.x f15, x8
li x8, 0x957d0359a1adbdae
fmv.d.x f16, x8
li x8, 0xfbbd61de2002f628
fmv.d.x f17, x8
li x8, 0xa3f17b9f8307fb73
fmv.d.x f18, x8
li x8, 0x44cb1e15362626c9
fmv.d.x f19, x8
li x8, 0x753acce2ad9bb46c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe35e409d6a859e7e
sd x10, 0(x9)
li x10, 0x8d64128ec9802e6f
sd x10, 8(x9)
li x10, 0x65d935e708fe85f8
sd x10, 16(x9)
li x10, 0x5be47721ece56b15
sd x10, 24(x9)
li x10, 0x435fbb1b88b6cccc
sd x10, 32(x9)
li x10, 0x585ddc67abbe39b6
sd x10, 40(x9)
li x10, 0x10a7117960235d9c
sd x10, 48(x9)
li x10, 0x88508d8000b9545
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, -7531219132812433516 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -9201893004055338651 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f13, dyn # Post data-sensitive cleanup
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
