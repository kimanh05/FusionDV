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
li x13, 0xa920a3aa74e526fa
li x14, 0x7b223dd434a7d14f
li x15, 0xe2fdee132bc6bbbc
li x16, 0xe49cc4b5685a3447
li x17, 0x6a29429826569a3f
li x18, 0x3485215e026acc5e
li x19, 0x6e959bdfb92ea1a0
li x20, 0x621e3c3199e73f5c
li x8, 0xe849046c68955684
fmv.d.x f13, x8
li x8, 0xc1077543ab47422
fmv.d.x f14, x8
li x8, 0xfc92accb87c8e7dc
fmv.d.x f15, x8
li x8, 0x249af7bf5d4e5a17
fmv.d.x f16, x8
li x8, 0x208ba248c032b190
fmv.d.x f17, x8
li x8, 0x394091ed33105234
fmv.d.x f18, x8
li x8, 0x8d86aacef2d2abe5
fmv.d.x f19, x8
li x8, 0xe54516245684ae1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xec633f6133f0a7d4
sd x10, 0(x9)
li x10, 0xd0c12af1d1481993
sd x10, 8(x9)
li x10, 0x57ba2922dd3dc06c
sd x10, 16(x9)
li x10, 0x50dae01574dbee82
sd x10, 24(x9)
li x10, 0x1b956785b520ec11
sd x10, 32(x9)
li x10, 0x18e420c685daeb1d
sd x10, 40(x9)
li x10, 0xadce67cc4c0b1941
sd x10, 48(x9)
li x10, 0x305185d2e7be3a8d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
div x20, x16, x20
fence.i
li x10, 2415919071
lh x15, 5(x10)
csrrs x17, fflags, x0
fmv.x.w x14, f13
csrrs x16, fflags, x0
li x10, 2415919044
lwu x18, 2(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x20, 61
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x17, -104
fcvt.s.l f16, x15, rmm
csrrs x13, fflags, x0
csrrwi x19, fcsr, 29
fsqrt.d f14, f13, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8624877488827623463 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3297110100701560528 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f15, f20, dyn # Post data-sensitive cleanup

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
