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
li x13, 0xc61df7ac462707ee
li x14, 0xf7da5c97766dd3d4
li x15, 0x60bb6397f437f52a
li x16, 0x97e3d5881e47c4df
li x17, 0xc67c6252f9f5da46
li x18, 0xeffdb9cf6c0cb92f
li x19, 0x46529dc717ff2366
li x20, 0x15f4d6ab67bc040d
li x8, 0x13cfa8cf817e494a
fmv.d.x f13, x8
li x8, 0xce5dc911f02d1be2
fmv.d.x f14, x8
li x8, 0x3da5637252eb7763
fmv.d.x f15, x8
li x8, 0xa22e92975e3906c1
fmv.d.x f16, x8
li x8, 0x35b77a01b286ffe5
fmv.d.x f17, x8
li x8, 0xc06f05a3c6ca7139
fmv.d.x f18, x8
li x8, 0xfd23d805c1a23ece
fmv.d.x f19, x8
li x8, 0xe1c88864a3b51ebb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8a6982fe32b3ff36
sd x10, 0(x9)
li x10, 0x706b5e6859a8e6db
sd x10, 8(x9)
li x10, 0x78cfdac038cbab00
sd x10, 16(x9)
li x10, 0x301f1e8cce87374
sd x10, 24(x9)
li x10, 0x59f97a3da2c73264
sd x10, 32(x9)
li x10, 0xb2296d7ebd41d1d1
sd x10, 40(x9)
li x10, 0x935b73c631a71801
sd x10, 48(x9)
li x10, 0x50e35ef4e9710696
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x18, fflags, x0
li x12, 2415919047
c.lw x13, 12(x12)
mulhsu x13, x15, x15
fmax.s f17, f17, f18
csrrs x16, fflags, x0
fclass.d x14, f17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi x16, 3
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x15
fence.i
and x13, x19, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 9(x11)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x16
c.li x19, 26
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x14
fmv.x.d x14, f20
csrrs x13, fflags, x0
fence.i
c.addi x14, -23
mulw x18, x13, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 8
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 0(x12)
fence.i
fdiv.s f14, f13, f13, rne
csrrs x16, fflags, x0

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
