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
li x13, 0x61f9bfee92d4039c
li x14, 0x612c4b61d45dc902
li x15, 0xda2db0157a0e27aa
li x16, 0x9a6909701a36f267
li x17, 0xfc6c910715430b59
li x18, 0x8cad43bbd5aaec60
li x19, 0x65fe08ddf68b6e41
li x20, 0x9259b5ffec2e54e3
li x8, 0xc44f5fcd49d9f941
fmv.d.x f13, x8
li x8, 0x12e6f4cc41f6d3d1
fmv.d.x f14, x8
li x8, 0xfd56278dcb655741
fmv.d.x f15, x8
li x8, 0x7642b41774f4209a
fmv.d.x f16, x8
li x8, 0x50cd7c977238ae56
fmv.d.x f17, x8
li x8, 0x6e6bdaaada17d86c
fmv.d.x f18, x8
li x8, 0x74947e8fc93d0ba2
fmv.d.x f19, x8
li x8, 0x19a1bb767ade0c80
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x47b02839d5f4729b
sd x10, 0(x9)
li x10, 0xb6deff2cf47e3dec
sd x10, 8(x9)
li x10, 0x87cc4fc229861871
sd x10, 16(x9)
li x10, 0xbb32d84dc969f5b4
sd x10, 24(x9)
li x10, 0x3186a4a95eca8778
sd x10, 32(x9)
li x10, 0xacf8bc9d610272af
sd x10, 40(x9)
li x10, 0x45f07a8befdf504d
sd x10, 48(x9)
li x10, 0x9ccfff0c26c6f16
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmax.d f17, f15, f18
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 4
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, frm, x19
c.ebreak
fence or, ior
fence.i
remuw x13, x16, x19
fle.d x20, f20, f20
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x11, 2415919056
fsw f15, 3(x11)
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x17
fminm.d f20, f18, f18
csrrs x13, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 5(x8)
fsub.s f18, f14, f16, dyn
csrrs x14, fflags, x0
fltq.s x15, f14, f18
csrrs x20, fflags, x0
c.ebreak
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x14, x19, -513
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
div x18, x19, x17
c.nop
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
csrrsi x19, cycle, 17
fence.i
c.andi x14, 2
fmv.w.x f16, x16
csrrs x13, fflags, x0
divuw x13, x17, x19
c.and x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4206213764 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1516712561 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x20, f15, f13
csrrs x20, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x15, -1822
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x12)
div x19, x20, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
slt x20, x15, x14
fltq.d x17, f19, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x18
c.ebreak
divuw x13, x19, x20
fcvt.wu.s x16, f18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f13, f19, f19, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fence.i
lui x13, 970752
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f17, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 74944412 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 859370211 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x16, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 6(x11)
fmadd.d f13, f19, f14, f13, rmm
csrrs x13, fflags, x0
fcvtmod.w.d x18, f14, rtz
csrrs x15, fflags, x0
fli.d f13, min
csrrs x15, fflags, x0
c.addi16sp sp, 16
fmv.x.w x20, f18
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x18, x17, 1789
csrrsi x13, dcsr, 13
fnmadd.d f15, f16, f17, f17, dyn
csrrs x13, fflags, x0
xor x20, x15, x16
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x14
and x19, x14, x20
fence.i
fcvt.s.d f16, f15, rne
csrrs x17, fflags, x0
c.slli x20, 62
fclass.d x17, f20
csrrs x20, fflags, x0
c.mv x19, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x14
fleq.d x18, f16, f19
csrrs x16, fflags, x0
c.slli x19, 18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x13, instret, 6
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x15, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6768974657763959962
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrw x20, instret, x13
sub x13, x18, x20
sltiu x15, x18, -1071
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x16, frm, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.d x16, f14, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.and x13, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rmm
csrrs x19, fflags, x0
fmv.x.w x15, f17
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
