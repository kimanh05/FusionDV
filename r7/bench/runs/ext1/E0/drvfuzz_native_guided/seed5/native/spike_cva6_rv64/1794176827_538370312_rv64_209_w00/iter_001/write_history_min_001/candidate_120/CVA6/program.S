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
li x13, 0x77409240763d2ed1
li x14, 0xca611b496d5e5ac9
li x15, 0x8f755419bbc5a356
li x16, 0xf3c00a11507e7daa
li x17, 0xb42eb9e787eb7645
li x18, 0x54cb138771b265a6
li x19, 0x54958468a6849b65
li x20, 0x72aff9bbb6e8d3f3
li x8, 0xcdc5604e4938c38d
fmv.d.x f13, x8
li x8, 0x93f56c30badc7511
fmv.d.x f14, x8
li x8, 0x8e893f0b08b60329
fmv.d.x f15, x8
li x8, 0xbee34abcbb312a3c
fmv.d.x f16, x8
li x8, 0xdc1e239d1bd1e33a
fmv.d.x f17, x8
li x8, 0xd3520cc3dab27dfe
fmv.d.x f18, x8
li x8, 0x246623e4d7270a3f
fmv.d.x f19, x8
li x8, 0x60dcb12472e95caf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa51f73390673d3d3
sd x10, 0(x9)
li x10, 0x17685c446d605527
sd x10, 8(x9)
li x10, 0xf8fdff51dbe8c9cc
sd x10, 16(x9)
li x10, 0x500bf343e512a4dd
sd x10, 24(x9)
li x10, 0x7958ab9a46a20a47
sd x10, 32(x9)
li x10, 0x25915389748bc505
sd x10, 40(x9)
li x10, 0x32419f1d56ca86f2
sd x10, 48(x9)
li x10, 0xe9b1128cede2cc24
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3901250458 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2446528019 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0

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
