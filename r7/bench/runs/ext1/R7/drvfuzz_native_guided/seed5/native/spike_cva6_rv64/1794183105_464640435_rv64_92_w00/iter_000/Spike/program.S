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
li x13, 0x78139bdcbfde5b24
li x14, 0x79ca212381a35ce6
li x15, 0x94b1b45631e36b4d
li x16, 0xffdfdb04c1cbe876
li x17, 0x93df5caa15147554
li x18, 0x4413c31b81ba4611
li x19, 0xd41387a2c3073466
li x20, 0xc20764b3a0d8b812
li x8, 0x448aea30f3a73fae
fmv.d.x f13, x8
li x8, 0xb964ce6c48e7667e
fmv.d.x f14, x8
li x8, 0x885410899e3ea58
fmv.d.x f15, x8
li x8, 0x25f0d888197e841d
fmv.d.x f16, x8
li x8, 0x8d9c278adc02dd09
fmv.d.x f17, x8
li x8, 0x44194e5770920a3e
fmv.d.x f18, x8
li x8, 0x143c6fb161b83df8
fmv.d.x f19, x8
li x8, 0x9e54cdf424c96064
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x253a8c8b6cd36841
sd x10, 0(x9)
li x10, 0xe20ca470d89c2c76
sd x10, 8(x9)
li x10, 0xc1b60ef2f57b728e
sd x10, 16(x9)
li x10, 0xce141249ac15d142
sd x10, 24(x9)
li x10, 0x45160cf8d39fa2e6
sd x10, 32(x9)
li x10, 0x200e81f6593c1a1d
sd x10, 40(x9)
li x10, 0xf85fe745f0619bfb
sd x10, 48(x9)
li x10, 0x56fffce9a47633f1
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
fmax.s f16, f18, f19
csrrs x19, fflags, x0
divw x19, x18, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x13
fence.i
fence.i
fence.i
fmadd.s f20, f15, f13, f13, rmm
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 55
fence.i
fclass.d x20, f20
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x20, fflags, x0
csrrci x14, mcause, 21
rem x19, x19, x16
li x10, 2415919036
lwu x18, 2(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x16, x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli x18, x20, 28
li x2, 2415919040
c.lwsp x20, 16(sp)
li x12, 2415919056
c.lw x15, 12(x12)
fence.i
li x8, 2415919045
sw x20, 11(x8)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 51
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x16
fsub.s f20, f17, f19, dyn
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fmaxm.s f18, f20, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x15
slt x16, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rtz
csrrs x19, fflags, x0
fmaxm.s f13, f16, f14
csrrs x16, fflags, x0
fmsub.s f16, f20, f14, f14, dyn
csrrs x14, fflags, x0
fence.i
li x16, -2817041020736039326
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x14, mscratch, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x18
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x14, 2002
fmin.s f13, f17, f16
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 0(x12)
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x14, fflags, x0
li x8, 2415919052
lb x20, 16(x8)
slliw x16, x14, 6
c.li x19, -13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x15, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x15, fflags, x0
fence.i
c.andi x15, -6
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x14
fnmsub.s f18, f17, f13, f15, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
fminm.s f15, f15, f20
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2127072923 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1235707599 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.d f19, f15, f19
csrrs x14, fflags, x0
mulhsu x13, x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x20, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
mulw x13, x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1593824411542064161 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 222248386758097307 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
fltq.d x13, f19, f18
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x18, x18
fmax.d f19, f19, f16
csrrs x19, fflags, x0
fmv.d.x f15, x19
csrrs x13, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 5(x10)
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2373733866653055407
csrrs x15, dscratch1, x18
fleq.s x16, f14, f19
csrrs x15, fflags, x0
c.lui x13, 0xffff0
fmax.d f13, f14, f15
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x17
fmaxm.d f19, f17, f14
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x15, 0x6
fleq.s x14, f13, f19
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