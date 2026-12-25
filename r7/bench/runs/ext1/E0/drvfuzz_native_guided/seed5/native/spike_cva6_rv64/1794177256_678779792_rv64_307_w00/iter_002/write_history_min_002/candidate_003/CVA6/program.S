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
li x13, 0xdbe54f6bb5b4d3d1
li x14, 0x7bd09ff31a7211ce
li x15, 0xb8b67657043d785a
li x16, 0xf153f817f75a9149
li x17, 0xcc4aef0b20a58e3c
li x18, 0x2224292f0e238ae2
li x19, 0x53211cddb8a27109
li x20, 0x157074f21c6991b1
li x8, 0xb74ca60665d6d36f
fmv.d.x f13, x8
li x8, 0x32cac1e337fbc613
fmv.d.x f14, x8
li x8, 0x5a56b960d658a61c
fmv.d.x f15, x8
li x8, 0xa29bde0f051dab25
fmv.d.x f16, x8
li x8, 0x504b95cff7de4e7c
fmv.d.x f17, x8
li x8, 0xf920e11371fdc5f5
fmv.d.x f18, x8
li x8, 0x3cc5bb07c9bda4f1
fmv.d.x f19, x8
li x8, 0xe2111ad08c582199
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x68e260e627c9b4a7
sd x10, 0(x9)
li x10, 0xc4745215a889081c
sd x10, 8(x9)
li x10, 0x3abd843a68a8021f
sd x10, 16(x9)
li x10, 0x8dfd3f335b8f1470
sd x10, 24(x9)
li x10, 0x2b3f6ed596561082
sd x10, 32(x9)
li x10, 0xc911714474ac4e63
sd x10, 40(x9)
li x10, 0x626d17e677078a73
sd x10, 48(x9)
li x10, 0x897c232047ec1592
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.d f17, f15, dyn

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
