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
li x13, 0xe64130b2937047f2
li x14, 0x1c92f330cc90e6d1
li x15, 0xed0670152c363e52
li x16, 0x5569f66029c8eed
li x17, 0xd493f486e352af
li x18, 0xc3f3b67f9dd45a88
li x19, 0xc39a6f32c6189159
li x20, 0x9ac97ffa1c72f35d
li x8, 0x7f41050bb45fcd2b
fmv.d.x f13, x8
li x8, 0xdcad987dba4af869
fmv.d.x f14, x8
li x8, 0x385c97b1cc129baf
fmv.d.x f15, x8
li x8, 0xccd51520539e5b48
fmv.d.x f16, x8
li x8, 0x4476e9347e0617e3
fmv.d.x f17, x8
li x8, 0xe99bf616463f7866
fmv.d.x f18, x8
li x8, 0x97c15bcb759dd25b
fmv.d.x f19, x8
li x8, 0x41260d19ec1073cf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5bf2ea3738416426
sd x10, 0(x9)
li x10, 0x10760f13752c19ea
sd x10, 8(x9)
li x10, 0x61019edcc18f72ca
sd x10, 16(x9)
li x10, 0x86c0298a75fba545
sd x10, 24(x9)
li x10, 0x8aac3dec40faf423
sd x10, 32(x9)
li x10, 0x7b7b634cd11ff3be
sd x10, 40(x9)
li x10, 0x92e5385b8c130f2
sd x10, 48(x9)
li x10, 0x4986597f5166b6a8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -6055974935337329690 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6876973739458167915 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
srai x15, x13, 1
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, 28
csrrs x18, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x19
sra x13, x18, x20
csrrsi x13, time, 19
c.addiw x18, 11
fle.d x15, f20, f15
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x14, x17
fcvt.w.d x14, f19, rup
csrrs x13, fflags, x0
fcvt.l.s x19, f19, dyn
csrrs x14, fflags, x0
fsgnj.d f15, f17, f17
csrrs x13, fflags, x0
fence.i
fmin.d f20, f20, f20
csrrs x18, fflags, x0
sraw x13, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
fcvt.d.w f18, x20
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x13
fsqrt.d f19, f17, dyn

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
