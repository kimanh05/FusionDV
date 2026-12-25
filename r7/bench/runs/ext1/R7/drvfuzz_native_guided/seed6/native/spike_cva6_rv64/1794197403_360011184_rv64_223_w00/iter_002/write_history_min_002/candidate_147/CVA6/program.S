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
li x13, 0x17278e999af6c2fb
li x14, 0x25c77a82eb94d7ca
li x15, 0xc597754856399ece
li x16, 0xf86fe7d96c995f90
li x17, 0x11e7799b196c8a9c
li x18, 0x185feb4fb8b1113e
li x19, 0x7341b07aea919f05
li x20, 0xbfa57b7c9460bf85
li x8, 0x4c1a9bd67348c9f1
fmv.d.x f13, x8
li x8, 0xbaa369a75a803653
fmv.d.x f14, x8
li x8, 0x3fd86c3a28d45031
fmv.d.x f15, x8
li x8, 0x5fa0ee4530327afd
fmv.d.x f16, x8
li x8, 0xaaca10ed99f38a0
fmv.d.x f17, x8
li x8, 0x6a5cf394c9484e45
fmv.d.x f18, x8
li x8, 0xa2f1bd064b26b951
fmv.d.x f19, x8
li x8, 0x923896c0290550da
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb1f2e383611350d1
sd x10, 0(x9)
li x10, 0x234aeb27275beabe
sd x10, 8(x9)
li x10, 0xa6ed316d3b9fb00f
sd x10, 16(x9)
li x10, 0x8d55a26be76420f8
sd x10, 24(x9)
li x10, 0x6ef1d8c01ba108eb
sd x10, 32(x9)
li x10, 0x89fcf4db27dd13f0
sd x10, 40(x9)
li x10, 0x8c56fb23e307487d
sd x10, 48(x9)
li x10, 0x5897438ad685ec4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f15, x17, rtz
csrrs x13, fflags, x0
fmv.x.d x14, f18
csrrs x17, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x10)
fcvt.d.lu f15, x20, dyn
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulhu x17, x18, x14
fdiv.d f18, f14, f17, rup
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
