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
li x13, 0xfdfc30f5fdd4e693
li x14, 0x5b09eeecea2feea2
li x15, 0x55b8120445567b4
li x16, 0x3cb4373744b1495e
li x17, 0x7947a1d7dcfc9398
li x18, 0x2107e77b8441fa16
li x19, 0xfb39d210525ecc35
li x20, 0x3e64c97274e31b88
li x8, 0x2cb2524e829a9fa2
fmv.d.x f13, x8
li x8, 0x3269ac58467b640d
fmv.d.x f14, x8
li x8, 0x2a9925a5f75f3311
fmv.d.x f15, x8
li x8, 0x917c139e37e07b82
fmv.d.x f16, x8
li x8, 0x54b2874b7712d6b6
fmv.d.x f17, x8
li x8, 0xad09102589787073
fmv.d.x f18, x8
li x8, 0x32e6f0acf432f25c
fmv.d.x f19, x8
li x8, 0xd12551c50d117f2e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x93523100abac007e
sd x10, 0(x9)
li x10, 0xf9b1b3ac791de895
sd x10, 8(x9)
li x10, 0x50fec9725a8d313f
sd x10, 16(x9)
li x10, 0x3f5987f28310ebf3
sd x10, 24(x9)
li x10, 0xa50ff99fa0ba18b4
sd x10, 32(x9)
li x10, 0x69ae52f8d882183a
sd x10, 40(x9)
li x10, 0x9ba7cdb802f4c08a
sd x10, 48(x9)
li x10, 0x521a3d48ec8966e1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f18, f20, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0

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
