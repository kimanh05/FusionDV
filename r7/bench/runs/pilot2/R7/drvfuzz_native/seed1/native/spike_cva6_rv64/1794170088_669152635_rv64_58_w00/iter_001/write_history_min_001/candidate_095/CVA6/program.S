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
li x13, 0xf663ec99e368d91d
li x14, 0x6d976ddf794a6b86
li x15, 0xb1a4dc72f9f4dc37
li x16, 0xac340522383d091b
li x17, 0x76c46f68c7b4b8cd
li x18, 0x5a3363f655e3ade9
li x19, 0xe6fcbb30c04bcfd1
li x20, 0x1f04e2ba501229be
li x8, 0x8f58e8a7a4dd078e
fmv.d.x f13, x8
li x8, 0x17f821769b9f0c6
fmv.d.x f14, x8
li x8, 0x546dd7be02c1132e
fmv.d.x f15, x8
li x8, 0x14fc9739e0f333dd
fmv.d.x f16, x8
li x8, 0x2d0b450350e76c50
fmv.d.x f17, x8
li x8, 0xa9b72a74bb027cf9
fmv.d.x f18, x8
li x8, 0xdc7e2d881bf5a75
fmv.d.x f19, x8
li x8, 0x1576c9717feb35d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7d2d289f5e3bf925
sd x10, 0(x9)
li x10, 0x6ba9b9e470d18569
sd x10, 8(x9)
li x10, 0x9e7e1db3b54ba7b4
sd x10, 16(x9)
li x10, 0xe073fa20c30594c6
sd x10, 24(x9)
li x10, 0x13495a418ec7a533
sd x10, 32(x9)
li x10, 0xfe1b4d090cef5437
sd x10, 40(x9)
li x10, 0x732224c3236a6de5
sd x10, 48(x9)
li x10, 0x80f7c4ee2b49d1ce
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.s f20, f14, f17, dyn # Post data-sensitive cleanup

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
