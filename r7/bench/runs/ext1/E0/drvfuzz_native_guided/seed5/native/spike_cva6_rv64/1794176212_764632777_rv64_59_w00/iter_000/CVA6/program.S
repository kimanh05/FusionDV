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
li x13, 0x8d80c6b7c51b0c05
li x14, 0xf3e48793bf1ade6f
li x15, 0xd2f53c7f0a0c8f93
li x16, 0x1682c5282d165eba
li x17, 0x1b1f5a7101134ffa
li x18, 0xc92acebe2eb7b1d7
li x19, 0xe824a92f9f6647d5
li x20, 0xb8d446ceab46d5f8
li x8, 0x3ae7caf50c9b0c7a
fmv.d.x f13, x8
li x8, 0x44d2201ce51d7b94
fmv.d.x f14, x8
li x8, 0x930f96e42f9884a2
fmv.d.x f15, x8
li x8, 0x1c6668df11f78038
fmv.d.x f16, x8
li x8, 0xbf424ac75def49c3
fmv.d.x f17, x8
li x8, 0xfe772362e2ec012b
fmv.d.x f18, x8
li x8, 0x4c6ee1b481eddcc5
fmv.d.x f19, x8
li x8, 0x3fdb1b5117e79766
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2366ee6a81070272
sd x10, 0(x9)
li x10, 0x34b97b155fda1263
sd x10, 8(x9)
li x10, 0x1b87fad12fa5f857
sd x10, 16(x9)
li x10, 0x577618aa56a2c7ea
sd x10, 24(x9)
li x10, 0x1738b7dfd838a710
sd x10, 32(x9)
li x10, 0x24f5479e372ec2a1
sd x10, 40(x9)
li x10, 0x4979783d65cee878
sd x10, 48(x9)
li x10, 0x4860d24665e75673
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
fence.i
froundnx.s f17, f15, rup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, 17
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
fsgnjn.s f13, f14, f14
csrrs x14, fflags, x0
fltq.d x19, f13, f14
csrrs x17, fflags, x0
c.slli x15, 52
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x19
divw x19, x18, x17
c.slli x15, 1
li x15, -8647124300880213833
csrrc x19, cycle, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 4
fcvt.d.s f15, f17
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x17
fltq.d x16, f20, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919048
lh x20, 9(x10)
fcvt.s.lu f18, x15, dyn
csrrs x15, fflags, x0
fcvt.s.d f16, f20, rne
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f17, f17, rdn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919050
c.swsp x17, 16(sp)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
c.addiw x20, 31
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 39
slliw x16, x19, 19
fence.i
csrrwi x20, mcause, 0
fmin.s f15, f13, f13
csrrs x17, fflags, x0
fcvt.s.l f18, x17, dyn
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x19
c.addi x15, 26
rem x20, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f13, f16, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.d f15, f13, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrwi x17, mcause, 29
fdiv.d f13, f15, f18, rmm
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x14, fflags, x0
fence.i
li x2, 2415919058
c.ldsp x18, 16(sp)
srliw x14, x18, 13
flt.s x16, f13, f17
csrrs x20, fflags, x0
li x12, 2415919053
sb x16, 5(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f15, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x14, x18
mulh x14, x17, x13
c.nop
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x20, x20, x19
fence.i
srlw x20, x14, x16
fsgnjx.s f20, f16, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f16, f16, rdn
csrrs x13, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x16, 1225
or x20, x18, x18
fence.i
c.subw x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x20
rem x18, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f15, f18, f19, f19, dyn
csrrs x17, fflags, x0
fcvt.s.d f13, f13, rdn
csrrs x19, fflags, x0
fmv.w.x f19, x17
csrrs x13, fflags, x0
fence.i
divu x16, x20, x20
mul x15, x19, x20
c.mv x18, x14
c.sub x14, x14
addi x13, x17, -1380
flt.s x13, f13, f17
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x18, 42
fsgnj.s f15, f13, f20
csrrs x16, fflags, x0
addi x18, x19, -634
fmsub.d f18, f20, f19, f20, rdn
csrrs x14, fflags, x0
flt.d x13, f16, f16
csrrs x16, fflags, x0
divw x18, x14, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x16, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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
