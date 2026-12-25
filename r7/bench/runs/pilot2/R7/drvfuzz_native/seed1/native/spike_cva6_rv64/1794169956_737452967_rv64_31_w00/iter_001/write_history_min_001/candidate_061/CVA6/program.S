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
li x13, 0x61f9bfee92d4039c
li x14, 0x612c4b61d45dc902
li x15, 0xda2db0157a0e27aa
li x16, 0x9a6909701a36f267
li x17, 0xfc6c910715430b59
li x18, 0x8cad43bbd5aaec60
li x19, 0x65fe08ddf68b6e41
li x20, 0x9259b5ffec2e54e3
li x8, 0xc44f5fcd49d9f941
fmv.d.x f13, x8
li x8, 0x12e6f4cc41f6d3d1
fmv.d.x f14, x8
li x8, 0xfd56278dcb655741
fmv.d.x f15, x8
li x8, 0x7642b41774f4209a
fmv.d.x f16, x8
li x8, 0x50cd7c977238ae56
fmv.d.x f17, x8
li x8, 0x6e6bdaaada17d86c
fmv.d.x f18, x8
li x8, 0x74947e8fc93d0ba2
fmv.d.x f19, x8
li x8, 0x19a1bb767ade0c80
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x47b02839d5f4729b
sd x10, 0(x9)
li x10, 0xb6deff2cf47e3dec
sd x10, 8(x9)
li x10, 0x87cc4fc229861871
sd x10, 16(x9)
li x10, 0xbb32d84dc969f5b4
sd x10, 24(x9)
li x10, 0x3186a4a95eca8778
sd x10, 32(x9)
li x10, 0xacf8bc9d610272af
sd x10, 40(x9)
li x10, 0x45f07a8befdf504d
sd x10, 48(x9)
li x10, 0x9ccfff0c26c6f16
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4206213764 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1516712561 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f19, dyn # Post data-sensitive cleanup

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
