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
li x13, 0x12aa0151ad54c3ec
li x14, 0x22a69d7e52c084b2
li x15, 0xf9270d803e3ce047
li x16, 0xccf70c99216271c4
li x17, 0x24758ba91733d706
li x18, 0x8f8639e02d69eace
li x19, 0xb463b012c0964200
li x20, 0x8e5d28f0ee8ce14f
li x8, 0x7784cfdd8492953
fmv.d.x f13, x8
li x8, 0x8cb4c07dce1e88b6
fmv.d.x f14, x8
li x8, 0x835e76b7482e9a62
fmv.d.x f15, x8
li x8, 0x8ee0b1174ac7c208
fmv.d.x f16, x8
li x8, 0xddc54f8ea12017b5
fmv.d.x f17, x8
li x8, 0x9f36164cbd9174f3
fmv.d.x f18, x8
li x8, 0x350093d1ddb22057
fmv.d.x f19, x8
li x8, 0x2ee82b1929f5ee9b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd9be9d8a5004fe95
sd x10, 0(x9)
li x10, 0x1a0a6ddcbe950eb2
sd x10, 8(x9)
li x10, 0xcf6e93ee6e1ea4a
sd x10, 16(x9)
li x10, 0x73f0b2f668c0d45
sd x10, 24(x9)
li x10, 0x65f543cd7ee0c77e
sd x10, 32(x9)
li x10, 0x251fc1e661462171
sd x10, 40(x9)
li x10, 0xfb8b8740e54ff75a
sd x10, 48(x9)
li x10, 0x2e76ab11f16785ad
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup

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
