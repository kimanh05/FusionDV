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
li x13, 0xf09c24e4166b0c7b
li x14, 0xcd9df0dc1c8e3798
li x15, 0xa014e3400af84f99
li x16, 0x5a3873c48116a4a7
li x17, 0x93b3a3273e37798e
li x18, 0x16bec9e157b3654
li x19, 0x3121b1b3c5a59dd4
li x20, 0xf569f2f3110e95ca
li x8, 0x27aed5fc2ccf35d4
fmv.d.x f13, x8
li x8, 0x5319fe1e3d6ce4bd
fmv.d.x f14, x8
li x8, 0xa8c3ada9ea74caab
fmv.d.x f15, x8
li x8, 0xa408c20faf8a3c65
fmv.d.x f16, x8
li x8, 0xc041c79d2c866d6d
fmv.d.x f17, x8
li x8, 0xcbb35405379f3717
fmv.d.x f18, x8
li x8, 0x6e85b283fb370f28
fmv.d.x f19, x8
li x8, 0xf0147b4199b35395
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xafe9433df35b431a
sd x10, 0(x9)
li x10, 0x78d6db9c10ce0f92
sd x10, 8(x9)
li x10, 0xd7c738c14e9abfa8
sd x10, 16(x9)
li x10, 0xed08cf7af2e041bd
sd x10, 24(x9)
li x10, 0xbce7d88600c97f3e
sd x10, 32(x9)
li x10, 0x3438417145a605a2
sd x10, 40(x9)
li x10, 0x5d55be08b16cd466
sd x10, 48(x9)
li x10, 0xf5cd57d7ca87c223
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrci x13, cycle, 0
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 20
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x20
mul x15, x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, 11
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
fcvt.wu.s x19, f17, rtz
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x17, -3472214072230881414
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0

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
