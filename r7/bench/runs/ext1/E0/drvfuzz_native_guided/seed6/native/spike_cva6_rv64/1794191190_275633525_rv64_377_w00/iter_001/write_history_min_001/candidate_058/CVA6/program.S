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
li x13, 0x98ddbb8fac7fd2ee
li x14, 0x447552b6cbe982e3
li x15, 0x3f4f614b226b2b28
li x16, 0xe00bd9d75e6f031a
li x17, 0xabe9e55436567d43
li x18, 0xdda483c8d79f685e
li x19, 0xd473d809d468e450
li x20, 0xb988c1adbd0305a1
li x8, 0xbcae50650d0e7cfd
fmv.d.x f13, x8
li x8, 0x9ea3aa11d7800552
fmv.d.x f14, x8
li x8, 0x8d66a641312c55a1
fmv.d.x f15, x8
li x8, 0xcad39c6a338a725e
fmv.d.x f16, x8
li x8, 0xa0a436acb8fa8a3e
fmv.d.x f17, x8
li x8, 0x7c1b9c27755b75df
fmv.d.x f18, x8
li x8, 0xa4bba55e787344f5
fmv.d.x f19, x8
li x8, 0xa99dcd7bbbbee6e8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xaf862d173b5131f1
sd x10, 0(x9)
li x10, 0xf3d4e5a7a3c00c04
sd x10, 8(x9)
li x10, 0x44591520a7dca0b4
sd x10, 16(x9)
li x10, 0xbb4edd6a958d1ce5
sd x10, 24(x9)
li x10, 0x1cbb2d4b3b8888bb
sd x10, 32(x9)
li x10, 0x8172ea3f0797bea1
sd x10, 40(x9)
li x10, 0xd1f2b115cbb70ccd
sd x10, 48(x9)
li x10, 0xc578a2012452343a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3925999980051616241 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -7643784223513583491 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f14, dyn # Post data-sensitive cleanup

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
