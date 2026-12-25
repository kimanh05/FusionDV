    .section .text
    .globl  _start

_start:
    la      t0, trap_handler
    csrw    mtvec, t0

    csrr    t0, mstatus
    li      t1, 0x00003000       # set FS field to Dirty (0b11) so FP regs usable
    or      t0, t0, t1
    csrw    mstatus, t0
    csrw    fcsr, x0             # clear floating-point status

    # Relax PMP: one NAPOT entry covers the full address space to allow S-mode fetch/load/store
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1f             # R|W|X | A=NAPOT
    csrw    pmpcfg0, t0

    j       user_code

user_code:
li x13, 0xe321b268992e58e0
li x14, 0xe71becf1653ca5cd
li x15, 0xa2b9fa8e1979d03a
li x16, 0x89a8cdd863926213
li x17, 0x8c202c7a94241355
li x18, 0x9ac01ef0bd55ed11
li x19, 0xa4f4bca7e8eaef27
li x20, 0x8d4db0929c3487fb
li x8, 0xd878c359aa03dad8
fmv.d.x f13, x8
li x8, 0xfb9aa2ee82712088
fmv.d.x f14, x8
li x8, 0x6eddb9a9d4c1fa2c
fmv.d.x f15, x8
li x8, 0x5a2c80843106985e
fmv.d.x f16, x8
li x8, 0x402e323d959e716a
fmv.d.x f17, x8
li x8, 0x33c25d46632de883
fmv.d.x f18, x8
li x8, 0xc8b4233f11bd420e
fmv.d.x f19, x8
li x8, 0x9dd3885357511ba5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x275d7231a15bad18
sd x10, 0(x9)
li x10, 0xc596f8cf354d3b77
sd x10, 8(x9)
li x10, 0xd9dedf6aaf306bf8
sd x10, 16(x9)
li x10, 0xc9caa1d582a5a88f
sd x10, 24(x9)
li x10, 0xbdc9bd63e2d81a4f
sd x10, 32(x9)
li x10, 0x4f50f1f94a9b18a0
sd x10, 40(x9)
li x10, 0xadbcf4c8b3a22fc
sd x10, 48(x9)
li x10, 0xe7bd9ce415219f0b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.lui x20, 0xfffeb
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
fsqrt.d f18, f17, rmm
csrrs x18, fflags, x0
fsub.s f20, f16, f18, dyn
csrrs x19, fflags, x0
fence.i
fence.i
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f20, f13, f18, rup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -8935261158183073128
csrrc x13, mscratch, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2092798291 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2995751039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1473817001 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x15, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x14
fcvt.d.l f20, x17, dyn
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
fence.i
fcvt.l.d x18, f14, dyn
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 3
c.andi x15, 15
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x18
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 2(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, rmm
csrrs x13, fflags, x0
mulw x13, x15, x14
or x19, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x15
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
fence.i
fmsub.d f16, f18, f17, f20, rup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x15
remu x15, x20, x19
li x11, 2415919044
c.sd x15, 8(x11)
fence.i
fround.s f20, f16, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919062
sh x17, 8(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.d f20, f14, rmm
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x14
fmsub.s f20, f14, f13, f17, rup
csrrs x14, fflags, x0
c.addi x17, 19
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f13, f14, f14, rdn
csrrs x19, fflags, x0
li x10, 2415919042
lw x13, 13(x10)
slliw x14, x20, 4
fence.i
c.subw x13, x15
fmv.d.x f14, x20
csrrs x14, fflags, x0
c.and x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, rdn
csrrs x14, fflags, x0
li x10, 2415919041
fld f19, 8(x10)
csrrs x13, fflags, x0
sltiu x19, x19, 1925
fli.d f16, 1.5
csrrs x14, fflags, x0
fsgnj.d f19, f19, f13
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f13, f15, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x18, x20, x13
c.ebreak
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x13, 15
mulh x14, x20, x17
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 4(x9)
fcvt.s.w f17, x20, dyn
csrrs x20, fflags, x0
sub x17, x18, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 34
fmadd.s f13, f14, f14, f13, rne
csrrs x16, fflags, x0
fround.s f15, f15, rtz
csrrs x16, fflags, x0
fclass.s x17, f14
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 11
fadd.s f20, f19, f17, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup

exit:
    li      t0, 1                # report success
    la      t1, tohost
    sd      t0, 0(t1)
1:
    j       1b


.align 2
switch_to_s_mode:
    # Set up the page table: identity-map the 1GB region containing 0x80000000
    la      t0, pgtbl
    li      t1, (0x80000 << 10) | 0xCF # PPN=0x80000, full permissions
    sd      t1, 16(t0)

    # Write satp to enable paging (Sv39)
    li      t2, 8
    slli    t2, t2, 60
    srli    t1, t0, 12
    or      t2, t2, t1
    csrw    satp, t2
    sfence.vma

    # Set MPP to S-mode (1) and prepare for mret
    li      t0, ~(3 << 11)
    csrr    t1, mstatus
    and     t1, t1, t0
    li      t2, (1 << 11)
    or      t1, t1, t2
    csrw    mstatus, t1

    csrw    mepc, ra
    mret

.align 2
exit_s_mode:
    ecall                        # Trigger Environment Call (Cause 9)
    ret                          # Handler will actually adjust mepc to skip this spot


    .align  2
trap_handler:
    csrr    t0, mepc             # faulting PC
    csrr    t1, mcause           # trap cause
    csrr    t4, mtval

    # Extract the exception code
    slli    t5, t1, 1
    srli    t1, t5, 1

    # --- Added: handle requests to return to M-mode ---
    li      t3, 9                # Ecall from S-mode
    bne     t1, t3, check_page_fault
    # If it is an ecall, set MPP so mret returns to M-mode
    li      t2, 3 << 11
    csrs    mstatus, t2          # Set MPP to 3 (Machine)
    li      t2, 4                # Skip the ecall instruction
    j       update_mepc

check_page_fault:
    # --- Added: detect page faults (13 or 15) ---
    li      t3, 13
    beq     t1, t3, handle_as_normal_fault
    li      t3, 15
    beq     t1, t3, handle_as_normal_fault
    
    # If it's neither a page fault nor an ecall, fall back to the original logic
    j       original_logic

handle_as_normal_fault:
    # Page faults still need instruction-length decoding and skipping; reuse the original logic
    j       original_logic

original_logic:
    # Original logic: decode instruction length
    li      t2, 2                
    li      t3, 2                
    beq     t1, t3, illegal_len
    li      t3, 1                
    beq     t1, t3, instr_fault_len
    li      t3, 12               
    beq     t1, t3, instr_fault_len

    lhu     t4, 0(t0)
    j       decode_length

other_len:
    lhu     t4, 0(t0)
    j       decode_length

illegal_len:
    beqz    t4, other_len
    j       decode_length
    
instr_fault_len:
    li      t2, 4
    j       update_mepc

decode_length:
    andi    t4, t4, 3
    li      t3, 3
    bne     t4, t3, compressed_len
    li      t2, 4
    j       update_mepc

compressed_len:
    li      t2, 2

update_mepc:
    add     t0, t0, t2
    csrw    mepc, t0
    csrw    mcause, x0
    csrw    mtval, x0
    mret

    .section .data
    .balign 4096
pgtbl:
    .zero 4096
    

    .section .tohost,"aw",@progbits
    .align  6
    .globl  tohost
    .globl  fromhost
tohost:
    .dword  0
fromhost:
    .dword  0