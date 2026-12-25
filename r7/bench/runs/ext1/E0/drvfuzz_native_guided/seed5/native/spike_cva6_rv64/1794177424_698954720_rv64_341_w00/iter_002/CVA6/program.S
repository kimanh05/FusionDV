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
li x13, 0xfbc5c2c8399f099f
li x14, 0x790617e26f3b280
li x15, 0x11ca03a71c3bfb4f
li x16, 0x438b558804691e1
li x17, 0xea598ba2e5db89c1
li x18, 0x206fc8e694e836eb
li x19, 0xf11ec3a1e7ec6794
li x20, 0x982c3016ddd4c6e6
li x8, 0xf2e662d3611b7c0
fmv.d.x f13, x8
li x8, 0x661c2d7803b1d2ad
fmv.d.x f14, x8
li x8, 0x4aad8f577237c273
fmv.d.x f15, x8
li x8, 0xb4329f9c00c45066
fmv.d.x f16, x8
li x8, 0x68e13e3adeeddc20
fmv.d.x f17, x8
li x8, 0xc4a230641dbacb5d
fmv.d.x f18, x8
li x8, 0x5bb0abdbdda7a3c7
fmv.d.x f19, x8
li x8, 0xf033020d6736ead9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbc7a4aa8f1a1cb11
sd x10, 0(x9)
li x10, 0x4380034a56d5699e
sd x10, 8(x9)
li x10, 0x42a6b2b302a1b212
sd x10, 16(x9)
li x10, 0x13a8ead1ee97a881
sd x10, 24(x9)
li x10, 0x3df634685c3b465d
sd x10, 32(x9)
li x10, 0x4981e578851ebb0e
sd x10, 40(x9)
li x10, 0x99919e4d40f9ca5e
sd x10, 48(x9)
li x10, 0xa2f2732f34d9f397
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x14, fflags, x0
fence.i
fence.i
fence.i
c.xor x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x19, fflags, x0
mulw x15, x16, x14
rem x18, x17, x13
li x2, 2415919060
c.swsp x20, 12(sp)
c.li x20, 20
addi x19, x15, -745
fadd.s f16, f16, f14, rmm
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, dyn
csrrs x16, fflags, x0
csrrs x17, fflags, x0
fnmsub.s f14, f19, f19, f15, rne
csrrs x18, fflags, x0
xor x16, x15, x13
mul x18, x13, x20
feq.d x13, f14, f13
csrrs x18, fflags, x0
fence.i
fdiv.d f17, f13, f20, rup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919068
c.lw x15, 8(x12)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 7(x10)
fence.i
fence.i
c.sub x14, x13
mulhsu x18, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f17, f20, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
csrrs x14, fflags, x0
mulhu x17, x13, x16
divu x17, x15, x20
fence.i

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
