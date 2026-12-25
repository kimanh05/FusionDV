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
li x13, 0xccf27cad550961de
li x14, 0x5b5ee3ee715b1f6c
li x15, 0xbb86c997202ba047
li x16, 0xc1edf7cb257c879d
li x17, 0x9c7cbaab4602df9c
li x18, 0x5664add70518b736
li x19, 0xe10e74d508acc733
li x20, 0x37b82b676039d61b
li x8, 0x4747da5d7379db18
fmv.d.x f13, x8
li x8, 0x9ca7c6146f089058
fmv.d.x f14, x8
li x8, 0x5e3aa43414a24b9
fmv.d.x f15, x8
li x8, 0x7ca9ea32978476ea
fmv.d.x f16, x8
li x8, 0x47d035b51ce18ebd
fmv.d.x f17, x8
li x8, 0x8f2a1482eb2468be
fmv.d.x f18, x8
li x8, 0xe0cc41c5d67cffc0
fmv.d.x f19, x8
li x8, 0x1cc9bec02afb686c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x524c7f39acf393bd
sd x10, 0(x9)
li x10, 0x6438473c30874fdf
sd x10, 8(x9)
li x10, 0xd6ffa4443eaf36c9
sd x10, 16(x9)
li x10, 0x38e032407993aeaa
sd x10, 24(x9)
li x10, 0xcb566d04f0d2491
sd x10, 32(x9)
li x10, 0xa7a8b6acef76b347
sd x10, 40(x9)
li x10, 0xad911efc7c8b35d7
sd x10, 48(x9)
li x10, 0xb04e5ec4b02f0c03
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
rem x18, x13, x18
fence.i
div x17, x18, x15
li x10, 2415919055
fld f20, 13(x10)
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x17
fsub.d f13, f14, f20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x10, 2415919033
c.sw x13, 16(x10)
sub x15, x16, x20
fleq.d x13, f19, f13
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, 1391
feq.s x13, f14, f14
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x18, dyn
csrrs x20, fflags, x0
fadd.d f20, f15, f18, dyn
csrrs x18, fflags, x0
li x12, 2415919042
sb x15, 3(x12)
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
mulhsu x18, x15, x18
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 4(x9)
li x11, 2415919059
c.sd x14, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
li x9, 2415919044
fsw f17, 6(x9)
csrrs x13, fflags, x0
fsub.s f13, f13, f13, rdn
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x18
li x11, 2415919070
c.ld x14, 0(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x18, x15, 26
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 4602421396032193007
csrrs x15, dscratch0, x18
srlw x18, x15, x14
fence.i
srliw x14, x14, 2
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -15
fmaxm.s f16, f15, f16
csrrs x20, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
fdiv.s f18, f14, f19, rmm
csrrs x14, fflags, x0
slliw x20, x13, 25
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x17, x16
fle.d x18, f18, f19
csrrs x17, fflags, x0
fcvt.lu.s x14, f13, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, dyn
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 7(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 2(x9)
fleq.d x20, f14, f14
csrrs x18, fflags, x0
csrrsi x18, mcause, 17
divu x18, x16, x19
fsgnjx.s f13, f13, f15
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
feq.s x15, f15, f16
csrrs x19, fflags, x0
srl x17, x20, x13
li x2, 2415919053
c.lwsp x17, 12(sp)
fmaxm.s f17, f19, f17
csrrs x18, fflags, x0
mulh x13, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775780
csrrw x19, mcause, x17
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x14, -915
fsgnjn.d f18, f20, f15
csrrs x19, fflags, x0
feq.d x13, f16, f13
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x15, x16
fli.s f16, 0x1.0p-16
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f13, -1.0
csrrs x19, fflags, x0
fcvt.d.w f17, x18
csrrs x19, fflags, x0
fence.i
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 2(x10)
fadd.d f19, f17, f15, rup
csrrs x16, fflags, x0
fclass.d x17, f15
csrrs x18, fflags, x0
lui x13, 356352
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 4(x10)
c.lui x13, 0x5
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, 25
fmv.x.w x16, f17
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x20, x19, x20
divuw x18, x17, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x15
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x18, 24
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup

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