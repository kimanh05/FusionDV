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
li x13, 0xecb243fab672be7e
li x14, 0x6d701fd7ba66fa54
li x15, 0xd8c66bb7b6313668
li x16, 0x2accaec16553fc68
li x17, 0x4931b5c57c163121
li x18, 0x858469900b5a588e
li x19, 0xe2fde1a3693cd7d8
li x20, 0xcfcb2031879d20b8
li x8, 0x42f11f4dc6c555fa
fmv.d.x f13, x8
li x8, 0x689d3e73290d0ed9
fmv.d.x f14, x8
li x8, 0xf1a2a6cca5fe01e8
fmv.d.x f15, x8
li x8, 0xe0d91c0ba86e4793
fmv.d.x f16, x8
li x8, 0xca6064563f9035b2
fmv.d.x f17, x8
li x8, 0x92d5257e570e6fc9
fmv.d.x f18, x8
li x8, 0xe417a56446d170bc
fmv.d.x f19, x8
li x8, 0xe92fc5d2ccc9a49d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x97a95f72fa032662
sd x10, 0(x9)
li x10, 0xfced9c41a430b236
sd x10, 8(x9)
li x10, 0xd4a794404afd6663
sd x10, 16(x9)
li x10, 0x5e911d6269dd247f
sd x10, 24(x9)
li x10, 0xf19eb4359da8ccfc
sd x10, 32(x9)
li x10, 0xd36d4519b2742118
sd x10, 40(x9)
li x10, 0x4011d44d6ce26f45
sd x10, 48(x9)
li x10, 0x968298a59eb37c39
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
fcvt.d.l f20, x20, dyn
csrrs x19, fflags, x0
fli.d f13, 4.0
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8728592516305371033 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x14, -24
fli.s f20, 2.0
csrrs x19, fflags, x0
fle.s x16, f14, f16
csrrs x16, fflags, x0
fmsub.d f14, f14, f17, f15, dyn
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x9, 2415919042
flw f15, 10(x9)
csrrs x14, fflags, x0
fnmsub.d f18, f14, f14, f19, rup
csrrs x16, fflags, x0
c.srai x14, 31
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x20
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x20, f20, f14
csrrs x15, fflags, x0
li x8, 2415919045
fld f14, 8(x8)
csrrs x19, fflags, x0
fmin.s f13, f18, f18
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x20, x19, -1245
fleq.s x17, f17, f20
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x19
slliw x20, x15, 31
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x9)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x14, x17, x17
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 10(x8)
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4212261579 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2634445690 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x20, x14, x13
fdiv.d f16, f16, f20, rne
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8216557582473006214 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 7440628506348072050 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -7144259594146690900
csrrs x17, dpc, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, dyn
csrrs x13, fflags, x0
fence.i
sll x18, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 3(x12)
divuw x18, x15, x17
fnmadd.d f19, f16, f16, f14, rup
csrrs x18, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 11(x8)
fcvt.s.l f14, x19, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x17, f20, f16
csrrs x16, fflags, x0
csrrci x18, frm, 25
li x19, 1668689101076752453
csrrc x15, instret, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x18, x13, x20
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 2(x10)
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
li x17, 0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x15, frm, x17
fence.i
fminm.d f13, f14, f17
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f18, f16, f16, f17, dyn
csrrs x15, fflags, x0
srl x17, x16, x16
sub x15, x16, x13
div x16, x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x15
divuw x16, x18, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 24
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 16
fli.s f14, min
csrrs x15, fflags, x0
c.slli x17, 40
c.xor x14, x15
fnmadd.s f17, f17, f16, f16, rup
csrrs x18, fflags, x0
c.li x14, 26
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fleq.s x19, f18, f13
csrrs x14, fflags, x0
fence.i
div x19, x17, x15
fminm.s f15, f15, f17
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x13, x19, 27
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x20, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x16
fmv.d.x f17, x16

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