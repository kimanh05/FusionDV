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
li x13, 0x21c0ceab6882ff38
li x14, 0x4f4e043a8331d930
li x15, 0x17991ccad8b7c207
li x16, 0x4ee2dda46fb430fb
li x17, 0x6458d93cc16c2692
li x18, 0xd0b5f60913b3b051
li x19, 0xed26dd88ce460040
li x20, 0x5a0f7981f315c787
li x8, 0xcb65676c9b4762b1
fmv.d.x f13, x8
li x8, 0x3f061a5fb44e0a62
fmv.d.x f14, x8
li x8, 0x59ab0902b32252e4
fmv.d.x f15, x8
li x8, 0x44e1a59a3261040c
fmv.d.x f16, x8
li x8, 0xaded85440a40d999
fmv.d.x f17, x8
li x8, 0xf9b8e19ff074f031
fmv.d.x f18, x8
li x8, 0xa7952f35c790617
fmv.d.x f19, x8
li x8, 0xd73b9d961dbc8803
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x98b84836477923e1
sd x10, 0(x9)
li x10, 0xf55bd31008232957
sd x10, 8(x9)
li x10, 0x9c3e32f5864baa8b
sd x10, 16(x9)
li x10, 0xd8f721e8e59c8068
sd x10, 24(x9)
li x10, 0x78fbcdea721c4626
sd x10, 32(x9)
li x10, 0xc9048f2f486ccbf5
sd x10, 40(x9)
li x10, 0xcb2a98010e942d7d
sd x10, 48(x9)
li x10, 0x86a25b96824d904c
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
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x16
sraw x13, x19, x19
fence.i
remu x13, x14, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x19, x13
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
c.lui x17, 0xffff8
fsgnjx.s f14, f17, f13
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fcvt.lu.s x18, f19, rdn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2415919063
flw f14, 10(x8)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x20, 27
remuw x15, x15, x19
remuw x13, x19, x18
fence.i
fsgnjx.s f15, f15, f14
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x20, x15
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 15(x12)
fnmadd.d f14, f16, f19, f14, rmm
csrrs x14, fflags, x0
li x12, 2415919052
sh x18, 0(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x18
fcvtmod.w.d x14, f15, rtz
csrrs x15, fflags, x0
fmsub.d f18, f20, f15, f15, dyn
csrrs x20, fflags, x0
li x2, 2415919036
c.sdsp x20, 0(sp)
fsub.s f13, f17, f18, rtz
csrrs x15, fflags, x0
li x12, 2415919069
lh x18, 1(x12)
fmax.s f20, f16, f13
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x13
fsgnjx.s f13, f20, f14
csrrs x16, fflags, x0
fle.d x19, f17, f15
csrrs x13, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 10(x12)
fence.i
fmadd.s f14, f19, f13, f19, rup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 14
fcvt.s.l f20, x18, rdn
csrrs x18, fflags, x0
fmv.d.x f15, x13
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x14
divw x13, x17, x15
fsub.s f13, f14, f20, dyn
csrrs x14, fflags, x0
sllw x14, x19, x20
c.addw x14, x14
li x19, 8540700224330020169
csrrw x14, dscratch1, x19
andi x19, x18, 368
fence.i
fmaxm.s f18, f14, f19
csrrs x18, fflags, x0
li x12, 2415919059
sd x19, 14(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 27
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.w f15, x13
csrrs x13, fflags, x0
fmaxm.d f19, f16, f17
csrrs x14, fflags, x0
c.add x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x15, x19
fdiv.d f19, f14, f15, rmm
csrrs x15, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x18, f17, f13
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 2(x11)
csrrs x13, fflags, x0
fleq.s x13, f19, f16
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 10(x12)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.l f19, x17, rup
csrrs x14, fflags, x0
c.srai x13, 16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x20, x14
li x20, -9223372036854775796
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x20
csrrci x15, fflags, 19
fence.tso
c.nop
xor x18, x14, x16
divu x19, x19, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x15, x18
fround.s f16, f19, dyn
csrrs x16, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 2(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0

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