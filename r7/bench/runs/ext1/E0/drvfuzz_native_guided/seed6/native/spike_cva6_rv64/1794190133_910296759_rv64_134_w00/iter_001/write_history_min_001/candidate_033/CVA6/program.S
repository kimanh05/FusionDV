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
li x13, 0xd4c57e3342b68fa1
li x14, 0x25b03f2571ce9f2b
li x15, 0x2698dc3110a59760
li x16, 0x837a8a03586856a7
li x17, 0xb498898b94b80dc2
li x18, 0x1768de38ccac5b65
li x19, 0x7abc9e7e3659098
li x20, 0xafa59b3d76147fcd
li x8, 0x1d94c9c9cabb4629
fmv.d.x f13, x8
li x8, 0xf1c3dfeafafbaeea
fmv.d.x f14, x8
li x8, 0xd59231cbf3a540c9
fmv.d.x f15, x8
li x8, 0x242592aa5b4df0d7
fmv.d.x f16, x8
li x8, 0x840ed9a8e2cb524f
fmv.d.x f17, x8
li x8, 0x27917b39cfcc2e2f
fmv.d.x f18, x8
li x8, 0xae7c7b0aa9a4cdf6
fmv.d.x f19, x8
li x8, 0x11384636dea9ce8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe70c706de28e69c6
sd x10, 0(x9)
li x10, 0xdd8f80b4208c56a6
sd x10, 8(x9)
li x10, 0x5748f5fdb5ad6c63
sd x10, 16(x9)
li x10, 0x6502b86cbe8b404a
sd x10, 24(x9)
li x10, 0x371e8d7654ad7119
sd x10, 32(x9)
li x10, 0x68476c50fae8b845
sd x10, 40(x9)
li x10, 0x2722f4c6605b082c
sd x10, 48(x9)
li x10, 0xfd6d3ec7920ac7c4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 12
csrrs x15, fflags, x0
fence.i
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x19
fdiv.s f16, f17, f13, rdn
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
