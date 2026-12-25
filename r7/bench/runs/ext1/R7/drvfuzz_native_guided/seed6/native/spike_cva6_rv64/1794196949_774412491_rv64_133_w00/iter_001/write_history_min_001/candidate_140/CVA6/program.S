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
li x13, 0xcda666262d9a6e2
li x14, 0x7a0453680b35bd94
li x15, 0x505eb4b12e49b0e6
li x16, 0xeb37abf9e1dd3d0c
li x17, 0x80539fc15fbc75eb
li x18, 0xbc66c77d9736bc85
li x19, 0xcb0511dc7aeda7bd
li x20, 0x705e3f4c15184f69
li x8, 0x53ffe1b8435f93ae
fmv.d.x f13, x8
li x8, 0xe3aef3780f9780f9
fmv.d.x f14, x8
li x8, 0xcd91af30a44c2161
fmv.d.x f15, x8
li x8, 0x2404d552819e4acf
fmv.d.x f16, x8
li x8, 0xbd073f0b5fb712b2
fmv.d.x f17, x8
li x8, 0xd8040c69716775f
fmv.d.x f18, x8
li x8, 0xa00b552da2127c0d
fmv.d.x f19, x8
li x8, 0x5c14b65bfd511f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2d80d1e33e708ba6
sd x10, 0(x9)
li x10, 0xd48e03be1da3e887
sd x10, 8(x9)
li x10, 0xa44a4c50b0e006c5
sd x10, 16(x9)
li x10, 0x611b204e30f35896
sd x10, 24(x9)
li x10, 0x61b6de78e4ae22df
sd x10, 32(x9)
li x10, 0xb985e75ffaf32018
sd x10, 40(x9)
li x10, 0xd116864cb341b18e
sd x10, 48(x9)
li x10, 0xeadcf344d01a5a5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4301243744324735355 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1819254551449226672 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f20, dyn # Post data-sensitive cleanup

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
