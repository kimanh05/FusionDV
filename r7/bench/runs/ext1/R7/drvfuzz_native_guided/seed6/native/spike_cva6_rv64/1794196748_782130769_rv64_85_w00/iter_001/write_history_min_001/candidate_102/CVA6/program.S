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
li x13, 0x1f31fbb73468cb26
li x14, 0x2192c70537c668d4
li x15, 0x292abaeede6b3278
li x16, 0xae8cd0829c58698d
li x17, 0x1058201218fb3453
li x18, 0x60725a074b22ed27
li x19, 0x7e3507476099f391
li x20, 0x7ed0d3fc4338f10f
li x8, 0xe7a1cee1605c53b6
fmv.d.x f13, x8
li x8, 0x9c6966f107adb356
fmv.d.x f14, x8
li x8, 0x83134db4ef6698ea
fmv.d.x f15, x8
li x8, 0x579a81d9ef14d273
fmv.d.x f16, x8
li x8, 0xbbdf60532dc68db7
fmv.d.x f17, x8
li x8, 0x2d5df5b404683b98
fmv.d.x f18, x8
li x8, 0xcd878edcde3227c9
fmv.d.x f19, x8
li x8, 0x49fcf9d9bcd87662
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef6cd9539a4b784a
sd x10, 0(x9)
li x10, 0xecccab5e64a3d598
sd x10, 8(x9)
li x10, 0xb7ec3c6c818d8719
sd x10, 16(x9)
li x10, 0x55471d409ab5b9b5
sd x10, 24(x9)
li x10, 0x2dc3b3095b1c1de5
sd x10, 32(x9)
li x10, 0x65193d46ab457243
sd x10, 40(x9)
li x10, 0x79247571a96ddd9d
sd x10, 48(x9)
li x10, 0xe1d4c3b09513498c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f19, f20, f20, dyn
csrrs x13, fflags, x0
fnmadd.d f18, f18, f20, f13, rtz
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 5(x10)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrs x14, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 7(x9)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 46
fsqrt.s f15, f13, rup
csrrs x18, fflags, x0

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
