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
li x13, 0xe452e308a983fadb
li x14, 0xd25f314c95c6fc2e
li x15, 0x38d00bd119838b77
li x16, 0x35f4ed968318b698
li x17, 0x55af54da5b19b392
li x18, 0xbd139d7a454a90ef
li x19, 0xe776428dcd3fc58c
li x20, 0xc392793dd52b2162
li x8, 0xe68bee4a815140f5
fmv.d.x f13, x8
li x8, 0xa0234e2558cd656d
fmv.d.x f14, x8
li x8, 0x6fb9d3aec697f748
fmv.d.x f15, x8
li x8, 0xaf8cf9ea17035da2
fmv.d.x f16, x8
li x8, 0xf3e4700c4c90c3d1
fmv.d.x f17, x8
li x8, 0x1d9e5958ca9b2bf2
fmv.d.x f18, x8
li x8, 0x69df3aa30e779e17
fmv.d.x f19, x8
li x8, 0xf441e7d2e0ac2e09
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3524e683ad07ed07
sd x10, 0(x9)
li x10, 0xc9d4d6678034ef90
sd x10, 8(x9)
li x10, 0xca35b046963d685e
sd x10, 16(x9)
li x10, 0xadd6462c5f41e418
sd x10, 24(x9)
li x10, 0x86452932e4252f85
sd x10, 32(x9)
li x10, 0x7b068a1c351f80c3
sd x10, 40(x9)
li x10, 0xebf2d14fea99b94b
sd x10, 48(x9)
li x10, 0xae943d71fcc09a78
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x16, -1349
slti x17, x17, -1109
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1641726490 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 397071121 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f20, rmm # Post data-sensitive cleanup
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
