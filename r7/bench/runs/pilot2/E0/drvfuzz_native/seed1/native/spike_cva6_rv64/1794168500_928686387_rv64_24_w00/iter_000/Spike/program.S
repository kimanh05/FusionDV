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
li x13, 0x5e2f922ad1cad903
li x14, 0x11bc66ba4673028
li x15, 0x88e30a582a151469
li x16, 0x76f6f77d8c445913
li x17, 0x36941795a7ca62f4
li x18, 0x1840ccb6a94dd739
li x19, 0x4be518eedcb55c8a
li x20, 0x1f608197b4c07f29
li x8, 0x467daf1aa3e0298c
fmv.d.x f13, x8
li x8, 0xb1bcd53dd2844afa
fmv.d.x f14, x8
li x8, 0x69c77fee12cc3a4d
fmv.d.x f15, x8
li x8, 0xde160c97817348e5
fmv.d.x f16, x8
li x8, 0xcd0f2742fdf6e55
fmv.d.x f17, x8
li x8, 0x4937ecda7c19aee4
fmv.d.x f18, x8
li x8, 0x73ff52274a045869
fmv.d.x f19, x8
li x8, 0xadb3f0155880b7a7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcab58160da71bf69
sd x10, 0(x9)
li x10, 0xb81f5a39d0e93551
sd x10, 8(x9)
li x10, 0x2a8ee561e0b281e3
sd x10, 16(x9)
li x10, 0xe64f58aada34d6c7
sd x10, 24(x9)
li x10, 0x76fc331785fa434d
sd x10, 32(x9)
li x10, 0x516d48cc3ecdb6cd
sd x10, 40(x9)
li x10, 0xee84583d0dedd7a3
sd x10, 48(x9)
li x10, 0x299a74250fd49fd1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
and x19, x15, x18
addi x16, x20, 277
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f18, f14, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, rmm
csrrs x13, fflags, x0
li x2, 2415919059
c.ldsp x13, 16(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x17, x19, x13
remw x14, x18, x17
fli.s f18, 1.5
csrrs x13, fflags, x0
fcvt.d.s f16, f16
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x15
c.xor x15, x13
c.nop
c.subw x13, x14
fmax.d f13, f13, f13
csrrs x19, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x15, x16, x16
fltq.s x14, f17, f14
csrrs x15, fflags, x0
fence.tso
fence.i
fnmsub.s f17, f18, f20, f16, rdn
csrrs x13, fflags, x0
csrrsi x13, dscratch0, 5
csrrsi x14, frm, 25
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f17, f13, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.s.wu f16, x14, dyn
csrrs x18, fflags, x0
div x13, x16, x17
fsgnj.d f17, f20, f18
csrrs x19, fflags, x0
sll x19, x14, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 7930827343240996001 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2158111861982338233 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
addiw x20, x20, 1849
c.lui x20, 0xfffec
c.xor x14, x13
li x13, 5715419442988925156
csrrw x13, instret, x13
fltq.s x15, f15, f17
csrrs x13, fflags, x0
fnmsub.s f13, f20, f14, f14, dyn
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.lu f17, x14, rup
csrrs x13, fflags, x0
fmin.d f17, f17, f19
csrrs x14, fflags, x0
fcvt.s.l f17, x14, rtz
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 1441
csrrci x19, mcause, 9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmin.d f14, f18, f15
csrrs x19, fflags, x0
rem x20, x13, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x17, x14, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x17
feq.s x19, f15, f18
csrrs x19, fflags, x0
c.mv x20, x19
fleq.d x19, f20, f19
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x13, x19
mulh x18, x20, x18
fcvt.d.w f13, x17
csrrs x19, fflags, x0
fence.i
fsqrt.d f20, f14, dyn
csrrs x19, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
sll x14, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1937630766 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2097278725 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rup
csrrs x17, fflags, x0
fnmadd.s f19, f19, f13, f18, rmm
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x13, x16
li x8, 2415919052
lw x16, 12(x8)
fence.i
fence.i
fcvt.wu.d x15, f19, rdn
csrrs x18, fflags, x0
c.or x15, x13
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x8)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1138096460 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3552324673 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x18, x16, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 49
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
sraw x17, x18, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fli.d f19, 0.75
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, rmm
csrrs x13, fflags, x0
fcvt.s.lu f15, x16, rup
csrrs x14, fflags, x0
fcvt.s.w f20, x13, dyn
csrrs x20, fflags, x0
c.addi x14, 18
fcvt.s.l f17, x18, dyn
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 14(x9)
csrrs x14, fflags, x0
fence.tso
csrrci x16, mcause, 4
sltiu x14, x19, -1349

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