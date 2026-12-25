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
li x13, 0x56be2ef1a1ee54ea
li x14, 0xd325b472bfa6e3d9
li x15, 0x3aec217f2ea48b44
li x16, 0x81b16ba9fae33098
li x17, 0x65a3994c20569169
li x18, 0xc9c4d4bfccbcb79c
li x19, 0xa015123a42c32a6d
li x20, 0x4490ad65e7f2f00
li x8, 0xf2166af37c0fe1b
fmv.d.x f13, x8
li x8, 0x80655458ce134d5f
fmv.d.x f14, x8
li x8, 0x1a2df40f6b6301c2
fmv.d.x f15, x8
li x8, 0xb3400aec5f8f6ab9
fmv.d.x f16, x8
li x8, 0x380cebe6306ad9dc
fmv.d.x f17, x8
li x8, 0xadecf85c917a2d90
fmv.d.x f18, x8
li x8, 0x975f9e762a1b6f77
fmv.d.x f19, x8
li x8, 0x89debe04aa0e9d7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3788b6fc8462aaf1
sd x10, 0(x9)
li x10, 0xebf9d5ad782e7065
sd x10, 8(x9)
li x10, 0x12c34e7e9136cb25
sd x10, 16(x9)
li x10, 0xccbb96601153da80
sd x10, 24(x9)
li x10, 0x76b90e4acfcd655d
sd x10, 32(x9)
li x10, 0x6583c55ceeea3e1f
sd x10, 40(x9)
li x10, 0xe2de51f39094037b
sd x10, 48(x9)
li x10, 0x4a59364a95853204
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
div x17, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f18, f14, dyn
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
