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
li x13, 0xad85a76e63d35680
li x14, 0x21b306809e7dd2fe
li x15, 0x6b6e323bb889451f
li x16, 0x97cf2067a89984e5
li x17, 0xa7e83e2242d7cbd7
li x18, 0x89a4c55b8d7f26e6
li x19, 0x357b26737a8cfb6a
li x20, 0x3c48e045cfe90b1f
li x8, 0xa73c83b7a539670b
fmv.d.x f13, x8
li x8, 0x87b7713a98747ce8
fmv.d.x f14, x8
li x8, 0x7d7b308cbb4cdbce
fmv.d.x f15, x8
li x8, 0xcaba90dd6b436602
fmv.d.x f16, x8
li x8, 0xe17887ae450a88ae
fmv.d.x f17, x8
li x8, 0x8681137bf0d23ff5
fmv.d.x f18, x8
li x8, 0x6c6400a7bd4a8e6e
fmv.d.x f19, x8
li x8, 0x6a08159e392b0c0b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x25a2e811330e765f
sd x10, 0(x9)
li x10, 0xd3e0e9f832129455
sd x10, 8(x9)
li x10, 0xb42e6e79b3f12e2b
sd x10, 16(x9)
li x10, 0xd9f83eef3397e362
sd x10, 24(x9)
li x10, 0xabc4c6044b173f14
sd x10, 32(x9)
li x10, 0x7748d82d7749961e
sd x10, 40(x9)
li x10, 0x3d81bdcad7ec6f17
sd x10, 48(x9)
li x10, 0x39d849d47051c13d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2415919065
lbu x20, 11(x8)
fence.i
fli.s f14, 0x1.0p-7
csrrs x15, fflags, x0
li x2, 2415919053
c.sdsp x13, 16(sp)
c.add x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f13, f18, f19
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x14
lui x14, 249856
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f13, f19, f15
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x17, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rtz
csrrs x17, fflags, x0
li x11, 2415919046
flw f14, 1(x11)
csrrs x18, fflags, x0
fcvt.d.l f14, x20, rdn
csrrs x16, fflags, x0
fence.i
c.addi16sp sp, 16
fleq.d x15, f19, f20
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f13, f20, f19, dyn
csrrs x17, fflags, x0
divw x15, x17, x14
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x13, fflags, x0
c.subw x13, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 30
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x14
csrrs x16, fflags, x0
fcvt.s.l f16, x15, rmm
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 8(x12)
csrrs x13, fflags, x0
fcvt.s.l f17, x13, dyn
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
fcvt.s.wu f13, x17, rtz
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x20, x13
fcvt.w.s x13, f19, rmm
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f19, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3672260276 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 47380021 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x15
sub x16, x15, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x17
c.addi16sp sp, 16
fcvt.s.w f20, x19, dyn
csrrs x19, fflags, x0
remw x13, x15, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x15
fence.i
fmin.d f19, f19, f14
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x16, dyn
csrrs x16, fflags, x0
c.andi x14, 10
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x20, -2010
mulw x20, x17, x17
li x8, 2415919037
lwu x17, 10(x8)
fround.d f15, f18, dyn
csrrs x15, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 2(x11)
li x8, 2415919063
c.lw x14, 0(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fcvt.w.d x18, f15, rne
csrrs x16, fflags, x0
addi x19, x17, 1193
mulhu x19, x15, x19
divu x20, x19, x15
fence.i
fence.i
fmaxm.s f20, f15, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1798639031822537404 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
and x17, x16, x14
li x18, 2306651164452113056
csrrc x13, mscratch, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x15
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x17
mulh x14, x13, x20
feq.s x14, f20, f20
csrrs x14, fflags, x0
fence.i
fence.i
fence.i
fltq.s x16, f16, f15
csrrs x15, fflags, x0
c.lui x15, 0xf
c.li x20, 8
fdiv.d f13, f14, f20, rne
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x19
fmaxm.s f14, f14, f15
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x17, f20, dyn
csrrs x17, fflags, x0
divw x17, x20, x15
fleq.d x13, f19, f18
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x16, x13
fcvt.w.s x19, f13, rne
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access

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