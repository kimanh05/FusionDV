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
li x13, 0x9dd92dd725ce9e4b
li x14, 0xd30ca50426e9b9ec
li x15, 0x76a930ca707cbc2d
li x16, 0xdd0b2ca1bba6e347
li x17, 0xc3c4a1a4479531e3
li x18, 0xa94d648fe876b2d8
li x19, 0xc0cbaff6c008e899
li x20, 0x7bc389a0fe5526f2
li x8, 0x1df18995e6d45738
fmv.d.x f13, x8
li x8, 0x9a62db0eb7e42f65
fmv.d.x f14, x8
li x8, 0x1bfcbe091ea192d3
fmv.d.x f15, x8
li x8, 0x1997899bace0c185
fmv.d.x f16, x8
li x8, 0x56743820e608a4fd
fmv.d.x f17, x8
li x8, 0x7f8e94461ab1cbb6
fmv.d.x f18, x8
li x8, 0xfbacd6a6fc2a59e2
fmv.d.x f19, x8
li x8, 0xb0db2198d0ed0287
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3664f4d3a61b5bb4
sd x10, 0(x9)
li x10, 0x1a3c9408f0f91bc8
sd x10, 8(x9)
li x10, 0x7ca4f25879b731bb
sd x10, 16(x9)
li x10, 0xc970a9fd063a569b
sd x10, 24(x9)
li x10, 0x791bac590952cb46
sd x10, 32(x9)
li x10, 0x51d6f349659953ae
sd x10, 40(x9)
li x10, 0xc461792a19fc90e3
sd x10, 48(x9)
li x10, 0xa6fb4e0e5683994e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1188175630 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3898046880 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f19, dyn # Post data-sensitive cleanup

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
