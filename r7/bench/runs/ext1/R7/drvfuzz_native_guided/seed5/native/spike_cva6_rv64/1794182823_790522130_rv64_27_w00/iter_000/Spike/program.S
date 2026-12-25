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
li x13, 0x720f51999c36fe3c
li x14, 0xad771b70dda58c64
li x15, 0xb9bb9c00947c109
li x16, 0xa41713eed0416f7b
li x17, 0xa2e6422182a1de7d
li x18, 0x99da7df852d4ca50
li x19, 0x5b895153d4dd22a6
li x20, 0x7b58b1871d3c9f49
li x8, 0x18e9b7da6de6319f
fmv.d.x f13, x8
li x8, 0xccdd1ac9fb9d2ca4
fmv.d.x f14, x8
li x8, 0xe08ee64c346170f9
fmv.d.x f15, x8
li x8, 0xc6b58d918d3613a5
fmv.d.x f16, x8
li x8, 0xd4c73a8111a463
fmv.d.x f17, x8
li x8, 0x3434b55612b4f797
fmv.d.x f18, x8
li x8, 0xd4086bd2baa85796
fmv.d.x f19, x8
li x8, 0xb06fbfddaff53451
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdc982b3498c8f889
sd x10, 0(x9)
li x10, 0x5effba7a3022ccda
sd x10, 8(x9)
li x10, 0xb59206743e139657
sd x10, 16(x9)
li x10, 0xee9c1f77c993c204
sd x10, 24(x9)
li x10, 0x1cef34329a8eba46
sd x10, 32(x9)
li x10, 0x279045e4b7fb6a0f
sd x10, 40(x9)
li x10, 0xa119ab0abfcb83bc
sd x10, 48(x9)
li x10, 0x27f512e56c59261f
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
fcvtmod.w.d x17, f19, rtz
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x14, x20, x15
fcvt.lu.d x15, f15, rup
csrrs x15, fflags, x0
fmul.s f19, f17, f20, rne
csrrs x16, fflags, x0
fence.i
mulh x18, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.d x18, f15, rne
csrrs x18, fflags, x0
fcvt.l.s x16, f20, rdn
csrrs x20, fflags, x0
fmin.s f16, f15, f18
csrrs x14, fflags, x0
fsqrt.s f15, f19, rmm
csrrs x18, fflags, x0
c.nop
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.d x13, f20, rdn
csrrs x20, fflags, x0
sraw x13, x18, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x14
li x2, 2415919041
c.ldsp x13, 16(sp)
c.nop
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x17, x17
fleq.d x17, f20, f20
csrrs x14, fflags, x0
li x13, 102
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x17, fcsr, x13
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, dyn
csrrs x14, fflags, x0
fle.d x17, f15, f16
csrrs x18, fflags, x0
c.addi16sp sp, 16
c.sub x13, x14
fence.tso
mulhsu x17, x20, x17
c.addw x13, x13
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 14(x12)
csrrs x19, fflags, x0
slliw x20, x15, 25
srlw x13, x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f14, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x17, x19, x17
c.srli x14, 5
and x17, x14, x15
fleq.d x16, f13, f20
csrrs x16, fflags, x0
fence.i
divw x16, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x17, x19, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x15, x18
c.or x13, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x17
fmul.s f17, f16, f13, rmm
csrrs x20, fflags, x0
fcvt.wu.d x14, f13, rne
csrrs x15, fflags, x0
li x8, 2415919040
c.lw x14, 16(x8)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 12(x12)
csrrs x16, fflags, x0
fence.i
li x2, 2415919056
c.swsp x15, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x17, f18, rtz
csrrs x18, fflags, x0
remw x15, x18, x16
fcvt.s.l f20, x15, rne
csrrs x18, fflags, x0
fence.i
li x8, 2415919037
fsw f16, 7(x8)
csrrs x18, fflags, x0
li x8, 2415919065
sd x13, 12(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x19
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x20, x13, x14
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x13, 21
fli.d f16, 0x1.0p-8
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x19, mcause, 2
fli.s f18, 0.25
csrrs x15, fflags, x0
fence.i
fnmsub.d f14, f17, f14, f14, rne
csrrs x19, fflags, x0
c.addw x15, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, rne
csrrs x18, fflags, x0
srliw x20, x16, 26
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x13, x19
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x18
fence.i
fcvt.d.lu f14, x20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f14, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919049
c.sdsp x19, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6380317985763328195
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, cycle, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x20, x16
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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