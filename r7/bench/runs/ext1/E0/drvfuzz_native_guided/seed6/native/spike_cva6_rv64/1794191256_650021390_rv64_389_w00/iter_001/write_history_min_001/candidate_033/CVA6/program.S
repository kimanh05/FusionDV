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
li x13, 0xa250c99f2a4855e7
li x14, 0x440fa9353f9ba51e
li x15, 0xeb3b44d5dddaa19a
li x16, 0xcd7d58fa9d86d1fd
li x17, 0xd7969a3a2036d2aa
li x18, 0xb38d694aa4ab6789
li x19, 0x43a493a536f22f08
li x20, 0x74da9adfd648187b
li x8, 0xb9b46a5986c62846
fmv.d.x f13, x8
li x8, 0x1314b98bb3ce9f42
fmv.d.x f14, x8
li x8, 0xf57385a7fad1aec0
fmv.d.x f15, x8
li x8, 0xe79aaf1eed93757a
fmv.d.x f16, x8
li x8, 0xde38cc2b20fc3fd5
fmv.d.x f17, x8
li x8, 0x4c5946ffc8910615
fmv.d.x f18, x8
li x8, 0x2581d6916e687caf
fmv.d.x f19, x8
li x8, 0xe3d926e494af5724
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4bd8a4fc43ecdad8
sd x10, 0(x9)
li x10, 0x18d9c1b0c9235e4b
sd x10, 8(x9)
li x10, 0x484bca27498717a9
sd x10, 16(x9)
li x10, 0xf87dc77517d822ba
sd x10, 24(x9)
li x10, 0xda7400d02f34f990
sd x10, 32(x9)
li x10, 0x8bf4faf9eedd66f9
sd x10, 40(x9)
li x10, 0x5ede3fc7c93c3c45
sd x10, 48(x9)
li x10, 0x39a9d98779d52e46
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6657484945728692928 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1831299219309713103 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f14, dyn # Post data-sensitive cleanup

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
