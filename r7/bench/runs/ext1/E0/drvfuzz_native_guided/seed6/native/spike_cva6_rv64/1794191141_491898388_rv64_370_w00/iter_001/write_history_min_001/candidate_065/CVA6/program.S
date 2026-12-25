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
li x13, 0x9540c54ef60a041f
li x14, 0xf38ec167223b8c17
li x15, 0x4cb89c6e64d727a3
li x16, 0xe6fe400bea71ed30
li x17, 0x4a75f7c50744ee99
li x18, 0x315321dba1ca83b3
li x19, 0x91c6b7becd055b33
li x20, 0x979ab33fee33ec3
li x8, 0x33e98d99102c3868
fmv.d.x f13, x8
li x8, 0x5061f51ff5581aa
fmv.d.x f14, x8
li x8, 0xa5f83a7d85553503
fmv.d.x f15, x8
li x8, 0x6396987aa6b93c73
fmv.d.x f16, x8
li x8, 0xac15663eeccfa8ba
fmv.d.x f17, x8
li x8, 0x9cde39cb7defb5e2
fmv.d.x f18, x8
li x8, 0x74b0d819785738c3
fmv.d.x f19, x8
li x8, 0xc4220781ecbffe40
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb5bb2d76492317a8
sd x10, 0(x9)
li x10, 0x357e9b45d94e9412
sd x10, 8(x9)
li x10, 0xd3f29ebfdba7d8d1
sd x10, 16(x9)
li x10, 0x2682651433a263d
sd x10, 24(x9)
li x10, 0xd42b25d434addeb6
sd x10, 32(x9)
li x10, 0x9f6fe1684b49ae65
sd x10, 40(x9)
li x10, 0x22cda708cd17d6fb
sd x10, 48(x9)
li x10, 0x2696570faf0e1548
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x16
fle.s x14, f18, f18
csrrs x20, fflags, x0
srl x19, x19, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x16, fflags, x0
srlw x13, x16, x18
csrrs x15, fflags, x0
c.addi x20, 20
fence.i
c.add x18, x19
li x8, 2415919043
fsw f14, 0(x8)
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x13, 2
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, dyn
csrrs x19, fflags, x0
c.or x14, x15
c.li x18, 26
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
csrrs x16, fflags, x0
c.lui x14, 0xfffe4
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
xor x18, x13, x18
fence.i
li x11, 2415919033
c.lw x14, 0(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x16, x13, x16
remuw x17, x20, x15
csrrwi x19, instret, 11
csrrs x16, fflags, x0
fsub.s f14, f19, f19, rup
csrrs x18, fflags, x0
fence.i
fle.d x16, f14, f16
csrrs x18, fflags, x0
c.sub x13, x14
fsqrt.d f19, f18, dyn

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
