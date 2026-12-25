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
li x13, 0x31ca8a1d4b828a7b
li x14, 0xb0df3452a974cf17
li x15, 0xee2afa166421824d
li x16, 0x1ea9a297c9e1c669
li x17, 0x5a8873177010592d
li x18, 0xea9a13e929532db7
li x19, 0xc4586698772fec8a
li x20, 0x7f5f9dcb10ab027c
li x8, 0x22803988863fc5f1
fmv.d.x f13, x8
li x8, 0x87fe20752d60dc75
fmv.d.x f14, x8
li x8, 0x8de2afa38d5e000a
fmv.d.x f15, x8
li x8, 0xc66f6d30fb1b01b7
fmv.d.x f16, x8
li x8, 0x7c37b4036db48d1e
fmv.d.x f17, x8
li x8, 0xd316b1ecb5267eba
fmv.d.x f18, x8
li x8, 0x9d8a69f0f00b000
fmv.d.x f19, x8
li x8, 0x9ab8b5bf650ce65c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf487a5e14944d
sd x10, 0(x9)
li x10, 0x184a929976f883f6
sd x10, 8(x9)
li x10, 0x1491761d6dd740bb
sd x10, 16(x9)
li x10, 0x88f247fb2677d2e7
sd x10, 24(x9)
li x10, 0x8bebca177936226
sd x10, 32(x9)
li x10, 0x3b16701da053af39
sd x10, 40(x9)
li x10, 0x144628b27e513fdc
sd x10, 48(x9)
li x10, 0x46d2001976ef1fb9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x13, fflags, x0
fcvt.s.l f13, x16, rdn
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x19, x15, x18
fadd.d f18, f16, f15, dyn
csrrs x18, fflags, x0
srli x19, x18, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sub x19, x14, x13
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
fmv.w.x f13, x15
csrrs x20, fflags, x0
fence.i
li x11, 2415919054
c.ld x13, 16(x11)
flt.d x16, f14, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
or x13, x20, x13
div x15, x13, x19
fence.i
fdiv.s f20, f15, f15, dyn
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
