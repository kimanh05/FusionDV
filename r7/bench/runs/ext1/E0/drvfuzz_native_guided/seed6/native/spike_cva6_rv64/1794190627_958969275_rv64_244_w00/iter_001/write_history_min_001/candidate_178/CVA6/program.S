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
li x13, 0x6782d7d0aa9d9027
li x14, 0xe01348d4dcdc5dc4
li x15, 0xff6368b0e8986e5d
li x16, 0xdde4f95c5fd5c7ec
li x17, 0xff826508bac66706
li x18, 0x69cfb5d6a0227152
li x19, 0x1e37f3f1718df41
li x20, 0x4040c3260c47ea1a
li x8, 0x316e9850abca4b98
fmv.d.x f13, x8
li x8, 0x7bcab00c682c57d7
fmv.d.x f14, x8
li x8, 0x812f96a3b577460
fmv.d.x f15, x8
li x8, 0xaba08601ed208803
fmv.d.x f16, x8
li x8, 0x509041d2d4abc522
fmv.d.x f17, x8
li x8, 0x77cfe7a72f7fd315
fmv.d.x f18, x8
li x8, 0x4566fcad82100454
fmv.d.x f19, x8
li x8, 0x59d940804822e163
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf36e2285a745f72
sd x10, 0(x9)
li x10, 0xceb7a1797fa5ebe8
sd x10, 8(x9)
li x10, 0x7204f68e07376200
sd x10, 16(x9)
li x10, 0x86ca77d939b804bc
sd x10, 24(x9)
li x10, 0x4b872ec73b3266c2
sd x10, 32(x9)
li x10, 0x1bc0db1e2762377f
sd x10, 40(x9)
li x10, 0x9b5c9beaa51eb960
sd x10, 48(x9)
li x10, 0xf810f3f1f8bd3fff
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
slt x17, x15, x19
slliw x15, x16, 25
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence io, ow
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 4(x8)
c.andi x14, 23
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x9, 2415919041
fsw f20, 0(x9)
csrrs x17, fflags, x0
c.lui x17, 0xffffc
fsqrt.d f13, f16, dyn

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
