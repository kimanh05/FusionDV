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
li x13, 0x75606c5ffa1fbffc
li x14, 0x1a9a173b8cc41837
li x15, 0xd6fafb101a15239f
li x16, 0x8e5908696257f62b
li x17, 0xb4c12ce8ec62d28f
li x18, 0xbcd1256a3bf7ddee
li x19, 0xb019aca25c332d76
li x20, 0x6bac9da31238c4a0
li x8, 0xde9f22000427acf5
fmv.d.x f13, x8
li x8, 0xb78f823a6406df3e
fmv.d.x f14, x8
li x8, 0x7cfcebe1fbfefb1a
fmv.d.x f15, x8
li x8, 0x1585d1b4e85293e4
fmv.d.x f16, x8
li x8, 0x739face426abaed3
fmv.d.x f17, x8
li x8, 0x7e036a844bf6800f
fmv.d.x f18, x8
li x8, 0x334a81f52f326c6c
fmv.d.x f19, x8
li x8, 0x24b9300e0ecd1b21
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x96524be2b60faf8e
sd x10, 0(x9)
li x10, 0xf43a13aa2bfb0278
sd x10, 8(x9)
li x10, 0xd020e385da152233
sd x10, 16(x9)
li x10, 0xae368489578df983
sd x10, 24(x9)
li x10, 0xf9a2274068784ee1
sd x10, 32(x9)
li x10, 0x80a3ee4c8116879a
sd x10, 40(x9)
li x10, 0x989ab958628857d
sd x10, 48(x9)
li x10, 0xc4ad9412b76b5524
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f20, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919053
c.lwsp x14, 8(sp)
srai x18, x18, 4
csrrs x15, fflags, x0
mulw x13, x16, x14
fence.i
csrrs x14, fflags, x0
fnmsub.s f19, f20, f20, f17, dyn
csrrs x19, fflags, x0
sraw x16, x16, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x18, x20
fdiv.d f14, f17, f18, rmm
csrrs x20, fflags, x0
fclass.d x18, f20
csrrs x19, fflags, x0
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 873421585 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 740431975 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f18, dyn # Post data-sensitive cleanup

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
