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
li x13, 0xfc7b57293300a95b
li x14, 0xa8502be4f695def7
li x15, 0x5313ccdb7f138bad
li x16, 0x260098b3db4db17
li x17, 0x6d808c2ccdadaba4
li x18, 0xe77da65b2b86a0a3
li x19, 0xa5297ca9f9964723
li x20, 0x134c889a4b9ea9b8
li x8, 0x9128813187190c99
fmv.d.x f13, x8
li x8, 0x67708ee4d612b561
fmv.d.x f14, x8
li x8, 0xd289a9a9290eaec8
fmv.d.x f15, x8
li x8, 0x4dd2abccbfb475fe
fmv.d.x f16, x8
li x8, 0xcfa7f5bfc1d01c99
fmv.d.x f17, x8
li x8, 0x8b8b6bb0789c8240
fmv.d.x f18, x8
li x8, 0xb0cb93534869c64e
fmv.d.x f19, x8
li x8, 0x738d5e09979d50f6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x47ad3a51baeec871
sd x10, 0(x9)
li x10, 0x717574b676094f53
sd x10, 8(x9)
li x10, 0x5a8bdf5447ca6c4d
sd x10, 16(x9)
li x10, 0xbac7955eb90625be
sd x10, 24(x9)
li x10, 0x434122b63f8bbcf6
sd x10, 32(x9)
li x10, 0x6010345d671671dd
sd x10, 40(x9)
li x10, 0x2a31b35c69c5a962
sd x10, 48(x9)
li x10, 0x1749cb034e417adc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3610130892396586680 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3094254455055962165 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f13, dyn # Post data-sensitive cleanup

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
