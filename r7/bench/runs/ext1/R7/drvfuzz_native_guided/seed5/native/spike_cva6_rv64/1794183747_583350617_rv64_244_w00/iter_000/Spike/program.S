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
li x13, 0x99c54155a9c0bda9
li x14, 0xeade34f0c7a153a0
li x15, 0x33cc8d735301de10
li x16, 0x7e677fb2d4edff5
li x17, 0x3bf36edfaa028726
li x18, 0xcd87ad7656d63353
li x19, 0x1c6094851b4e8b92
li x20, 0xd5d35b970ad1c18e
li x8, 0xb0b5d63b94fbaa67
fmv.d.x f13, x8
li x8, 0xf33c059a12fb47f3
fmv.d.x f14, x8
li x8, 0x6870f39173aec4fc
fmv.d.x f15, x8
li x8, 0xde06aff54bf1f4bf
fmv.d.x f16, x8
li x8, 0xfd8aaf1fdff8f71d
fmv.d.x f17, x8
li x8, 0xab5665c5e4b1f1f0
fmv.d.x f18, x8
li x8, 0x20eea18b5eec5060
fmv.d.x f19, x8
li x8, 0x9365ff754edcd162
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x30bb1521ed3d8534
sd x10, 0(x9)
li x10, 0xccc0122f33029066
sd x10, 8(x9)
li x10, 0x7bc02e2947aabf78
sd x10, 16(x9)
li x10, 0x9adb59871d0dd36a
sd x10, 24(x9)
li x10, 0xc6283ac6c5c7ab6
sd x10, 32(x9)
li x10, 0x12c3a1c3e072c7a0
sd x10, 40(x9)
li x10, 0xbc33150e7cb09123
sd x10, 48(x9)
li x10, 0x34dcfd351812ca3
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
srli x16, x14, 21
c.li x14, -5
li x8, 2415919041
sb x14, 5(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x19, x19, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, -30
fence.i
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.or x13, x15
fclass.s x18, f13
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rne
csrrs x18, fflags, x0
fcvtmod.w.d x17, f20, rtz
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x14
fence.i
sra x16, x20, x17
c.addw x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x17
fmaxm.d f16, f18, f15
csrrs x20, fflags, x0
fcvtmod.w.d x20, f14, rtz
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x20
li x12, 2415919035
fld f20, 15(x12)
csrrs x13, fflags, x0
fadd.d f13, f20, f13, rdn
csrrs x19, fflags, x0
fcvt.w.s x16, f14, dyn
csrrs x17, fflags, x0
fcvt.wu.d x14, f20, rup
csrrs x16, fflags, x0
c.add x19, x18
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x20
lui x19, 856064
addiw x19, x18, -636
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.s f15, f14, f17
csrrs x17, fflags, x0
fleq.s x16, f16, f16
csrrs x13, fflags, x0
c.or x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, -751
fmul.d f18, f14, f18, rup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x14, x16, 37
divw x15, x15, x15
c.and x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -17
fleq.d x14, f19, f13
csrrs x15, fflags, x0
c.addiw x17, 12
fence.i
mulhsu x14, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919067
c.lwsp x20, 8(sp)
fltq.d x15, f20, f14
csrrs x13, fflags, x0
fcvt.d.l f20, x17, rne
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrwi x19, fcsr, 1
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 9(x10)
csrrs x18, fflags, x0
rem x13, x16, x17
fence.i
mulhsu x15, x18, x13
fnmsub.d f19, f13, f20, f14, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775804
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrc x17, mcause, x14
froundnx.s f14, f14, dyn
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x12)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srlw x13, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
mulh x13, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x17, x19, -384
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x15
fleq.s x15, f15, f15
csrrs x20, fflags, x0
or x16, x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f19, f20, f20
csrrs x19, fflags, x0
li x17, -3643387094914438934
csrrs x17, mtval, x17
c.addi16sp sp, 16
fadd.d f14, f20, f13, rne
csrrs x15, fflags, x0
fcvt.w.s x18, f14, rup
csrrs x13, fflags, x0
li x20, 2
csrrs x15, frm, x20
csrrwi x19, dscratch1, 12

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