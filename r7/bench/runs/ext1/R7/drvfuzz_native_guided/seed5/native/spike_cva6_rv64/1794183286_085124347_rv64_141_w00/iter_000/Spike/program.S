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
li x13, 0x2e826735cae4589
li x14, 0x412a2c2757607d32
li x15, 0x1d5289c8a2edfe95
li x16, 0x838de3673f0bdb97
li x17, 0x8097fe4949a05bbc
li x18, 0x14e61caf55ca68b
li x19, 0x1154c4eb6f20be54
li x20, 0xd89637e7365d6c5
li x8, 0x3b5e084052dea891
fmv.d.x f13, x8
li x8, 0x1b50111e5e7a2e0f
fmv.d.x f14, x8
li x8, 0x2df73b63664cea6
fmv.d.x f15, x8
li x8, 0x31e117e85894d5ab
fmv.d.x f16, x8
li x8, 0xbca4e05e0c8b7c25
fmv.d.x f17, x8
li x8, 0x851f3e11ff1a660
fmv.d.x f18, x8
li x8, 0x8ad6a8208842d5db
fmv.d.x f19, x8
li x8, 0x6f9fd688b7e13060
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa66adc15901a983f
sd x10, 0(x9)
li x10, 0x8d2a6aa287c7efd1
sd x10, 8(x9)
li x10, 0x57f52c93ec5a2031
sd x10, 16(x9)
li x10, 0x7576ebaa909eb829
sd x10, 24(x9)
li x10, 0xa88ff2bd9633a0c
sd x10, 32(x9)
li x10, 0x28b467cc352b6d06
sd x10, 40(x9)
li x10, 0x831ff94fc28d0bca
sd x10, 48(x9)
li x10, 0x4847b88d0ff34d54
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
c.add x15, x19
divu x15, x19, x17
fminm.s f19, f18, f15
csrrs x16, fflags, x0
rem x18, x14, x14
csrrci x13, dscratch0, 21
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x17, x17, x18
srlw x16, x16, x19
slliw x19, x17, 9
fence io, i
fround.d f13, f13, rmm
csrrs x13, fflags, x0
csrrci x18, dpc, 15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x19, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
mulhsu x15, x20, x16
c.li x17, -31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x13, f20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f13, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fence.i
fcvt.l.s x18, f17, rup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f14, f18, f17, dyn
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 26
sllw x15, x14, x18
fsub.d f15, f20, f19, rmm
csrrs x15, fflags, x0
mulh x17, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.lu f19, x15, dyn
csrrs x14, fflags, x0
c.addi x13, 1
remu x15, x15, x14
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 13(x10)
fminm.d f16, f14, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919064
c.sdsp x14, 16(sp)
c.ebreak
remuw x15, x16, x19
fnmsub.d f13, f17, f19, f15, dyn
csrrs x13, fflags, x0
fsgnjx.d f19, f14, f14
csrrs x16, fflags, x0
add x15, x19, x17
fle.s x16, f16, f15
csrrs x14, fflags, x0
and x18, x18, x16
fence.i
fmul.s f18, f14, f19, rdn
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x18
remu x15, x19, x13
fcvt.d.l f18, x13, rne
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f20, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.mv x15, x19
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x18, fflags, x0
fence.i
fence ow, iow
li x15, 3164464868549460095
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch0, x15
fmsub.s f20, f16, f16, f13, rmm
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x17
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.s x14, f15, f16
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x16, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 5
c.srli x15, 9
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f20, f17, f19, f15, rne
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
rem x18, x17, x16
fence.i
li x10, 2415919035
lh x16, 14(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, dyn
csrrs x15, fflags, x0
fmul.s f13, f18, f19, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f19, f19, f17, rdn
csrrs x16, fflags, x0
fence.i
and x16, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.andi x14, 21
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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