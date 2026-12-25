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
li x13, 0xcfc19e420f5b5e03
li x14, 0xc65d4e99f7620c30
li x15, 0xf6f0504d000dda6d
li x16, 0x97fad5942576d3f5
li x17, 0x1076ffd61066235b
li x18, 0xcb208174cca5cbf8
li x19, 0x33627b494d39f90d
li x20, 0xd3490ad8710636ef
li x8, 0x3e4dc8e2b6a2d11a
fmv.d.x f13, x8
li x8, 0xb8eef2767046df3a
fmv.d.x f14, x8
li x8, 0x54476f2a2ead1b94
fmv.d.x f15, x8
li x8, 0x434807ee87a0201e
fmv.d.x f16, x8
li x8, 0x8a116526827c6c98
fmv.d.x f17, x8
li x8, 0x29f0cdb374d3f3e0
fmv.d.x f18, x8
li x8, 0x5762c3aae4ffbea
fmv.d.x f19, x8
li x8, 0xed5e7006113886d9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x195a5c2e3c699806
sd x10, 0(x9)
li x10, 0x6c7cba65ce5fa850
sd x10, 8(x9)
li x10, 0x87f02e5330c414f4
sd x10, 16(x9)
li x10, 0x6f12d559959f5889
sd x10, 24(x9)
li x10, 0x59600650338a3fae
sd x10, 32(x9)
li x10, 0xec8ac9cfee07312a
sd x10, 40(x9)
li x10, 0x82191773b48af649
sd x10, 48(x9)
li x10, 0x3dca306ffe16e61d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3745102831 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3523691660 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f15, f19, dyn # Post data-sensitive cleanup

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
