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
li x13, 0x9ea65bf2574788ce
li x14, 0xef85dd9b65ebb8ea
li x15, 0x5a60d90ee44750d2
li x16, 0x333267dc9b870b7e
li x17, 0x234291ae60c8f947
li x18, 0x1b2e4e913da8f4a
li x19, 0x57530ea4c287d44b
li x20, 0xea099294908da697
li x8, 0xfe43dcdccf8a86ec
fmv.d.x f13, x8
li x8, 0xf1a8fbe60cc9695a
fmv.d.x f14, x8
li x8, 0x510d249978b9fc72
fmv.d.x f15, x8
li x8, 0x4ff9328f3dfebda5
fmv.d.x f16, x8
li x8, 0x26c8c13a6e4dc41b
fmv.d.x f17, x8
li x8, 0x7f5912505314c4ee
fmv.d.x f18, x8
li x8, 0x6e180b26b3bd8a0b
fmv.d.x f19, x8
li x8, 0xbb9c1862750182f1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x21115f56dfc43e45
sd x10, 0(x9)
li x10, 0x7d7e768c875be44
sd x10, 8(x9)
li x10, 0xd46b29b737b83a87
sd x10, 16(x9)
li x10, 0xaeb3362a7876169b
sd x10, 24(x9)
li x10, 0x494c62c325f57a0f
sd x10, 32(x9)
li x10, 0x6fba2ce4600801c6
sd x10, 40(x9)
li x10, 0x8fe510a4fc70c746
sd x10, 48(x9)
li x10, 0x5fcad8f50f2ce57c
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
fence.tso
sltiu x20, x14, -1965
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x20, f18, f16
csrrs x19, fflags, x0
fle.s x20, f19, f15
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x13, -3
fleq.d x19, f15, f16
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x17
fsgnjx.s f15, f16, f16
csrrs x17, fflags, x0
csrrsi x18, cycle, 3
fdiv.d f19, f14, f14, dyn
csrrs x15, fflags, x0
remu x16, x15, x14
c.lui x17, 0x7
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f14, f14, f16, f17, dyn
csrrs x20, fflags, x0
c.add x18, x20
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x14
fcvt.s.wu f17, x15, rtz
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x14, x19
mulh x15, x13, x14
fcvt.s.d f18, f18, rdn
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x16
mulh x20, x15, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
fcvt.d.l f13, x20, dyn
csrrs x20, fflags, x0
mul x13, x18, x18
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x18, x13, x17
fcvt.l.s x20, f18, rtz
csrrs x18, fflags, x0
fsqrt.s f17, f20, rne
csrrs x13, fflags, x0
li x12, 2415919054
lhu x14, 4(x12)
li x9, 2415919063
c.sw x14, 8(x9)
fcvtmod.w.d x20, f16, rtz
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rdn
csrrs x14, fflags, x0
mulhu x13, x13, x15
c.li x14, -8
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f19, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f18, x18, rdn
csrrs x14, fflags, x0
fclass.s x20, f15
csrrs x20, fflags, x0
fence.tso
csrrwi x20, mcause, 5
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.s f13, f18, dyn
csrrs x14, fflags, x0
fminm.d f19, f15, f16
csrrs x15, fflags, x0
fence iw, ir
rem x14, x18, x13
fsub.d f13, f15, f18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x15, x19
mul x15, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x13, f18
csrrs x19, fflags, x0
c.or x14, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srliw x17, x18, 24
fcvt.s.wu f16, x17, rtz
csrrs x16, fflags, x0
fmv.x.w x19, f16
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x13, 14
fence.i
sllw x18, x13, x17
fminm.s f13, f14, f15
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
or x15, x18, x13
fence.i
mul x14, x18, x14
div x18, x16, x19
c.srai x15, 13
li x10, 2415919032
fld f15, 4(x10)
csrrs x13, fflags, x0
fence.i
c.or x14, x15
fence.i
fround.d f18, f18, rup
csrrs x18, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 14(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919063
c.ldsp x13, 16(sp)
li x11, 2415919052
sb x17, 10(x11)
fence.i
li x15, 0
csrrs x17, frm, x15
fle.s x20, f19, f19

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