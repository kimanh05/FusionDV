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
li x13, 0x9e20cb4f8cfd1c77
li x14, 0x174b6cd04902cd37
li x15, 0xc399af780bc29721
li x16, 0xc3ca471e78c9dc83
li x17, 0x7fd727b50dc5acde
li x18, 0x9f2b9ea998029e58
li x19, 0x6f3e3684d60f7a64
li x20, 0xfd847e978eafd1e3
li x8, 0x984bfe2dea53f3d4
fmv.d.x f13, x8
li x8, 0x35cd873415e35a73
fmv.d.x f14, x8
li x8, 0x9063bccf4935f0d4
fmv.d.x f15, x8
li x8, 0x887cc13321efb49c
fmv.d.x f16, x8
li x8, 0xbe4c93aabbadfb79
fmv.d.x f17, x8
li x8, 0x3026ba50a6cb79b5
fmv.d.x f18, x8
li x8, 0xeb2429c657360989
fmv.d.x f19, x8
li x8, 0x14b6497b2bbf4dcc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x821fc1c4923388ac
sd x10, 0(x9)
li x10, 0x629bc2eaf4f5cafb
sd x10, 8(x9)
li x10, 0xa4f418108ba404aa
sd x10, 16(x9)
li x10, 0xceba4badd80f0d43
sd x10, 24(x9)
li x10, 0xbba818367ad44d1c
sd x10, 32(x9)
li x10, 0xd5b6392bb7944f19
sd x10, 40(x9)
li x10, 0x9d043000294c1f15
sd x10, 48(x9)
li x10, 0x541f389f6790966b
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
li x18, 8526232951908495251
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval, x18
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, rmm
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 22
fltq.s x18, f19, f16
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x20, -1399
fence.i
fclass.s x18, f15
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
mulh x19, x17, x14
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x16
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919058
sd x18, 15(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x17
fround.s f15, f17, rup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fminm.s f17, f14, f17
csrrs x13, fflags, x0
li x13, -1153052214585679948
csrrc x20, dpc, x13
rem x15, x14, x14
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 13(x10)
csrrs x15, fflags, x0
fmax.d f15, f13, f13
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x18
csrrwi x13, mtval, 29
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -26
subw x20, x18, x17
slt x14, x16, x18
feq.d x20, f19, f17
csrrs x15, fflags, x0
xor x14, x19, x13
fcvt.d.w f18, x15
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x2, 2415919066
c.ldsp x17, 0(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x13
mulhsu x17, x14, x17
fmadd.s f17, f19, f17, f14, dyn
csrrs x19, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 6(x12)
fleq.s x14, f20, f18
csrrs x16, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 10(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x14, -26
fle.s x13, f15, f15
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
remw x14, x13, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x20
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 6(x11)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f13, f17, f17
csrrs x14, fflags, x0
c.or x15, x15
mulh x17, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fround.s f19, f15, rtz
csrrs x13, fflags, x0
divu x16, x16, x19
slli x20, x20, 22
fnmsub.s f13, f16, f18, f18, rmm
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x13, fflags, x0
slliw x19, x18, 19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x16, -1592
sltiu x14, x17, -850
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f15, f19, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, 21
c.sub x13, x14
add x15, x18, x20
fsgnj.d f16, f18, f20
csrrs x13, fflags, x0
fmaxm.d f15, f14, f13
csrrs x16, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fleq.d x13, f15, f18
csrrs x15, fflags, x0
fli.d f15, 0.375
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, -1253
fence.i
c.li x13, 9
fence.i
fltq.s x19, f19, f18
csrrs x17, fflags, x0
c.li x14, 27
remuw x14, x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fence.i
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 13(x10)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x12)
csrrs x17, fflags, x0
fcvt.wu.d x16, f20, rne
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 15(x12)
fsgnjx.d f18, f15, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rdn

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