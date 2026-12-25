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
li x13, 0x48c79ba1505fd676
li x14, 0x384e49d9ca4c07a3
li x15, 0xa9e843310ec8ff6a
li x16, 0x3eb6f2859ae70af9
li x17, 0xa10ca8922ef1d3a3
li x18, 0xc885f7a17cfaa9f1
li x19, 0xe4e7c0a8973ea7d1
li x20, 0xa7e98d3df3c7ef84
li x8, 0x1eb73a4dc1db3fb7
fmv.d.x f13, x8
li x8, 0xbe5d7c1aa5ee51cb
fmv.d.x f14, x8
li x8, 0x38ec68f68777ed64
fmv.d.x f15, x8
li x8, 0x986eead48e4b96e6
fmv.d.x f16, x8
li x8, 0x1173b77a0a4ceceb
fmv.d.x f17, x8
li x8, 0xc6749bb059e5cf77
fmv.d.x f18, x8
li x8, 0xab1093d3643db984
fmv.d.x f19, x8
li x8, 0xa056a7d1c331640d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x944afd0f35344ef9
sd x10, 0(x9)
li x10, 0x4a8f90639e8321a0
sd x10, 8(x9)
li x10, 0xe8fbb34684dcbbcf
sd x10, 16(x9)
li x10, 0x90e9d1750f81997d
sd x10, 24(x9)
li x10, 0x717e0762ff0c4410
sd x10, 32(x9)
li x10, 0xa8cf71590d7dd91
sd x10, 40(x9)
li x10, 0x6b4747fbc7e3e886
sd x10, 48(x9)
li x10, 0x734d5306904bbf25
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 8398994540409162643 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3591957654690991336 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0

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
