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
li x13, 0x6d0149d6740180de
li x14, 0x80bd9ac75959d43
li x15, 0x8810b7e87ad45675
li x16, 0x518b85fc6aeea2d9
li x17, 0xa4fb6233fca866a8
li x18, 0x3a22d23e72ffd108
li x19, 0xebcdf4c7059b6e64
li x20, 0x2e42e18bac572297
li x8, 0x31d1e84b1d674334
fmv.d.x f13, x8
li x8, 0xf3f27fbce2cad97b
fmv.d.x f14, x8
li x8, 0xd020c0fa3b1a9e35
fmv.d.x f15, x8
li x8, 0x909ecfd551ee4b10
fmv.d.x f16, x8
li x8, 0x26de848a8d8fedb
fmv.d.x f17, x8
li x8, 0x23184a536121c0a1
fmv.d.x f18, x8
li x8, 0x4c1dc20dd698bf47
fmv.d.x f19, x8
li x8, 0x29c72c01f7067205
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb429e30d8add5b3f
sd x10, 0(x9)
li x10, 0x94bf04731eda91bc
sd x10, 8(x9)
li x10, 0xce44d829f0afac8d
sd x10, 16(x9)
li x10, 0xaa3184524b4a80a8
sd x10, 24(x9)
li x10, 0x8f3ec23f8c51c43b
sd x10, 32(x9)
li x10, 0x1e9bfab6fa954c2d
sd x10, 40(x9)
li x10, 0x21ba0b0746f53c0
sd x10, 48(x9)
li x10, 0x215f296e2c86726c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -1413413583192184905 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2653289749878100869 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f19, dyn # Post data-sensitive cleanup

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
