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
li x13, 0xb72aa9382f46ed5b
li x14, 0x364d902786d803e8
li x15, 0x58ffc744ae607ce
li x16, 0xc6aad55e72b6ca0c
li x17, 0x4b90b6f6ca2e8981
li x18, 0x2aece7347240808f
li x19, 0x7d7285d7b9373c3
li x20, 0x8ca868ee6baa7240
li x8, 0xdc07c7d323c43405
fmv.d.x f13, x8
li x8, 0x9f93149db46eafce
fmv.d.x f14, x8
li x8, 0x501855555116b0a8
fmv.d.x f15, x8
li x8, 0x73ad41fc74e1e655
fmv.d.x f16, x8
li x8, 0x3c53c19f17d198a4
fmv.d.x f17, x8
li x8, 0xa1001fcb777aba08
fmv.d.x f18, x8
li x8, 0xef519d4abdeec62d
fmv.d.x f19, x8
li x8, 0x737093ae3510e587
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x92b58060c1e3ecf2
sd x10, 0(x9)
li x10, 0xa2a72003e7dc1e6d
sd x10, 8(x9)
li x10, 0xbe7637a452a13795
sd x10, 16(x9)
li x10, 0xbb9b8777b7d779fa
sd x10, 24(x9)
li x10, 0x2b469ed6574901d6
sd x10, 32(x9)
li x10, 0x39ccd42db21c71e7
sd x10, 40(x9)
li x10, 0xba1c2a6ac4a1b67d
sd x10, 48(x9)
li x10, 0x933cf15e59804b8c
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
fence.i
xori x13, x20, 1064
li x19, 7127816479239668089
csrrs x17, mtval2, x19
csrrwi x14, dpc, 24
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x13, 1465
fence.i
c.li x18, 4
fmaxm.s f16, f20, f19
csrrs x16, fflags, x0
li x11, 2415919033
c.sw x13, 8(x11)
li x9, 2415919034
sb x13, 12(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, rmm
csrrs x19, fflags, x0
fence.i
fence.i
lui x14, 552960
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 40
fnmsub.d f15, f16, f16, f18, rdn
csrrs x16, fflags, x0
fcvt.s.w f15, x16, rtz
csrrs x16, fflags, x0
mulhsu x20, x20, x13
mulhu x14, x16, x14
slliw x13, x15, 3
li x14, -9223372036854775796
csrrc x16, mcause, x14
or x17, x15, x19
fclass.s x14, f17
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x16
fence.i
fmsub.d f17, f14, f16, f18, rne
csrrs x15, fflags, x0
fsgnjn.s f15, f14, f14
csrrs x20, fflags, x0
li x9, 2415919055
flw f18, 9(x9)
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2387917264 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1683846014 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x13
addw x17, x19, x15
fdiv.d f16, f15, f19, rup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.mv x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x13, x13
mulhsu x18, x15, x16
csrrwi x15, dscratch0, 2
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x18, f13, f19
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 8(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x19, x13
fmadd.s f20, f20, f18, f14, rdn
csrrs x13, fflags, x0
fcvt.d.w f14, x18
csrrs x18, fflags, x0
li x12, 2415919045
lbu x20, 7(x12)
fence.i
fround.d f20, f13, dyn
csrrs x13, fflags, x0
fmaxm.d f14, f20, f19
csrrs x14, fflags, x0
fsqrt.s f17, f14, dyn
csrrs x15, fflags, x0
li x12, 2415919043
c.sw x13, 12(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x14
fence.i
fltq.s x20, f20, f13
csrrs x16, fflags, x0
fsqrt.s f18, f19, rdn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x14, frm, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5080724689677147751 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2371704635490084269 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x14, x13
mul x15, x16, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
add x15, x16, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 16(x11)
csrrs x19, fflags, x0
slliw x20, x17, 16
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x13, x14, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x20, -7695873164347636529
csrrc x15, time, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f17, f19, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x17, f13, f15
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 38
mulhsu x16, x17, x17
fli.s f19, 1.25
csrrs x13, fflags, x0
fence.i
c.nop
fle.s x17, f15, f15
csrrs x13, fflags, x0
c.srli x15, 29
fmax.d f14, f15, f20
csrrs x20, fflags, x0
c.srai x13, 53
fadd.s f15, f20, f16, dyn
csrrs x19, fflags, x0
li x10, 2415919052
sh x17, 15(x10)
fli.d f16, 8.0
csrrs x16, fflags, x0
fdiv.s f18, f15, f15, dyn
csrrs x16, fflags, x0
c.addw x15, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x20, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x13
li x2, 2415919036
c.swsp x17, 12(sp)
slliw x15, x19, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -3148113406407682108
csrrs x17, dpc, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x18, -728
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup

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