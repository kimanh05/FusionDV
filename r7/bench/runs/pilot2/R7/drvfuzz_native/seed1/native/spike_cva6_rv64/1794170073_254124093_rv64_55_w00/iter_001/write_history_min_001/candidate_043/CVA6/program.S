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
li x13, 0x840e5f2e9732d6b5
li x14, 0x96f2772b8353f0c7
li x15, 0x43f747cf9f0c05b
li x16, 0xf6f928019752fd51
li x17, 0x6bde249ba0a365ba
li x18, 0x6c59fcab95e20884
li x19, 0xe9fe3d42b3c19110
li x20, 0xf13ad5d14808bd07
li x8, 0x4476f4374e10368e
fmv.d.x f13, x8
li x8, 0x4c6491246819cb67
fmv.d.x f14, x8
li x8, 0xb39cd983cebe5246
fmv.d.x f15, x8
li x8, 0xa2863702c671de00
fmv.d.x f16, x8
li x8, 0xa7510d6fe31fa6c2
fmv.d.x f17, x8
li x8, 0x3aa35c66d35bd087
fmv.d.x f18, x8
li x8, 0xf8986b8a1036c3bd
fmv.d.x f19, x8
li x8, 0xf414a83e75ae1fd7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb676f4352c2df428
sd x10, 0(x9)
li x10, 0x997c1ed75fc2bb99
sd x10, 8(x9)
li x10, 0x5395bc063dd5c8ec
sd x10, 16(x9)
li x10, 0xea66d55e8e4dd420
sd x10, 24(x9)
li x10, 0x6f35aa54c339c857
sd x10, 32(x9)
li x10, 0x5cada553abc5d040
sd x10, 40(x9)
li x10, 0xaaf331942ca2cfc8
sd x10, 48(x9)
li x10, 0xdecd8d2f7cfaacfd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 437057061 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1043063418 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f17, dyn # Post data-sensitive cleanup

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
