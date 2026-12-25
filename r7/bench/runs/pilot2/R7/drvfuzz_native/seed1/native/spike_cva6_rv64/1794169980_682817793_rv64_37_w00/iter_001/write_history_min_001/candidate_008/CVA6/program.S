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
li x13, 0x4b6ad446c559f874
li x14, 0x412c7b4571b3ebb5
li x15, 0x54d3116e57c2d8e7
li x16, 0xe0ed7a3ab4e28a35
li x17, 0x9014772b22d217b9
li x18, 0xc2e5f2c6f16c3332
li x19, 0x22386a3ea374607e
li x20, 0x7a7135317b2de475
li x8, 0x4db846480fb99214
fmv.d.x f13, x8
li x8, 0xa8932fe5ed65329
fmv.d.x f14, x8
li x8, 0xb41a903a0394666d
fmv.d.x f15, x8
li x8, 0xf2ade9f7250bbac5
fmv.d.x f16, x8
li x8, 0x6fd27143e7141854
fmv.d.x f17, x8
li x8, 0xeec1923a99560527
fmv.d.x f18, x8
li x8, 0x97033fee3dd16e4
fmv.d.x f19, x8
li x8, 0xae62e3734e629c69
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x822aaad9e52f13a1
sd x10, 0(x9)
li x10, 0x70c0269a843e5640
sd x10, 8(x9)
li x10, 0x3cd7b51a4448dfbc
sd x10, 16(x9)
li x10, 0xe5cc73303b26b2dc
sd x10, 24(x9)
li x10, 0x39d0c1d05e198044
sd x10, 32(x9)
li x10, 0x1284e9cde0736e50
sd x10, 40(x9)
li x10, 0x3e8ef29562880d93
sd x10, 48(x9)
li x10, 0x26a27177a79559f5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f16, f20, f18, rdn
csrrs x13, fflags, x0
csrrci x20, fflags, 3
fnmadd.d f19, f19, f20, f15, rup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 5
fence.i
li x13, 5042354908203317436
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval2, x13
c.add x14, x14
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 8(x11)
csrrs x19, fflags, x0
fcvt.lu.s x15, f20, dyn
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x16
fadd.s f16, f19, f19, dyn
csrrs x17, fflags, x0
c.sub x15, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
c.lui x19, 0xfffff
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x15, x17, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 8
fence orw, w
fmax.d f15, f16, f17
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
fnmadd.s f20, f18, f17, f19, dyn
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 51
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x13, x14, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x15
li x10, 2415919061
c.lw x15, 8(x10)
c.nop
mulhu x18, x17, x14
xor x14, x17, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x17, x14
fence.i
csrrs x15, fflags, x0
csrrs x13, fflags, x0
fdiv.d f16, f18, f18, dyn
csrrs x13, fflags, x0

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
