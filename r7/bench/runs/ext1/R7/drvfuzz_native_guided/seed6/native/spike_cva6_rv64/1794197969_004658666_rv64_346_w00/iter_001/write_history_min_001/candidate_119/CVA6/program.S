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
li x13, 0xb9feb0efa613538e
li x14, 0x67fbfd1798621742
li x15, 0xe04c5492618272c3
li x16, 0x537f3ffe8ecb7242
li x17, 0x3dffe17980235993
li x18, 0xd82caf6bfbf555fb
li x19, 0xe7700ae15d642d0b
li x20, 0xaafac8f7475627fb
li x8, 0x712fc6e45fa49a3a
fmv.d.x f13, x8
li x8, 0x65a0f087dfed93b4
fmv.d.x f14, x8
li x8, 0x287d8d247c574443
fmv.d.x f15, x8
li x8, 0x5296d12906bc7ef6
fmv.d.x f16, x8
li x8, 0xb5e84528de021d39
fmv.d.x f17, x8
li x8, 0x77f28bdf9f796c7
fmv.d.x f18, x8
li x8, 0xf13148d8e8d8f63e
fmv.d.x f19, x8
li x8, 0x4ad2b707b2aa8460
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7e24fa87a90da1b8
sd x10, 0(x9)
li x10, 0xc210b28cd888d9c4
sd x10, 8(x9)
li x10, 0xcee7fda9d97383b0
sd x10, 16(x9)
li x10, 0x26e90e1752fd8aa5
sd x10, 24(x9)
li x10, 0xd85c30754929401a
sd x10, 32(x9)
li x10, 0x63cb117eea276787
sd x10, 40(x9)
li x10, 0x6b1c788b66f87a20
sd x10, 48(x9)
li x10, 0xcda4bebdcac3bcfd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 44
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
fence.i
fence.i
csrrci x15, dpc, 29
c.lui x20, 0x16
fsqrt.s f20, f19, dyn
csrrs x18, fflags, x0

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
