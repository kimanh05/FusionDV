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
li x13, 0x7e9d34beca6ee6ae
li x14, 0xd1c138d80f23933d
li x15, 0xf7f85889e0c04783
li x16, 0x894d6a76af4ac7d3
li x17, 0xe4a84b292e6b4c2b
li x18, 0xc03917987ef36bac
li x19, 0x64579acd7ac9108
li x20, 0x102a0f70bf2f58db
li x8, 0xc2bec6845366c0a
fmv.d.x f13, x8
li x8, 0x6a3d80f9dcb1a7cd
fmv.d.x f14, x8
li x8, 0xa6dac2c8b5dc7ff5
fmv.d.x f15, x8
li x8, 0x6c283d6fcc181929
fmv.d.x f16, x8
li x8, 0xdbbfc5f07178c78a
fmv.d.x f17, x8
li x8, 0x3acab6c35d355df9
fmv.d.x f18, x8
li x8, 0x854f1e3a8983046a
fmv.d.x f19, x8
li x8, 0xb23ddf9300417468
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x62d17ee144c7bdad
sd x10, 0(x9)
li x10, 0xe92a8e7381d796d2
sd x10, 8(x9)
li x10, 0x6985416c3a8803a6
sd x10, 16(x9)
li x10, 0x75df3a778e62a8b4
sd x10, 24(x9)
li x10, 0xab290c31df727dee
sd x10, 32(x9)
li x10, 0xa1c18c16e3e3cee9
sd x10, 40(x9)
li x10, 0xbaaf82530fb079c9
sd x10, 48(x9)
li x10, 0x4e01941e618fd2ea
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f18, f15, f15, rdn
csrrs x14, fflags, x0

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
