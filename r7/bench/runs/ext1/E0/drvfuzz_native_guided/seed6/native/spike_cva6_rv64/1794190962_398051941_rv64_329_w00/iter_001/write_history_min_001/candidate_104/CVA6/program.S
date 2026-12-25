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
li x13, 0xcd5d94f2c2eb98eb
li x14, 0x7673dae9005a1506
li x15, 0xe403f0093b1c7646
li x16, 0x8d173cebccb28626
li x17, 0xfe2d0418da2a09cf
li x18, 0xf743a3a89a64e85f
li x19, 0xb6c5c2e6c77bf415
li x20, 0xcafb2f14ef91f17
li x8, 0xf9ad4b9b0edbde76
fmv.d.x f13, x8
li x8, 0xc97cb8f2dbf66ae
fmv.d.x f14, x8
li x8, 0xd2bf2b89bfa2509f
fmv.d.x f15, x8
li x8, 0xbe9d72cb3f1c9858
fmv.d.x f16, x8
li x8, 0xc34fe36242e9fd67
fmv.d.x f17, x8
li x8, 0x910d4718c5320dea
fmv.d.x f18, x8
li x8, 0xe114c48f79f4df3a
fmv.d.x f19, x8
li x8, 0x5071f71237bdf032
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x24dc17a4c93eb433
sd x10, 0(x9)
li x10, 0xbea2ceba77518673
sd x10, 8(x9)
li x10, 0x2c910b33f8d7fcbe
sd x10, 16(x9)
li x10, 0x10183b9f44aaa221
sd x10, 24(x9)
li x10, 0xa95c4f176b7b1f18
sd x10, 32(x9)
li x10, 0x5e7368a0f33a4233
sd x10, 40(x9)
li x10, 0x27745973c26971c6
sd x10, 48(x9)
li x10, 0x533800577f614bcc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 425811806 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 212586910 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f15, dyn # Post data-sensitive cleanup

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
