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
li x13, 0x6e46ca374c92e2c3
li x14, 0x8520abe1fe31394e
li x15, 0x4d9208bf8e811a5
li x16, 0x3cc1a1681e59e5dd
li x17, 0xd74574043adbe0a4
li x18, 0x8bf9c9c790a6a9b4
li x19, 0xcf23711959f48d5b
li x20, 0x6196be8fad2ce23d
li x8, 0x7a0a144e4bcd5361
fmv.d.x f13, x8
li x8, 0xe67281c94be4f705
fmv.d.x f14, x8
li x8, 0x5aaa39f06626ed40
fmv.d.x f15, x8
li x8, 0xa87ab5fc36654a0f
fmv.d.x f16, x8
li x8, 0x1dd3bdce50ceb4b
fmv.d.x f17, x8
li x8, 0x85912b132ecdf0c6
fmv.d.x f18, x8
li x8, 0x5f3dfdaefe9779d8
fmv.d.x f19, x8
li x8, 0x46dbbda1d16e7a46
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7f9fd7be8d0d9da4
sd x10, 0(x9)
li x10, 0xbd6ef2505bb097a3
sd x10, 8(x9)
li x10, 0xb5f67c79c2bd5cf4
sd x10, 16(x9)
li x10, 0xd4953720e510fe71
sd x10, 24(x9)
li x10, 0x41c005dc241da237
sd x10, 32(x9)
li x10, 0xe81ebdee423155de
sd x10, 40(x9)
li x10, 0x119d8f1a6208a97b
sd x10, 48(x9)
li x10, 0xf126904fa8cfe261
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
or x15, x20, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f16, f17, f16, rmm
csrrs x18, fflags, x0
li x20, 3796546861520337084
csrrw x18, dpc, x20
li x12, 2415919059
lw x15, 8(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 303937474 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1188379331 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 29
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
fmax.d f18, f13, f17
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x10)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x17, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fmul.d f19, f17, f17, rmm
csrrs x20, fflags, x0
c.mv x18, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x15, 1314
fcvt.w.s x19, f13, rup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x19
mul x18, x19, x16
fence.i
li x2, 2415919053
c.sdsp x14, 0(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fmin.d f17, f14, f20
csrrs x17, fflags, x0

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
