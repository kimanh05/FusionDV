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
li x13, 0x33bb5fd8073f9300
li x14, 0x68fd07637d0f37ca
li x15, 0x25aca64265fd6702
li x16, 0x2e3104bca32e49d6
li x17, 0xfd3018eee31861d1
li x18, 0xecd04eab1cfdbd19
li x19, 0xfec67a8f0bd46620
li x20, 0xf19009baff1e1a77
li x8, 0xe75680acf3aacd5d
fmv.d.x f13, x8
li x8, 0x3bbeba7e2e665835
fmv.d.x f14, x8
li x8, 0xdfea80a8f6a09dce
fmv.d.x f15, x8
li x8, 0xc2c5f3de9da514e4
fmv.d.x f16, x8
li x8, 0xebece3beae24d2ad
fmv.d.x f17, x8
li x8, 0xa5c384b3ad643d83
fmv.d.x f18, x8
li x8, 0xeae244c8b80c2a5e
fmv.d.x f19, x8
li x8, 0xca6def3cbc94ba27
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf02505796554f0a1
sd x10, 0(x9)
li x10, 0x25a6e667001a5f16
sd x10, 8(x9)
li x10, 0x7cefc831806d623e
sd x10, 16(x9)
li x10, 0x5060e3fc75f78b06
sd x10, 24(x9)
li x10, 0xa71c1ab5bb1c01b5
sd x10, 32(x9)
li x10, 0x2b6ee4779f4d7a51
sd x10, 40(x9)
li x10, 0xe75a667a3f6a8038
sd x10, 48(x9)
li x10, 0xa1699ba7d44a41b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
sltiu x18, x18, 1032
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
fence.i
addw x19, x13, x16
fsqrt.d f20, f14, rmm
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
