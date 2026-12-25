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
li x13, 0x7d7b97510bc4a682
li x14, 0xf4c499b8d2243fa4
li x15, 0x25cb2e13359d6de0
li x16, 0x168822d7a76fa7dd
li x17, 0x47a0113f090a123a
li x18, 0xa3f2b0df4ff1b47f
li x19, 0x92d0a03fcd2ae4b6
li x20, 0x1852578e0992ac06
li x8, 0x6316983aac14ccf8
fmv.d.x f13, x8
li x8, 0x52e0d0cc17119c40
fmv.d.x f14, x8
li x8, 0x2f73e7a534f35585
fmv.d.x f15, x8
li x8, 0x2c0f5ed05dd25715
fmv.d.x f16, x8
li x8, 0xcddd02eee785938d
fmv.d.x f17, x8
li x8, 0x8de8ff406bf19eb
fmv.d.x f18, x8
li x8, 0xdcf34ad97795e66d
fmv.d.x f19, x8
li x8, 0x323fdf4b6277aec
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5351fca39f230236
sd x10, 0(x9)
li x10, 0xe5bce463570f2ccd
sd x10, 8(x9)
li x10, 0xec66b3f3988bf1d3
sd x10, 16(x9)
li x10, 0x44b1732fdccbec14
sd x10, 24(x9)
li x10, 0x3fc13f8f3d603e3e
sd x10, 32(x9)
li x10, 0x413e4d95fc3d0a2f
sd x10, 40(x9)
li x10, 0x33928adaccbbf47b
sd x10, 48(x9)
li x10, 0x195a040065630949
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x14, fflags, x0
fence.i
li x16, 19
csrrw x17, mcause, x16
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, 944
mulh x20, x17, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f17, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 7(x12)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 11(x9)
fsgnjx.d f14, f20, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
csrrs x17, fflags, x0
remw x16, x16, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x14, f17
csrrs x19, fflags, x0
mulh x13, x14, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3873519821 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2633687154 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0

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
