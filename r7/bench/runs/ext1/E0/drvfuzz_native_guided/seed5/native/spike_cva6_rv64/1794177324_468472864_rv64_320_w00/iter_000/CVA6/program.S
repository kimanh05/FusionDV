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
li x13, 0xc1d51aa0c1481fbe
li x14, 0x5d0fe401215eac96
li x15, 0x90fc5ac5d43edb76
li x16, 0x3611d143c93debe2
li x17, 0xa4006559ad917db8
li x18, 0xbd9f3f9f7b43fce8
li x19, 0x38af74535906e09
li x20, 0x1fee49129fa6e401
li x8, 0xc9a7a69ef67acbc9
fmv.d.x f13, x8
li x8, 0x764da2d10033e5c9
fmv.d.x f14, x8
li x8, 0xe20889f93d0cd4bb
fmv.d.x f15, x8
li x8, 0x2b87d70eadeab987
fmv.d.x f16, x8
li x8, 0x5960cad18c2a2f3c
fmv.d.x f17, x8
li x8, 0x1bda542c2b58e45a
fmv.d.x f18, x8
li x8, 0xc69e8f8c23a23ae4
fmv.d.x f19, x8
li x8, 0x8f3aee9b4bdec3fe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf1ebd18dbd41ff71
sd x10, 0(x9)
li x10, 0x21943ca19d1179e6
sd x10, 8(x9)
li x10, 0x9f0521832d6ca69e
sd x10, 16(x9)
li x10, 0x115a32f0df19c976
sd x10, 24(x9)
li x10, 0xc08474d08a3156d6
sd x10, 32(x9)
li x10, 0xfe9b8176442c564a
sd x10, 40(x9)
li x10, 0x98132f6bbd1ff1cf
sd x10, 48(x9)
li x10, 0xc279524c9f52fb0c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
csrrci x20, dpc, 25
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x20, fflags, x0
fcvt.wu.s x20, f16, dyn
csrrs x13, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x10)
fence.i
fnmadd.s f19, f16, f16, f18, rne
csrrs x17, fflags, x0
c.and x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2719910847 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1731306392 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 15(x11)
li x11, 2415919050
fsd f17, 0(x11)
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, dyn
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 54
li x9, 2415919034
ld x19, 4(x9)
c.lui x19, 0x11
sra x14, x19, x16
fltq.s x14, f20, f17
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3959894225 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1310094320 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x19, x17, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x13, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.w f13, x14
csrrs x16, fflags, x0
fcvt.d.l f15, x18, rup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f14, x13
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x17, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x19
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 15(x9)
fle.d x14, f15, f20
csrrs x19, fflags, x0
li x2, 2415919070
c.ldsp x19, 0(sp)
slt x15, x17, x16
fround.s f15, f15, rtz
csrrs x18, fflags, x0
fence.i
feq.d x16, f17, f18
csrrs x14, fflags, x0
fence.i
li x9, 2415919063
sh x19, 5(x9)
c.addi x19, -32
csrrsi x18, dpc, 26
c.addi x13, 17
fsqrt.s f17, f17, dyn
csrrs x14, fflags, x0
xor x18, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x17, x19
fnmadd.s f16, f14, f13, f15, dyn
csrrs x15, fflags, x0
froundnx.s f19, f20, dyn
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fleq.d x20, f19, f15
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x18, x13
c.or x14, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
fence.i
fcvt.d.lu f16, x18, dyn
csrrs x19, fflags, x0
li x12, 2415919066
c.lw x13, 16(x12)
fmsub.d f13, f16, f19, f13, dyn
csrrs x16, fflags, x0
fence.i
div x17, x16, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x9, 2415919034
lw x17, 1(x9)
fsub.d f16, f17, f17, rup
csrrs x19, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919040
sh x18, 0(x11)
fence.i
fmaxm.s f20, f13, f13
csrrs x16, fflags, x0
c.li x20, -6
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919035
lbu x14, 1(x12)
fltq.d x19, f14, f13
csrrs x15, fflags, x0
c.mv x14, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, dyn
csrrs x20, fflags, x0
remu x17, x20, x16
fcvt.d.wu f18, x20
csrrs x16, fflags, x0
remuw x15, x16, x15
fround.d f16, f20, rmm
csrrs x17, fflags, x0
fence.i
fcvt.l.s x19, f15, rdn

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
