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
li x13, 0x58ce1e698c2eab51
li x14, 0x3fc954f911340483
li x15, 0x911e8fae588fb7a7
li x16, 0xfc10acb92a5d8c5a
li x17, 0x2e0ad24be0ff8dbe
li x18, 0x6992e383242ecd8d
li x19, 0x9f6f6e716ccc24ec
li x20, 0x26fb852b181f8a45
li x8, 0xf227346475893780
fmv.d.x f13, x8
li x8, 0x33d052b93cdb5a55
fmv.d.x f14, x8
li x8, 0xb4790fb46adf979f
fmv.d.x f15, x8
li x8, 0xc89adf7196446a34
fmv.d.x f16, x8
li x8, 0xfdb0973f051a7110
fmv.d.x f17, x8
li x8, 0x9c73d716a7a9740b
fmv.d.x f18, x8
li x8, 0xcacd681bf6467e52
fmv.d.x f19, x8
li x8, 0xefbdb768f098bf2b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbb3df9430720bc9f
sd x10, 0(x9)
li x10, 0x21764796ce1d95a3
sd x10, 8(x9)
li x10, 0xe2f4cc13b535472
sd x10, 16(x9)
li x10, 0xc9af9f37d17457f8
sd x10, 24(x9)
li x10, 0xbb04be5cf85f52a
sd x10, 32(x9)
li x10, 0x89b62ae292167347
sd x10, 40(x9)
li x10, 0x55812ec6843da1c5
sd x10, 48(x9)
li x10, 0x4fa6150050933b41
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
c.nop
fcvt.l.s x16, f16, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
or x16, x16, x15
fsub.s f18, f19, f19, rtz
csrrs x15, fflags, x0
fcvt.lu.d x15, f19, rmm
csrrs x14, fflags, x0
mulhu x14, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4903061810840217010 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -8565448211377131087 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f17, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x14, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x15, x14
fmv.x.d x19, f15
csrrs x18, fflags, x0
li x2, 2415919067
c.lwsp x17, 4(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x20, x16, 1777
rem x18, x13, x14
li x13, -2791804254867383929
csrrc x18, mscratch, x13
fmv.x.w x14, f16
csrrs x18, fflags, x0
fmaxm.s f13, f20, f18
csrrs x20, fflags, x0
mulh x13, x17, x17
fleq.d x16, f16, f18
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sub x13, x18, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fcvt.s.wu f16, x15, rdn
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x10)
fltq.s x14, f18, f17
csrrs x19, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x13, fflags, x0
fence.i
fence.i
fsgnjn.d f20, f18, f19
csrrs x20, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x20, x14
fadd.d f13, f14, f18, dyn
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x16, 14
fmv.x.d x15, f20
csrrs x13, fflags, x0
mulhsu x19, x14, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x14
fcvt.w.d x16, f13, rne
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 10
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x14
c.addw x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fli.d f15, 2.5
csrrs x14, fflags, x0
fdiv.d f15, f15, f14, rdn
csrrs x13, fflags, x0
c.srli x13, 44
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rup
csrrs x18, fflags, x0
fli.s f19, 0x1.0p-7
csrrs x18, fflags, x0
li x10, 2415919039
lbu x16, 7(x10)
fence.i
fadd.d f16, f14, f15, rne
csrrs x16, fflags, x0
fmin.s f14, f14, f13
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x14
fdiv.d f20, f14, f13, dyn
csrrs x15, fflags, x0
fnmadd.s f16, f14, f14, f13, rdn
csrrs x18, fflags, x0
fcvt.d.wu f18, x18
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x16, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x14, -1475
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x18, x17, x16
csrrci x19, dpc, 30
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rne
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
c.mv x15, x20
fcvt.lu.d x14, f14, dyn
csrrs x17, fflags, x0
fadd.s f14, f17, f17, rne
csrrs x17, fflags, x0
c.srai x15, 46
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
srlw x13, x18, x17
fmaxm.s f13, f13, f14
csrrs x18, fflags, x0
sub x18, x17, x13
c.sub x14, x14
li x2, 2415919035
c.sdsp x13, 16(sp)
fence.i
fence.i
c.addi16sp sp, 16
fcvt.lu.s x14, f17, dyn
csrrs x17, fflags, x0
fsgnjx.s f17, f15, f20
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x19
fence.i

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