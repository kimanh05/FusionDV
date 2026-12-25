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
li x13, 0x6ea9caa229cdaf4d
li x14, 0xb245b44b5aa898e0
li x15, 0xa70b8ec7dbe8eda2
li x16, 0xee6ff9a99057b66b
li x17, 0xdc53db3440cf3fb4
li x18, 0xe8ccd05e7329cab6
li x19, 0xa19482594ac2c72
li x20, 0xce6f7acd67a2ca61
li x8, 0x8b2c5ee85e01f53
fmv.d.x f13, x8
li x8, 0x417b6cba00149e25
fmv.d.x f14, x8
li x8, 0xe8884c27faa18c13
fmv.d.x f15, x8
li x8, 0x85050fb9935dd31a
fmv.d.x f16, x8
li x8, 0x6ec25ee89b943a00
fmv.d.x f17, x8
li x8, 0x3a6ff356545f7711
fmv.d.x f18, x8
li x8, 0x3e61628ac7d58501
fmv.d.x f19, x8
li x8, 0x520130c91e832616
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc7036f3fc0bfac27
sd x10, 0(x9)
li x10, 0xeccf4d4a86833698
sd x10, 8(x9)
li x10, 0x74645f34e50995b1
sd x10, 16(x9)
li x10, 0x366ab8f9ea28173d
sd x10, 24(x9)
li x10, 0x1e0336adcdfa3460
sd x10, 32(x9)
li x10, 0xe22514babee6849
sd x10, 40(x9)
li x10, 0x6b9232978a5bf661
sd x10, 48(x9)
li x10, 0x855e222cfb124d1d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f20, f19, rdn
csrrs x15, fflags, x0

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
