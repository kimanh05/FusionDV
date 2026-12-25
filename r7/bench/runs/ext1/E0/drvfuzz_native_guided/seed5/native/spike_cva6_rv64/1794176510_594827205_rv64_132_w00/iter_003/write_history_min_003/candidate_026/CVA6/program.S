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
li x13, 0x9dad459abfd54a01
li x14, 0xcdaec21d02b45984
li x15, 0x6d6d9cc38e7c11ba
li x16, 0x44740a8572137f5e
li x17, 0x81739c3f52e76f4e
li x18, 0x27644b10bf09d80a
li x19, 0x59d31b62b7c5b192
li x20, 0x39cc8e4fb0bb2a7b
li x8, 0x76834d1bdbc93db6
fmv.d.x f13, x8
li x8, 0x42aac81c4945be50
fmv.d.x f14, x8
li x8, 0xc79a8aab4e63668c
fmv.d.x f15, x8
li x8, 0xc08315a3d09aa56d
fmv.d.x f16, x8
li x8, 0xcad0af1660b396a9
fmv.d.x f17, x8
li x8, 0x463ead552cb7a5cb
fmv.d.x f18, x8
li x8, 0xae660239cf13a101
fmv.d.x f19, x8
li x8, 0x33a60c4e8957d7f8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd98a228691a97121
sd x10, 0(x9)
li x10, 0xea5ec0e5cbe45713
sd x10, 8(x9)
li x10, 0x9ef0f7fa1b30efd3
sd x10, 16(x9)
li x10, 0x50ec31c4c994e775
sd x10, 24(x9)
li x10, 0xa9c15f1ca90415a3
sd x10, 32(x9)
li x10, 0x8f2473b74e459b88
sd x10, 40(x9)
li x10, 0xdcf08004c795aa6d
sd x10, 48(x9)
li x10, 0x17ccbaa849f889df
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 1(x8)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 8(x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x13
fcvt.d.lu f13, x13, rne
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 1
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f18, dyn # Post data-sensitive cleanup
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
