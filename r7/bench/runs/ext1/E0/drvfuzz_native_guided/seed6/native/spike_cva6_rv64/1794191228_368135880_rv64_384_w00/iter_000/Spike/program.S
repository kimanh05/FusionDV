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
li x13, 0x6ea9caa229cdaf4d
li x14, 0xb245b44b5aa898e0
li x15, 0xa70b8ec7dbe8eda2
li x16, 0xee6ff9a99057b66b
li x17, 0xdc53db3440cf3fb4
li x18, 0xe8ccd05e7329cab6
li x19, 0xa19482594ac2c72
li x20, 0xce6f7acd67a2ca61
li x8, 0x8b2c5ee85e01f53
fmv.d.x f13, x8
li x8, 0x417b6cba00149e25
fmv.d.x f14, x8
li x8, 0xe8884c27faa18c13
fmv.d.x f15, x8
li x8, 0x85050fb9935dd31a
fmv.d.x f16, x8
li x8, 0x6ec25ee89b943a00
fmv.d.x f17, x8
li x8, 0x3a6ff356545f7711
fmv.d.x f18, x8
li x8, 0x3e61628ac7d58501
fmv.d.x f19, x8
li x8, 0x520130c91e832616
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc7036f3fc0bfac27
sd x10, 0(x9)
li x10, 0xeccf4d4a86833698
sd x10, 8(x9)
li x10, 0x74645f34e50995b1
sd x10, 16(x9)
li x10, 0x366ab8f9ea28173d
sd x10, 24(x9)
li x10, 0x1e0336adcdfa3460
sd x10, 32(x9)
li x10, 0xe22514babee6849
sd x10, 40(x9)
li x10, 0x6b9232978a5bf661
sd x10, 48(x9)
li x10, 0x855e222cfb124d1d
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
csrrsi x20, dscratch1, 5
csrrci x15, mtval, 15
fminm.d f15, f17, f17
csrrs x16, fflags, x0
ori x20, x14, 1439
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsqrt.s f20, f19, rdn
csrrs x15, fflags, x0
c.addi x19, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, -25
fsgnjx.d f15, f15, f19
csrrs x18, fflags, x0
fence.i
fmaxm.s f20, f17, f19
csrrs x20, fflags, x0
sraiw x20, x20, 13
fcvt.s.lu f13, x15, rmm
csrrs x15, fflags, x0
fmv.w.x f16, x20
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x13
fmaxm.s f13, f16, f19
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x15, -882
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rdn
csrrs x19, fflags, x0
fnmadd.d f16, f19, f15, f15, rmm
csrrs x13, fflags, x0
c.srli x14, 8
fmin.s f18, f19, f13
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, rup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f18, f16, f18
csrrs x18, fflags, x0
fadd.d f16, f19, f20, dyn
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 47
fence.i
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 14(x9)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919057
fsw f16, 4(x11)
csrrs x19, fflags, x0
fence.i
sltu x17, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x13, f14, rup
csrrs x17, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 8(sp)
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 9(x8)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x17
fmaxm.d f17, f17, f18
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x20
fcvtmod.w.d x18, f14, rtz
csrrs x15, fflags, x0
c.or x15, x15
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 13(x9)
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x17, x17, 50
fence.i
sllw x20, x13, x14
fli.d f16, 0.4375
csrrs x20, fflags, x0
fcvt.d.w f13, x20
csrrs x13, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 6(x10)
c.li x16, 12
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, dyn
csrrs x15, fflags, x0
fence.i
c.subw x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.sub x14, x14
divu x16, x14, x16
fence.i
fsgnj.s f18, f20, f15
csrrs x20, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x17
fcvt.lu.s x18, f16, rtz
csrrs x14, fflags, x0
or x14, x17, x14
fle.s x16, f15, f19
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x15
fsgnj.s f19, f17, f17
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 11(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x15
fnmsub.s f16, f16, f20, f19, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x19, x16
fclass.d x13, f16
csrrs x19, fflags, x0
or x15, x14, x16
fmsub.s f18, f20, f20, f19, dyn
csrrs x19, fflags, x0
c.srai x15, 53
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x16, x20, x14
li x2, 2415919053
c.lwsp x16, 16(sp)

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