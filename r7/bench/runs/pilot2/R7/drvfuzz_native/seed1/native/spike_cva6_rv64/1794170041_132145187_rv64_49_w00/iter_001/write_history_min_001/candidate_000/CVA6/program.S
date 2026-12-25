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
li x13, 0x6be2590e4d544399
li x14, 0xc1c6e97170d00c24
li x15, 0xd62034f6ccee4485
li x16, 0x70691241b000e958
li x17, 0x28930e9a510128ff
li x18, 0x188ce84b49da1068
li x19, 0xa6e38b193e0f7b81
li x20, 0x3710fa4fdb1e8676
li x8, 0x6d5cac88d76610ab
fmv.d.x f13, x8
li x8, 0xe93745f9329f6c59
fmv.d.x f14, x8
li x8, 0xd0b773bb5a35a2ae
fmv.d.x f15, x8
li x8, 0x3668da5c133a0cb2
fmv.d.x f16, x8
li x8, 0x2cfa962fa7e80bbe
fmv.d.x f17, x8
li x8, 0x422128f75692dd52
fmv.d.x f18, x8
li x8, 0xd7bbbb8905587040
fmv.d.x f19, x8
li x8, 0x23fb024900a3c016
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x224ba99fd4338b26
sd x10, 0(x9)
li x10, 0xf12f8c6d6692aca1
sd x10, 8(x9)
li x10, 0x4241eccf218c10d1
sd x10, 16(x9)
li x10, 0x3ac473c2ab890dea
sd x10, 24(x9)
li x10, 0x81c172971230c00b
sd x10, 32(x9)
li x10, 0xda1ff04a390d2301
sd x10, 40(x9)
li x10, 0xc2510a0f248d15e7
sd x10, 48(x9)
li x10, 0xfa002a913cd48a12
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x17
c.or x13, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x16
li x2, 2415919061
c.swsp x19, 0(sp)
li x2, 2415919053
c.swsp x13, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3486883707 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4080221170 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f16, dyn # Post data-sensitive cleanup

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
