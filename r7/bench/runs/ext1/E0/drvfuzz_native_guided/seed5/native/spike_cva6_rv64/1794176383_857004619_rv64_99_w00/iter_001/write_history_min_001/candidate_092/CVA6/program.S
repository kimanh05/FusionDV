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
li x13, 0xb2c4d226dda3ccff
li x14, 0xf8d04a637389a3f3
li x15, 0xea62311b2c3d5bc7
li x16, 0xa58f696e6c23d6fb
li x17, 0x63c6bd46b86a6adc
li x18, 0x77b7cdba9e421372
li x19, 0xb44a0b1738c79dee
li x20, 0x933d618e5bdb354
li x8, 0xfa596dc20b6675b
fmv.d.x f13, x8
li x8, 0x10d284574a534e00
fmv.d.x f14, x8
li x8, 0x6c48d80c37386b9f
fmv.d.x f15, x8
li x8, 0xa99e4007db22bd18
fmv.d.x f16, x8
li x8, 0xbd0d9f9e509a77b3
fmv.d.x f17, x8
li x8, 0x9aae8dae023a23c1
fmv.d.x f18, x8
li x8, 0xe9ad84600065a577
fmv.d.x f19, x8
li x8, 0x872eb7985b8022ca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb5b6bbe97f44fd92
sd x10, 0(x9)
li x10, 0xfb40b240f70d38a5
sd x10, 8(x9)
li x10, 0x868189d54422b47b
sd x10, 16(x9)
li x10, 0x5c95e49214d09913
sd x10, 24(x9)
li x10, 0xae9be6f598289070
sd x10, 32(x9)
li x10, 0x7dc097f575e69244
sd x10, 40(x9)
li x10, 0xadfb079be2e84491
sd x10, 48(x9)
li x10, 0x48e1f9ece22b524e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9090117591734550591 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -9137871463296844410 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f14, dyn # Post data-sensitive cleanup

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
