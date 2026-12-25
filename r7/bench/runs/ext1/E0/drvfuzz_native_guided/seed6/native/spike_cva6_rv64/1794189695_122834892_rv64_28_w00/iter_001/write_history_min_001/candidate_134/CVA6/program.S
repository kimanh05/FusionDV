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
li x13, 0xba002414bc3c7986
li x14, 0x55d2c76c4450dce1
li x15, 0x7d7ca5894348e5ff
li x16, 0xcac0e00f7562ce65
li x17, 0xd71f56ac028d5fb7
li x18, 0xcc1df10b783a5854
li x19, 0x3dd61bb98122adb5
li x20, 0x19f77bfd5b8a188a
li x8, 0xe5c66d8474119b37
fmv.d.x f13, x8
li x8, 0x76fa1c99d2a4b7ff
fmv.d.x f14, x8
li x8, 0x19652b49784fe33b
fmv.d.x f15, x8
li x8, 0xb04e31473d28f6e8
fmv.d.x f16, x8
li x8, 0x26467c747f75043c
fmv.d.x f17, x8
li x8, 0xd6d11d6e5f443997
fmv.d.x f18, x8
li x8, 0x94f9a0b5d75162da
fmv.d.x f19, x8
li x8, 0xbdc94c821e989f89
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x65942454d8a5ae92
sd x10, 0(x9)
li x10, 0x3218c485a2d7852
sd x10, 8(x9)
li x10, 0x7b6ce780f7ca9127
sd x10, 16(x9)
li x10, 0x3501431834ccda84
sd x10, 24(x9)
li x10, 0x35057962c87fa20a
sd x10, 32(x9)
li x10, 0xc9c262d7351b7f3d
sd x10, 40(x9)
li x10, 0xc6eac3285c3d5f2
sd x10, 48(x9)
li x10, 0x37b45cf3d3d88db9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1315608820781783314 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8602242876041383622 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f19, dyn # Post data-sensitive cleanup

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
