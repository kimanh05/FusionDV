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
li x13, 0xa826e9e8c198aaad
li x14, 0x452d92dd18e76a1d
li x15, 0x90244782f6ab0a2b
li x16, 0xe05e58aec8ef171e
li x17, 0x4d473c0edeaaa552
li x18, 0x59054513adc8c264
li x19, 0x102b0fbff98d068c
li x20, 0x2678ba1a6dcd726b
li x8, 0x156ccfac84f61c93
fmv.d.x f13, x8
li x8, 0xae90e84bf8a1cb8b
fmv.d.x f14, x8
li x8, 0xcdb2e9fe84f97253
fmv.d.x f15, x8
li x8, 0x9432089a82129bed
fmv.d.x f16, x8
li x8, 0x5c8c60401fda6ce1
fmv.d.x f17, x8
li x8, 0xb90882a52283128
fmv.d.x f18, x8
li x8, 0xdefa04729b7a329a
fmv.d.x f19, x8
li x8, 0xab61f82c4f1b229d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf2656bb0c6010955
sd x10, 0(x9)
li x10, 0x3ecabd385ca54776
sd x10, 8(x9)
li x10, 0x904332701f159349
sd x10, 16(x9)
li x10, 0x8a14b0c083c80060
sd x10, 24(x9)
li x10, 0xb5c156bf35e1c943
sd x10, 32(x9)
li x10, 0x420949f7fb39bdcb
sd x10, 40(x9)
li x10, 0xd618d53f7cf18402
sd x10, 48(x9)
li x10, 0xf3d75a3f4e7649d0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, dyn # Post data-sensitive cleanup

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
