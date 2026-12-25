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
li x13, 0x94bb2988947ca292
li x14, 0xb4fee075ee02403f
li x15, 0x4be1e6fc47c19d9c
li x16, 0x8476e5604d233515
li x17, 0x19462af18ea6fe5a
li x18, 0x1cb29e1d51c92ba2
li x19, 0xcdd7c31997a3aebc
li x20, 0xf4c4fbc4ebd67416
li x8, 0x492f5772fdbd5a12
fmv.d.x f13, x8
li x8, 0x5028f565c9663ccc
fmv.d.x f14, x8
li x8, 0x692f9c1173cf440b
fmv.d.x f15, x8
li x8, 0x3b5c504bbde3ac07
fmv.d.x f16, x8
li x8, 0x488f55b32d0e0a5c
fmv.d.x f17, x8
li x8, 0x154368a871e4f210
fmv.d.x f18, x8
li x8, 0xba16091f67684f5e
fmv.d.x f19, x8
li x8, 0x24afe3bd83998464
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xad24c26ccb8f21ba
sd x10, 0(x9)
li x10, 0x3e2b3d55c15994ae
sd x10, 8(x9)
li x10, 0x32eb6e0adaff9a7
sd x10, 16(x9)
li x10, 0x6462fb4711da7f88
sd x10, 24(x9)
li x10, 0xc578e4eb0647b93c
sd x10, 32(x9)
li x10, 0x7915318f7b6548fe
sd x10, 40(x9)
li x10, 0x91ae4b674cf68ba8
sd x10, 48(x9)
li x10, 0xab351d2b4e103a94
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, 4
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x16
fadd.s f18, f20, f14, rtz
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x12)
csrrs x20, fflags, x0
fsub.s f20, f15, f17, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x15, x18, x16
fcvt.wu.s x13, f19, rne
csrrs x13, fflags, x0
fdiv.s f19, f19, f15, rup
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
