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
li x13, 0x6a4092afef7ac6dc
li x14, 0x39eee590ddc01277
li x15, 0xd33e20c712542270
li x16, 0x575ccd9c9a397934
li x17, 0x9aee0f1c5bacd5fb
li x18, 0xf570aed35e64162c
li x19, 0xfe2f172d8b020a66
li x20, 0xce2000cb2d4e831d
li x8, 0xcb2beb5bc36b7191
fmv.d.x f13, x8
li x8, 0xc23f1cd954a85170
fmv.d.x f14, x8
li x8, 0x71bcd976099c01dc
fmv.d.x f15, x8
li x8, 0x51262803899201ff
fmv.d.x f16, x8
li x8, 0xdfdcb874f383f233
fmv.d.x f17, x8
li x8, 0xf1b63bb4fe33f02e
fmv.d.x f18, x8
li x8, 0xd73771c3c109379a
fmv.d.x f19, x8
li x8, 0xdcfbcf2e2ad46943
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef9c7e8e4bb4409b
sd x10, 0(x9)
li x10, 0x5d5f949b8a8623ef
sd x10, 8(x9)
li x10, 0x88a96a2b106912e
sd x10, 16(x9)
li x10, 0xb175ca02c53b5da4
sd x10, 24(x9)
li x10, 0xa081d1e0b7eee184
sd x10, 32(x9)
li x10, 0xbfe8d5bf5c1a5875
sd x10, 40(x9)
li x10, 0xcc6794da6dce6001
sd x10, 48(x9)
li x10, 0x1ab200a659806d54
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f20, f15, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f17, f19, f17
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fmax.d f16, f18, f19
csrrs x18, fflags, x0
lui x15, 663552
fdiv.s f16, f15, f15, dyn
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
