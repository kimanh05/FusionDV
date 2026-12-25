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
li x13, 0x59aef1d0be751a61
li x14, 0x4008e95a78b0b6d5
li x15, 0x9511f7da37825bf8
li x16, 0x33a22e9c0c46ef01
li x17, 0xb0891efe4598b312
li x18, 0x88419cfe4b34210a
li x19, 0x6e5a72b323eb8213
li x20, 0x8021795da2c1b5e2
li x8, 0x4a9e650c3125f6fe
fmv.d.x f13, x8
li x8, 0x894de66c996d256b
fmv.d.x f14, x8
li x8, 0x31046ac3e58ac64a
fmv.d.x f15, x8
li x8, 0x2cfcab21c102d3e6
fmv.d.x f16, x8
li x8, 0xae4975bdb88b4020
fmv.d.x f17, x8
li x8, 0xf71bf3a73da1c2d5
fmv.d.x f18, x8
li x8, 0x21296db397b48fe2
fmv.d.x f19, x8
li x8, 0x16cd463f77a5f839
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x378bd51b38ac969d
sd x10, 0(x9)
li x10, 0x3ff66ab2bba2584f
sd x10, 8(x9)
li x10, 0x2002a3f7cb95d6da
sd x10, 16(x9)
li x10, 0xaf2b72623d419d1a
sd x10, 24(x9)
li x10, 0x15d7ed16a13f587f
sd x10, 32(x9)
li x10, 0x141de661ab774f2e
sd x10, 40(x9)
li x10, 0x731f4d367d50692a
sd x10, 48(x9)
li x10, 0x5bff3c83fcb42047
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
or x20, x18, x18
fsgnjx.d f18, f18, f13
csrrs x14, fflags, x0
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, dyn # Post data-sensitive cleanup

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
