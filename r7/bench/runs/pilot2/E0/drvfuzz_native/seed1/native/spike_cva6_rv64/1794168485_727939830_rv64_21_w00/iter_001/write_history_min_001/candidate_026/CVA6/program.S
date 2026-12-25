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
li x13, 0xd8e2c7a7f011e1ea
li x14, 0xbba96276964077a2
li x15, 0x1da560880cb991eb
li x16, 0x1354750e4f9104e
li x17, 0xdb91f2c80b5856e7
li x18, 0x47f6406605420215
li x19, 0x1d34d7436dd23309
li x20, 0x48e6ed1a8d596f73
li x8, 0x5adc0af8a5d88c1d
fmv.d.x f13, x8
li x8, 0x65e6eab7de2c9e0e
fmv.d.x f14, x8
li x8, 0x62713140d7d6ba8d
fmv.d.x f15, x8
li x8, 0xf68313a8d83ba59
fmv.d.x f16, x8
li x8, 0xb2632bd556b28fe
fmv.d.x f17, x8
li x8, 0x91e633a1d13a40e8
fmv.d.x f18, x8
li x8, 0xfaa39e0c76016052
fmv.d.x f19, x8
li x8, 0xc79b3575e23dc004
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15966cbe3c418ec7
sd x10, 0(x9)
li x10, 0xa7c07a52548e049c
sd x10, 8(x9)
li x10, 0x5dc32c0624399088
sd x10, 16(x9)
li x10, 0xb5c3db0815ae534f
sd x10, 24(x9)
li x10, 0xf02bc700df9e4caf
sd x10, 32(x9)
li x10, 0x87b1fc530b8b81d2
sd x10, 40(x9)
li x10, 0x42cff9e0a6b33a6f
sd x10, 48(x9)
li x10, 0x9597f4678d90b4ea
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919064
sb x13, 9(x12)
c.lui x14, 0xfffe5
fsgnj.s f13, f19, f20
csrrs x15, fflags, x0
fence.i
c.andi x13, 23
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x16
fnmadd.s f18, f15, f15, f15, dyn
csrrs x14, fflags, x0
li x10, 2415919050
c.ld x15, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x16, x15, x13
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1751564806 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3528567466 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f20, dyn # Post data-sensitive cleanup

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
