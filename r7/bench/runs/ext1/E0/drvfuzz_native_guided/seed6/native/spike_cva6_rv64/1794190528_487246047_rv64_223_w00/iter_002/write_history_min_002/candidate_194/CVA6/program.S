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
li x13, 0xc44bbd2b5110bc9f
li x14, 0x5794eb72003cd60f
li x15, 0x6db8a460e54b99cc
li x16, 0xa64bb07602a23583
li x17, 0x8eca3b72ac6b0a0a
li x18, 0x3a748c44328ae9dc
li x19, 0x61c243dea0551867
li x20, 0x9ef6f0d3fb3ab5ed
li x8, 0xf0e899d9b12da1be
fmv.d.x f13, x8
li x8, 0x57d5150453d3f8fd
fmv.d.x f14, x8
li x8, 0x67a499feadc28f17
fmv.d.x f15, x8
li x8, 0x87b9fc011df5bd8a
fmv.d.x f16, x8
li x8, 0x7cd42b6456d036a6
fmv.d.x f17, x8
li x8, 0x1e9b3e3ac4a8f0f0
fmv.d.x f18, x8
li x8, 0x7d82cb724d31263f
fmv.d.x f19, x8
li x8, 0xba42ef561d26247e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf7a1c1067d12945c
sd x10, 0(x9)
li x10, 0x5ff6ae91e5b96523
sd x10, 8(x9)
li x10, 0x324f4f833d624ef2
sd x10, 16(x9)
li x10, 0x6dbe45184c81c742
sd x10, 24(x9)
li x10, 0xac82a3a31dfa9967
sd x10, 32(x9)
li x10, 0xa314e5b1026703bc
sd x10, 40(x9)
li x10, 0xa4f139989801d714
sd x10, 48(x9)
li x10, 0x3562badd3ebe843d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.wu f17, x18
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2009476379 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3020667636 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f14, dyn # Post data-sensitive cleanup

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
