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
li x13, 0xb6cea48678446dd3
li x14, 0x1425414c94e0c891
li x15, 0x121e15f2d6dbc294
li x16, 0xf6e5f1c0ac20bf4b
li x17, 0x7466a10e10d1833f
li x18, 0x17a728a43eae19fc
li x19, 0x66d63ded3772fcaa
li x20, 0xf2ff143c35e6f13f
li x8, 0x9f21fc7952ee0aba
fmv.d.x f13, x8
li x8, 0x2de453995eec055c
fmv.d.x f14, x8
li x8, 0xdc7fe66e6802030a
fmv.d.x f15, x8
li x8, 0xb4040bebd72c778f
fmv.d.x f16, x8
li x8, 0xba282d2c265acb6e
fmv.d.x f17, x8
li x8, 0xf04fde82f0e027da
fmv.d.x f18, x8
li x8, 0x2e090032f666fd8b
fmv.d.x f19, x8
li x8, 0x4d86f4474d2ca458
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeeedf3f1e28a75d4
sd x10, 0(x9)
li x10, 0x76d7435f6b2bb7f9
sd x10, 8(x9)
li x10, 0xb5ad3ab10b58a5c9
sd x10, 16(x9)
li x10, 0xa94a09fcc42b8a1
sd x10, 24(x9)
li x10, 0x2695a792fb6e7edf
sd x10, 32(x9)
li x10, 0xc44aa5063614d226
sd x10, 40(x9)
li x10, 0x992183669762acf5
sd x10, 48(x9)
li x10, 0xf8a9f11ac5c6f6a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 537228817 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2176989313 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f18, dyn # Post data-sensitive cleanup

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
