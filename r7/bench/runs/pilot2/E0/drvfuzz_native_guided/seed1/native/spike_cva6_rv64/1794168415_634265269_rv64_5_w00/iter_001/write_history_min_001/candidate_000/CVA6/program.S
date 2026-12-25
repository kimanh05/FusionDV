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
li x13, 0x7d2dbdeb37d296c4
li x14, 0x81af0187f4b82909
li x15, 0x8488104c0433509b
li x16, 0xe2cadaa9d3e26c1e
li x17, 0xe65982443cb23507
li x18, 0x14ea3755fd1939e2
li x19, 0x8a9ed7202bb3f00e
li x20, 0x8ed4776754601890
li x8, 0xce11a08e8a031ea8
fmv.d.x f13, x8
li x8, 0x89e20525bc59a311
fmv.d.x f14, x8
li x8, 0xbb4df8571e92eed5
fmv.d.x f15, x8
li x8, 0x1d71da5818e4feb0
fmv.d.x f16, x8
li x8, 0x368e5a949a5b4cad
fmv.d.x f17, x8
li x8, 0xdd3843ee0e71c3e4
fmv.d.x f18, x8
li x8, 0x544b63e571d35238
fmv.d.x f19, x8
li x8, 0x321ea7fc554f25c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa655bb0e1b2602dd
sd x10, 0(x9)
li x10, 0x69e61f60c36e744b
sd x10, 8(x9)
li x10, 0x5c2872fa5d309ee
sd x10, 16(x9)
li x10, 0xc61bdd976ecd2fc1
sd x10, 24(x9)
li x10, 0xcc739ba3a97a6d70
sd x10, 32(x9)
li x10, 0xc3d0d162ce61a042
sd x10, 40(x9)
li x10, 0xa5bed1f9082936b3
sd x10, 48(x9)
li x10, 0x98e985fa8f117158
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fence w, iw
fmin.s f13, f17, f20
csrrs x18, fflags, x0
c.addi x20, 9
remw x15, x13, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x15, fflags, x0
li x14, -4693931097353384379
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval, x14
remw x13, x20, x15
remw x13, x16, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.s f17, f16, rmm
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
