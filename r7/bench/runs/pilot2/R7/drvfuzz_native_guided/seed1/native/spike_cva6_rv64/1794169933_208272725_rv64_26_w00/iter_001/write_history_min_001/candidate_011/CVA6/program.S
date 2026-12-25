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
li x13, 0x1576560943baa736
li x14, 0x3c1ab07168c003d
li x15, 0x5c0a7a56959647eb
li x16, 0xe5c7975c9b3e375a
li x17, 0xc81ef6b5fcc535da
li x18, 0x771e526aeea9433a
li x19, 0x1f2697a159bfb885
li x20, 0xe4efff4a74b17b24
li x8, 0x3dd3403c39a28c30
fmv.d.x f13, x8
li x8, 0x4b59f5c64b7970e4
fmv.d.x f14, x8
li x8, 0x3495de4522221129
fmv.d.x f15, x8
li x8, 0x2288d61533c490a9
fmv.d.x f16, x8
li x8, 0xd68c7cf0ab5b0988
fmv.d.x f17, x8
li x8, 0xc6fc9055de14aa42
fmv.d.x f18, x8
li x8, 0x63ca195edd727ef0
fmv.d.x f19, x8
li x8, 0x4444318bfb82aa0c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfbc261c73dd4d7e4
sd x10, 0(x9)
li x10, 0x37bb4914f900c6e7
sd x10, 8(x9)
li x10, 0xa05395d46c60b0a2
sd x10, 16(x9)
li x10, 0xa026cfe98991df5f
sd x10, 24(x9)
li x10, 0x80b9cbfb8c496d53
sd x10, 32(x9)
li x10, 0xb835eb2f9e5702bc
sd x10, 40(x9)
li x10, 0x563c454d069fc7a6
sd x10, 48(x9)
li x10, 0x33f1fc4a4718c82b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.s.wu f18, x18, rup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7461588565745679044 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8725635560158835761 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0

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
