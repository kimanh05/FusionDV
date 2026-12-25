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
li x13, 0x7d7b97510bc4a682
li x14, 0xf4c499b8d2243fa4
li x15, 0x25cb2e13359d6de0
li x16, 0x168822d7a76fa7dd
li x17, 0x47a0113f090a123a
li x18, 0xa3f2b0df4ff1b47f
li x19, 0x92d0a03fcd2ae4b6
li x20, 0x1852578e0992ac06
li x8, 0x6316983aac14ccf8
fmv.d.x f13, x8
li x8, 0x52e0d0cc17119c40
fmv.d.x f14, x8
li x8, 0x2f73e7a534f35585
fmv.d.x f15, x8
li x8, 0x2c0f5ed05dd25715
fmv.d.x f16, x8
li x8, 0xcddd02eee785938d
fmv.d.x f17, x8
li x8, 0x8de8ff406bf19eb
fmv.d.x f18, x8
li x8, 0xdcf34ad97795e66d
fmv.d.x f19, x8
li x8, 0x323fdf4b6277aec
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5351fca39f230236
sd x10, 0(x9)
li x10, 0xe5bce463570f2ccd
sd x10, 8(x9)
li x10, 0xec66b3f3988bf1d3
sd x10, 16(x9)
li x10, 0x44b1732fdccbec14
sd x10, 24(x9)
li x10, 0x3fc13f8f3d603e3e
sd x10, 32(x9)
li x10, 0x413e4d95fc3d0a2f
sd x10, 40(x9)
li x10, 0x33928adaccbbf47b
sd x10, 48(x9)
li x10, 0x195a040065630949
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
fnmadd.s f15, f18, f20, f20, rne
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
c.mv x20, x15
fence.i
srlw x15, x14, x14
divuw x17, x19, x16
fence.i
fle.d x15, f20, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 7(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x19
fmaxm.d f17, f20, f17
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x18, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919052
fsd f20, 1(x9)
csrrs x16, fflags, x0
divuw x20, x20, x19
fsgnjx.s f17, f19, f20
csrrs x16, fflags, x0
fmsub.s f16, f16, f14, f18, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x19, x19, -44
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fmv.w.x f13, x19
csrrs x15, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 2(x11)
li x10, 2415919035
c.sd x14, 8(x10)
li x17, 16
csrrw x15, fflags, x17
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 8(x8)
csrrs x14, fflags, x0
fence.i
li x16, 19
csrrw x17, mcause, x16
froundnx.s f18, f15, dyn
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, 944
mulh x20, x17, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f17, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 7(x12)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 11(x9)
fsgnjx.d f14, f20, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x16, x16, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x14, f17
csrrs x19, fflags, x0
mulh x13, x14, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3873519821 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2633687154 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f17, f13, f14
csrrs x20, fflags, x0
fcvt.s.w f20, x19, dyn
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x18, x16
fmv.x.d x15, f16
csrrs x13, fflags, x0
fmul.d f14, f19, f19, dyn
csrrs x15, fflags, x0
lui x19, 729088
mulhu x15, x14, x16
fsgnjx.d f18, f18, f19
csrrs x14, fflags, x0
c.or x13, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x18, f17, f20
csrrs x18, fflags, x0
fleq.s x14, f18, f14
csrrs x13, fflags, x0
sll x20, x17, x14
froundnx.s f20, f13, rne
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x13, x16
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x16, x18
c.slli x16, 63
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.d f16, f15, f16
csrrs x15, fflags, x0
li x11, 2415919041
fld f14, 6(x11)
csrrs x13, fflags, x0
srli x18, x14, 22
li x2, 2415919044
c.lwsp x16, 12(sp)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, dyn
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x19, 348160
fcvt.wu.s x16, f14, rtz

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