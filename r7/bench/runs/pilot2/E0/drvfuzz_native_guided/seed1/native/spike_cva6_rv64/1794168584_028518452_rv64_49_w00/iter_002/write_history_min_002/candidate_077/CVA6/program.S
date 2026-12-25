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
li x13, 0xed1079e3e0549b49
li x14, 0xf2062c0e417848af
li x15, 0x21f96401ba084f09
li x16, 0xbfa4ae3aeb68071b
li x17, 0xe8dad698414d18b3
li x18, 0xa19f88252d426b3
li x19, 0xc76d8fe9173994e7
li x20, 0xe99ccd5cf0941e66
li x8, 0x783af575e3745561
fmv.d.x f13, x8
li x8, 0xc517276807e730ea
fmv.d.x f14, x8
li x8, 0xb8dcbd66fb649b2d
fmv.d.x f15, x8
li x8, 0xca2350a0357d88c0
fmv.d.x f16, x8
li x8, 0xb1490ba75b9e3d3
fmv.d.x f17, x8
li x8, 0x63bfd98c6cea4421
fmv.d.x f18, x8
li x8, 0xb6520e2210013348
fmv.d.x f19, x8
li x8, 0xe406b06feea61e87
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9cbe35c7eece7070
sd x10, 0(x9)
li x10, 0x8de63c0700a9b75d
sd x10, 8(x9)
li x10, 0x8fa14c538d330028
sd x10, 16(x9)
li x10, 0x3c25d9cae26b10d5
sd x10, 24(x9)
li x10, 0x2b3324a7115d841
sd x10, 32(x9)
li x10, 0xee185606b3b07fa9
sd x10, 40(x9)
li x10, 0xab4d2d59a6d1422b
sd x10, 48(x9)
li x10, 0x39c805e0ed456174
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f17, f13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2857017559945312584 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -7953261287005428982 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.d f17, f14, f20, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
sll x19, x15, x20
c.li x15, 16
mulhsu x18, x15, x20
csrrsi x17, fcsr, 18
fence.i
li x17, 146
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, fcsr, x17
c.srli x14, 51
fence.i
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x17, x18, 2
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x19, 181
li x10, 2415919054
sh x17, 0(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919034
lhu x17, 3(x9)
csrrwi x19, instret, 21
fmadd.d f20, f20, f16, f16, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1155914879 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 487316212 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
csrrs x18, fflags, x0
fence.i
li x11, 2415919043
fsw f17, 8(x11)
csrrs x14, fflags, x0
fence.i
c.addw x13, x15
fdiv.d f20, f16, f17, rmm
csrrs x16, fflags, x0
fence.i
fdiv.s f18, f20, f13, rtz
csrrs x19, fflags, x0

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
