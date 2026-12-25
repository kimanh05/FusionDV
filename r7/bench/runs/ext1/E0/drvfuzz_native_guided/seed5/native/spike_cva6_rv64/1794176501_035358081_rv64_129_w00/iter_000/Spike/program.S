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
li x13, 0xe7376ab797123406
li x14, 0xa55f4180e0b36987
li x15, 0xf0ad9058b3732bc6
li x16, 0x3807c4ff39f2741b
li x17, 0x73802378d3ec8b80
li x18, 0xdc15bed658bc0681
li x19, 0x90705ece3841a539
li x20, 0x53397adc5ab05143
li x8, 0x34f65a917c48c8a9
fmv.d.x f13, x8
li x8, 0xcd90f6cc40eda3e0
fmv.d.x f14, x8
li x8, 0x4e505ff24059257a
fmv.d.x f15, x8
li x8, 0xaaa05eaded0c25d4
fmv.d.x f16, x8
li x8, 0x59ef844e737b4358
fmv.d.x f17, x8
li x8, 0x642f5eb79e9b9676
fmv.d.x f18, x8
li x8, 0x17a5643324804aff
fmv.d.x f19, x8
li x8, 0x81e834e7978a470d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2fae197736dff3ff
sd x10, 0(x9)
li x10, 0x8f9ded4debdeeec2
sd x10, 8(x9)
li x10, 0x8256e067a7863777
sd x10, 16(x9)
li x10, 0x6587ccbe1e7b126
sd x10, 24(x9)
li x10, 0x8c1f712aa8c57040
sd x10, 32(x9)
li x10, 0xfb092c09fe63974a
sd x10, 40(x9)
li x10, 0xdc1ba458ff9af6a
sd x10, 48(x9)
li x10, 0xe66fb3f8c3d47488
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
li x10, 2415919061
c.ld x14, 16(x10)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 7(x9)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
c.nop
c.ebreak
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 24
fnmsub.s f20, f15, f16, f13, rtz
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x14
ori x20, x18, -1150
divu x16, x15, x18
fcvt.d.l f18, x14, dyn
csrrs x15, fflags, x0
c.lui x19, 0x15
fsub.d f15, f16, f14, dyn
csrrs x19, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 14(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x19, x15, x17
li x12, 2415919040
lbu x15, 1(x12)
fcvt.l.d x15, f15, rne
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, 18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x20
fence.i
flt.s x18, f15, f15
csrrs x14, fflags, x0
srai x19, x18, 15
li x2, 2415919034
c.swsp x18, 16(sp)
fmul.d f18, f15, f16, dyn
csrrs x15, fflags, x0
mulh x17, x20, x17
mul x14, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, -1763
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x14, 28
c.subw x15, x15
fence.i
c.addi x13, -32
fli.s f13, 0.25
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x13, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x13, fflags, x0
fminm.d f16, f20, f19
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
fence.i
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, dyn
csrrs x17, fflags, x0
subw x13, x17, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x13, 29
fcvt.s.d f16, f14, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f14, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 12(x8)
fmv.x.w x13, f20
csrrs x14, fflags, x0
sllw x17, x18, x15
li x2, 2415919056
c.sdsp x14, 8(sp)
sltu x16, x15, x18
fnmadd.d f13, f14, f19, f19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.s x14, f14, f17
csrrs x14, fflags, x0
fmaxm.s f18, f14, f18
csrrs x20, fflags, x0
fence.i
fnmsub.s f19, f18, f19, f14, dyn
csrrs x13, fflags, x0
fence.i
flt.s x14, f18, f15
csrrs x19, fflags, x0
c.srli x14, 30
divu x20, x14, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x14, x17
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 3(x9)
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
mulhsu x15, x15, x15
fround.d f17, f19, rtz
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f18, x18, rup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x15
fcvtmod.w.d x14, f16, rtz
csrrs x20, fflags, x0
fence.i
fltq.d x17, f16, f16
csrrs x15, fflags, x0
fleq.d x19, f20, f20
csrrs x15, fflags, x0
slliw x18, x16, 15
andi x18, x18, -696
c.slli x17, 22
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f14, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.w x14, f13
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3985183299 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1736115582 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1124837972
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x14, dcsr, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand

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