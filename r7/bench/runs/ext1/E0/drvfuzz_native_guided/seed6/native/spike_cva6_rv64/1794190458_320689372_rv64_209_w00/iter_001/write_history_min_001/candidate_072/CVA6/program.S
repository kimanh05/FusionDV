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
li x13, 0x3e43876cc238602e
li x14, 0x54c00a316135751f
li x15, 0x1e177dd1ccfadcf6
li x16, 0xb6f6809f7c505a61
li x17, 0xa02122caf159cbf5
li x18, 0x6570294d1fa8d46f
li x19, 0x4bfd1ede445fc1a6
li x20, 0xdec13e390e54220f
li x8, 0xef84716a439f407f
fmv.d.x f13, x8
li x8, 0xa658bf5637444b2a
fmv.d.x f14, x8
li x8, 0x3e038960643ca864
fmv.d.x f15, x8
li x8, 0xe4eb5b4fa8d20d94
fmv.d.x f16, x8
li x8, 0xf2320310309cc72c
fmv.d.x f17, x8
li x8, 0x5bbc124c72f9cbe7
fmv.d.x f18, x8
li x8, 0x2a27e3e38321a2dc
fmv.d.x f19, x8
li x8, 0xbde582764a5ae8a2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4b05fad8b98e9c4e
sd x10, 0(x9)
li x10, 0x8dd0f5fb80352461
sd x10, 8(x9)
li x10, 0x19c4b3f130695033
sd x10, 16(x9)
li x10, 0x8310b161c6d4d56c
sd x10, 24(x9)
li x10, 0x86109bd7a6d4760e
sd x10, 32(x9)
li x10, 0xa54a82c96c6820ae
sd x10, 40(x9)
li x10, 0x89f5f55f7936bb25
sd x10, 48(x9)
li x10, 0x90eed3d9d233df4e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 229901912 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3644777529 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f19, dyn # Post data-sensitive cleanup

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
