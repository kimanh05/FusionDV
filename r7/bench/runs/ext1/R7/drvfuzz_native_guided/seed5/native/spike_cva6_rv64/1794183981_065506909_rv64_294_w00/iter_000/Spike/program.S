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
li x13, 0x9ab08460faa74f42
li x14, 0xcaac8c6dba1d50b9
li x15, 0x56265987bfbb7ce0
li x16, 0x13329a5a2e82fe3
li x17, 0xee41be5f4f1ad954
li x18, 0x51351195b3122df9
li x19, 0xced5dbdcdcf601bc
li x20, 0xab3abb39c694482d
li x8, 0x265fb05610ee6924
fmv.d.x f13, x8
li x8, 0xdc61a39eb808f3cc
fmv.d.x f14, x8
li x8, 0xef3e804563225a79
fmv.d.x f15, x8
li x8, 0xb157b7a0216da4dc
fmv.d.x f16, x8
li x8, 0xd1f6e8dcae45f301
fmv.d.x f17, x8
li x8, 0x7f7329abb97f68c7
fmv.d.x f18, x8
li x8, 0x72f712d5a083f9cd
fmv.d.x f19, x8
li x8, 0x99980dd74ce0af67
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd254107c54590882
sd x10, 0(x9)
li x10, 0xb5915952a3ba95dd
sd x10, 8(x9)
li x10, 0xfef3dc15228fbd0d
sd x10, 16(x9)
li x10, 0x51c28208b7a1d363
sd x10, 24(x9)
li x10, 0xc2cb5e922081af1
sd x10, 32(x9)
li x10, 0xb51cff6b9008ecb5
sd x10, 40(x9)
li x10, 0xbb56a8bd88d53cc4
sd x10, 48(x9)
li x10, 0xda9cfcd9849a157d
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
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 61
fence.i
srli x14, x20, 13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x16, x13
fence.i
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 7(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x18, x18, 42
c.ebreak
feq.s x13, f17, f18
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f19, x17, rdn
csrrs x15, fflags, x0
li x2, 2415919038
c.lwsp x14, 8(sp)
slti x15, x20, 417
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f20, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x20, 30
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x14, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
csrrwi x19, instret, 10
fltq.d x14, f19, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
fcvt.s.wu f20, x19, dyn
csrrs x19, fflags, x0
xor x15, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919054
fsd f18, 16(x11)
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 27
fmax.s f15, f19, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x9, 2415919059
c.sw x14, 4(x9)
divw x20, x16, x14
fence.i
mulw x19, x18, x15
fle.s x19, f18, f19
csrrs x18, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 10(x11)
fence.i
mulhu x16, x19, x17
csrrsi x20, instret, 8
mulw x18, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f15, x18, rne
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x15, x18, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x20, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, rmm
csrrs x17, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 7(x11)
csrrs x15, fflags, x0
fence.i
mulhsu x18, x14, x17
fmaxm.d f18, f13, f16
csrrs x20, fflags, x0
fleq.d x14, f16, f20
csrrs x13, fflags, x0
srai x18, x15, 31
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fli.s f19, 0x1.0p-3
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
mul x14, x13, x13
mulhu x17, x17, x13
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f20, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
c.mv x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f20, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
slti x13, x14, -2
fadd.d f17, f18, f18, dyn
csrrs x14, fflags, x0
li x15, 1
csrrc x19, frm, x15
fltq.d x20, f18, f19
csrrs x14, fflags, x0
fcvt.d.lu f15, x13, dyn
csrrs x20, fflags, x0
fmin.s f16, f14, f19
csrrs x18, fflags, x0
c.lui x17, 0x1d
c.addi16sp sp, 16
fmul.d f14, f17, f17, rne
csrrs x16, fflags, x0
mulw x19, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraiw x20, x15, 21
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x13, x13, 11
fmv.x.d x14, f18
csrrs x18, fflags, x0
fli.d f17, 1.5
csrrs x13, fflags, x0
li x12, 2415919033
lh x15, 0(x12)
fcvt.l.s x17, f18, rne
csrrs x17, fflags, x0
c.addw x15, x15
fli.s f13, 1.25
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x19
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x20
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, dyn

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