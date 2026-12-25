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
li x13, 0xedc16501b70a5681
li x14, 0x1afa199d1e969f1c
li x15, 0x9f0228e1f6bc6c18
li x16, 0xda80411c723e9c89
li x17, 0x90fb1c9c062d0a46
li x18, 0x44224109561de801
li x19, 0x8134abaa3bda7b22
li x20, 0xf5a98a1dfaa77b56
li x8, 0x87e393af3e2ae7e
fmv.d.x f13, x8
li x8, 0xf49c840a26fba1c4
fmv.d.x f14, x8
li x8, 0xd1b74d4becfbe4
fmv.d.x f15, x8
li x8, 0xa2c5d47acaa0f6c
fmv.d.x f16, x8
li x8, 0x3828ec7a1a4054ab
fmv.d.x f17, x8
li x8, 0xf4887c26ab222599
fmv.d.x f18, x8
li x8, 0xfd38a596400a75c9
fmv.d.x f19, x8
li x8, 0xedd33560972699ef
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x457c1ded3dccffe2
sd x10, 0(x9)
li x10, 0x612e5ac7e43520ed
sd x10, 8(x9)
li x10, 0xdf05192fbee6289a
sd x10, 16(x9)
li x10, 0x51d90840c7df1ba6
sd x10, 24(x9)
li x10, 0x245b9a522f4408d5
sd x10, 32(x9)
li x10, 0x8d5d10cfe759b448
sd x10, 40(x9)
li x10, 0x8e7f83e969fa0e77
sd x10, 48(x9)
li x10, 0x95b799c845e48f45
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, dyn
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x19
divu x16, x13, x15
li x9, 2415919047
lw x14, 3(x9)
sltu x16, x14, x19
c.lui x16, 0x1
fsqrt.s f19, f14, dyn
csrrs x14, fflags, x0
c.slli x19, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
c.addw x13, x14
fcvt.d.w f15, x19
csrrs x19, fflags, x0
fmax.d f15, f19, f13
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rdn
csrrs x14, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x10)
fli.s f14, 1.75
csrrs x17, fflags, x0
fmv.w.x f14, x20
csrrs x13, fflags, x0
c.lui x13, 0xfffe1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919059
lbu x20, 0(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x13, 996
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -28
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x14, x14
sll x17, x18, x20
li x11, 2415919042
sd x14, 4(x11)
fcvt.w.d x16, f20, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
and x18, x19, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fleq.s x15, f14, f15
csrrs x17, fflags, x0
c.and x15, x13
li x9, 2415919052
lhu x18, 16(x9)
li x8, 2415919058
c.sd x14, 8(x8)
li x10, 2415919060
sd x18, 12(x10)
fcvt.d.s f19, f17
csrrs x15, fflags, x0
fltq.s x15, f16, f20
csrrs x14, fflags, x0
li x9, 2415919050
lhu x14, 13(x9)
fence.i
fmax.d f20, f14, f14
csrrs x14, fflags, x0
flt.d x17, f14, f19
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 301033597 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2646382567 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x16
fle.d x17, f14, f13
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x13, x17
mulw x20, x20, x18
fcvt.s.wu f13, x19, rne
csrrs x15, fflags, x0
fcvt.w.d x15, f16, dyn
csrrs x17, fflags, x0
fsgnj.d f15, f13, f13
csrrs x15, fflags, x0
c.li x19, -23
div x15, x18, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x16
rem x15, x19, x15
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 1(x12)
csrrs x20, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x16
csrrci x17, mcause, 27
fmv.d.x f15, x17
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919053
c.ld x14, 0(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x17, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x15, fflags, x0
c.addi16sp sp, 16
fltq.s x18, f16, f16
csrrs x14, fflags, x0
fcvt.d.lu f17, x13, rne
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x13
fmax.d f20, f18, f16
csrrs x20, fflags, x0
mul x14, x14, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x18, x18
li x2, 2415919069
c.lwsp x18, 0(sp)
fli.d f14, 0.3125
csrrs x16, fflags, x0
li x2, 2415919034
c.ldsp x13, 0(sp)
li x19, 1090716828
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, dcsr, x19
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x14, x19
fence.tso
li x12, 2415919056
c.sd x14, 8(x12)
fli.s f20, nan
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x16
fence.i
fminm.s f18, f19, f18
csrrs x20, fflags, x0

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