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
li x13, 0x2a0ee9d720dd178b
li x14, 0xb4167d87830dfbf
li x15, 0xbbbd21e92e5411da
li x16, 0x370b5e3ab357ed8c
li x17, 0xb5ddf0fb1d9d45a0
li x18, 0xd1b21b94d867b9e6
li x19, 0x6c37d0623944bdb2
li x20, 0x3bed3c4e660d6133
li x8, 0xd657fd4732a5aa91
fmv.d.x f13, x8
li x8, 0x8a233463e151b976
fmv.d.x f14, x8
li x8, 0x4a92e715c1e0ba1a
fmv.d.x f15, x8
li x8, 0x93cb462b2aaefb10
fmv.d.x f16, x8
li x8, 0x5e42a3c1f28dc8bf
fmv.d.x f17, x8
li x8, 0x6986f5a5dd1911cc
fmv.d.x f18, x8
li x8, 0xdac69a7598b31a08
fmv.d.x f19, x8
li x8, 0x725cfaeda4aadf26
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb706b258f2d60873
sd x10, 0(x9)
li x10, 0x58968fd67e68a925
sd x10, 8(x9)
li x10, 0x556fc08e18be6a13
sd x10, 16(x9)
li x10, 0xba75d1c2583f2d91
sd x10, 24(x9)
li x10, 0x97a2d865631c2dc9
sd x10, 32(x9)
li x10, 0xcb3adf0c500ed413
sd x10, 40(x9)
li x10, 0x5b145f2bc030805f
sd x10, 48(x9)
li x10, 0x15d58f3773742c78
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
feq.s x16, f18, f15
csrrs x13, fflags, x0
li x2, 2415919036
c.lwsp x15, 16(sp)
li x10, 2415919060
c.sd x15, 8(x10)
fsub.d f14, f14, f20, dyn
csrrs x16, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -24
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrs x15, fflags, x0
fadd.s f18, f17, f17, dyn
csrrs x16, fflags, x0
li x9, 2415919037
sd x16, 0(x9)
csrrs x16, fflags, x0
csrrs x16, fflags, x0
fdiv.s f15, f16, f13, rne
csrrs x18, fflags, x0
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
