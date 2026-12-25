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
li x13, 0xa10e0aa0dc028afa
li x14, 0x47e7cc92feb2cf01
li x15, 0x5a4cb8acf5f83d9a
li x16, 0x9a70a635a7e6ab7b
li x17, 0x6913a34093c60a58
li x18, 0x7ec134d8635fb25e
li x19, 0x66dd0cd004cd5a13
li x20, 0x6ea4938016631631
li x8, 0x2d38f3504a13e481
fmv.d.x f13, x8
li x8, 0xa4cd0d1bbd554ef8
fmv.d.x f14, x8
li x8, 0xd60cf7f53f731634
fmv.d.x f15, x8
li x8, 0x43069aca558fff3d
fmv.d.x f16, x8
li x8, 0x7b50fd78cc06d723
fmv.d.x f17, x8
li x8, 0x8ec299cf5d7c5ad4
fmv.d.x f18, x8
li x8, 0x4bd70496c5e802db
fmv.d.x f19, x8
li x8, 0x3b450bfca6232e8d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2616e4d2ff4341b6
sd x10, 0(x9)
li x10, 0x9485ddd9cf215220
sd x10, 8(x9)
li x10, 0x3299c0d1cc0d1269
sd x10, 16(x9)
li x10, 0xcde824396c465537
sd x10, 24(x9)
li x10, 0x7b407699ebb8c307
sd x10, 32(x9)
li x10, 0x8a7a90b6e8ea28d0
sd x10, 40(x9)
li x10, 0x5af24efce71841f4
sd x10, 48(x9)
li x10, 0x7574716ce5b42b00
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
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divuw x18, x19, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x15, x20, x16
fcvt.s.w f15, x18, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919053
fld f18, 13(x9)
csrrs x17, fflags, x0
fence.i
fmadd.s f17, f16, f13, f16, rdn
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x14
fence.i
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x19
c.or x15, x15
slt x19, x18, x15
srliw x15, x15, 14
fcvt.s.l f15, x16, rne
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, rne
csrrs x14, fflags, x0
li x8, 2415919051
lbu x20, 7(x8)
fmsub.s f19, f13, f13, f16, dyn
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x20, -1030
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fcvt.s.wu f18, x19, rup
csrrs x19, fflags, x0
fmul.s f18, f19, f15, dyn
csrrs x19, fflags, x0
fence.i
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x19, -9223372036854775806
csrrc x16, mcause, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x20, 2
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, frm, x20
li x8, 2415919047
lhu x18, 12(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 799097482 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2107136212 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.wu f18, x15
csrrs x20, fflags, x0
fmadd.d f13, f19, f15, f19, dyn
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x13, x16, x18
flt.d x13, f15, f13
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rtz
csrrs x15, fflags, x0
c.addw x13, x13
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 12(x10)
csrrs x13, fflags, x0
csrrsi x14, dscratch0, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, -4
remw x15, x19, x13
fle.s x15, f13, f16
csrrs x18, fflags, x0
fminm.s f20, f20, f19
csrrs x19, fflags, x0
subw x16, x18, x18
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x14, 1352
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sll x14, x16, x17
li x11, 2415919062
fsw f19, 11(x11)
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x15, fflags, x0
slli x14, x17, 56
fence.i
csrrsi x16, dpc, 16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x17
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x15
c.add x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x19, x14, x18
lui x15, 311296
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.d x14, f17, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 730003555 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3983663572 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x20, f20, f13
csrrs x17, fflags, x0
c.andi x14, -10
fle.s x19, f20, f17
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x18
sll x16, x18, x18
mulhu x15, x18, x19
sltu x17, x18, x20
fnmsub.d f17, f18, f17, f16, dyn
csrrs x15, fflags, x0
fminm.s f13, f14, f15
csrrs x14, fflags, x0
mulhsu x17, x17, x13
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x17, x19
li x2, 2415919054
c.swsp x19, 16(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x15
c.lui x18, 0xfffe7
and x20, x19, x17
fence.i
c.addi16sp sp, 16
c.mv x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x19, x17, x18
fnmadd.d f17, f14, f15, f15, dyn
csrrs x14, fflags, x0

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