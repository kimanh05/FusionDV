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
li x13, 0x81bdc4bf1cda89e6
li x14, 0x382e155672af7109
li x15, 0x41b17d65261646f9
li x16, 0x59df99a6b373fc4f
li x17, 0xef0ed5f2caeae42d
li x18, 0x286b911a2315d752
li x19, 0xb0e773dfa8927b24
li x20, 0x54cb39e6f063fe84
li x8, 0x53b441efa69e21fb
fmv.d.x f13, x8
li x8, 0xdae1b1002db2253b
fmv.d.x f14, x8
li x8, 0x76233d44bf1de1a3
fmv.d.x f15, x8
li x8, 0xed0e4c67a8c95ef
fmv.d.x f16, x8
li x8, 0xed03f375d442f25f
fmv.d.x f17, x8
li x8, 0xb5dbf1daaa56bdca
fmv.d.x f18, x8
li x8, 0xbd67cea1c6e3d47c
fmv.d.x f19, x8
li x8, 0x1424427187f5d93f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe210bb38a09328da
sd x10, 0(x9)
li x10, 0xf1a99abe7a134498
sd x10, 8(x9)
li x10, 0x56bd706871d67f89
sd x10, 16(x9)
li x10, 0xf46246be5bc24eaf
sd x10, 24(x9)
li x10, 0xc3734f1c6b719317
sd x10, 32(x9)
li x10, 0x3bd42883ecf27278
sd x10, 40(x9)
li x10, 0x2292ae4150ce1dde
sd x10, 48(x9)
li x10, 0x48ca0c7a149a5951
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.d.w f14, x15
csrrs x16, fflags, x0
fcvt.w.d x15, f15, rup
csrrs x16, fflags, x0
fcvt.s.wu f16, x17, rne
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, rne
csrrs x19, fflags, x0
fcvt.wu.s x19, f14, rmm
csrrs x20, fflags, x0
fcvt.wu.d x19, f18, rmm
csrrs x17, fflags, x0
fcvt.s.w f17, x18, rtz
csrrs x18, fflags, x0
fcvt.s.l f18, x18, rup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f18, x16, rtz
csrrs x15, fflags, x0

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
