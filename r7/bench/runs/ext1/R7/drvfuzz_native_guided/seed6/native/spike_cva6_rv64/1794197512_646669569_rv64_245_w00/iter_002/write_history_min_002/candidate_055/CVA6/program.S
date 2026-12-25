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
li x13, 0xb66525e7d4e763be
li x14, 0xddec3514d29cc70e
li x15, 0xbfb2f726cf9a67c
li x16, 0x983de001831e7426
li x17, 0x99c3b091771b5acb
li x18, 0x77cf2df9056a25b0
li x19, 0x1ed7ec1c32f881fc
li x20, 0x6e6d0815dc0e879c
li x8, 0xb3e76317ad0ae1f3
fmv.d.x f13, x8
li x8, 0x1e9a99ef6a830c6f
fmv.d.x f14, x8
li x8, 0x7bd4aba46bbb3c75
fmv.d.x f15, x8
li x8, 0xe5b67a312873d3aa
fmv.d.x f16, x8
li x8, 0x9fe56ea0a56a91ec
fmv.d.x f17, x8
li x8, 0xfdaef795f75d6115
fmv.d.x f18, x8
li x8, 0xa25f13c218790371
fmv.d.x f19, x8
li x8, 0xad52bc2ff34a98c7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7120931692380acb
sd x10, 0(x9)
li x10, 0x94b69c20bc5bea15
sd x10, 8(x9)
li x10, 0xd89c69ee4e64f2c
sd x10, 16(x9)
li x10, 0x61e179adfcf26a77
sd x10, 24(x9)
li x10, 0x8e3aad4484d28718
sd x10, 32(x9)
li x10, 0x81e5c1505a47781d
sd x10, 40(x9)
li x10, 0x57e1d476a6e825b7
sd x10, 48(x9)
li x10, 0xcc81e1bec365e19e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 17
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x17
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
divu x14, x16, x18
mulhu x13, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
csrrs x16, fflags, x0
divw x14, x20, x16
li x12, 2415919064
sh x14, 14(x12)
fence.i
mulhsu x16, x16, x13
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x17, fflags, x0
csrrs x14, fflags, x0
c.or x13, x13
fcvt.lu.d x17, f17, rtz
csrrs x18, fflags, x0
fdiv.d f16, f19, f14, dyn
csrrs x19, fflags, x0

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
