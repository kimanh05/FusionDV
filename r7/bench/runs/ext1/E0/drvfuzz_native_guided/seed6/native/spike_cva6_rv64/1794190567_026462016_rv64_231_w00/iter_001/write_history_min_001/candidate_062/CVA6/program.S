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
li x13, 0x5ede65164817eac2
li x14, 0xc739f167decdd319
li x15, 0xb7e96d51bf01c57b
li x16, 0x1a1bf858a6f6e16d
li x17, 0xd966d1c48ebb0f8f
li x18, 0xd841837b3091fd76
li x19, 0x5dc94e79b7310d4a
li x20, 0x5f6bb0304f4b384f
li x8, 0x6711d5c7347118ed
fmv.d.x f13, x8
li x8, 0x3658c2b996854088
fmv.d.x f14, x8
li x8, 0x7c6a2267ecec8a11
fmv.d.x f15, x8
li x8, 0xb553734e866d1536
fmv.d.x f16, x8
li x8, 0xa4ea3b2aa8d21785
fmv.d.x f17, x8
li x8, 0x11385bb3634565f8
fmv.d.x f18, x8
li x8, 0x3284166d8d926d76
fmv.d.x f19, x8
li x8, 0x1c10bb2952ddb45b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5df47a6f177ce617
sd x10, 0(x9)
li x10, 0x8f0b46b0842ab171
sd x10, 8(x9)
li x10, 0x4b70bcbed4b0feef
sd x10, 16(x9)
li x10, 0x44e189c20d14b5a3
sd x10, 24(x9)
li x10, 0xabaa1988446b104f
sd x10, 32(x9)
li x10, 0x6aac35caf479d780
sd x10, 40(x9)
li x10, 0x1c7f35fabb908330
sd x10, 48(x9)
li x10, 0x30a07f18822ced9b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
c.slli x14, 50
rem x20, x13, x18
c.li x13, 4
rem x15, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x20, x19
mulhu x17, x16, x14
li x2, 2415919066
c.ldsp x15, 0(sp)
li x8, 2415919035
lw x18, 10(x8)
fdiv.d f20, f18, f18, dyn
csrrs x15, fflags, x0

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
