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
li x13, 0x69a138bc1f2f1cc
li x14, 0x87fb36c8b34a80d5
li x15, 0xffac3c4a797d793a
li x16, 0xa627f2ddffd4452c
li x17, 0xbba13ff4407eef0
li x18, 0xc2bef81d04d8436
li x19, 0xda22731de75b9078
li x20, 0x6ff1b8ff187257c2
li x8, 0x878565c5cfd2efb3
fmv.d.x f13, x8
li x8, 0xec5ec0c035a6b9f5
fmv.d.x f14, x8
li x8, 0xae0ecc99e0641242
fmv.d.x f15, x8
li x8, 0xffb37fa892beff75
fmv.d.x f16, x8
li x8, 0xd9ea51de1022b29a
fmv.d.x f17, x8
li x8, 0xcaaa9b1ae5c95f46
fmv.d.x f18, x8
li x8, 0xb0a577aefb32074e
fmv.d.x f19, x8
li x8, 0x6352ee41825fe632
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9c5c1e280764567d
sd x10, 0(x9)
li x10, 0x25026ae0be861a60
sd x10, 8(x9)
li x10, 0xe90d377e95c1645d
sd x10, 16(x9)
li x10, 0xdc714abd0afd6a18
sd x10, 24(x9)
li x10, 0x9921b73e2146d117
sd x10, 32(x9)
li x10, 0xee3e7a180ef21bef
sd x10, 40(x9)
li x10, 0x97f3fb00f514dc3a
sd x10, 48(x9)
li x10, 0xfe62e58b22adf67d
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
rem x19, x15, x19
c.slli x14, 41
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f14, f18, dyn
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x18, x16
fmaxm.d f13, f20, f16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
slli x18, x13, 18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x16, 487
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x13
csrrs x13, fflags, x0
c.andi x15, -31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f18, x18, rdn
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 5(x9)
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919060
fsd f16, 15(x9)
csrrs x14, fflags, x0
fcvt.w.s x15, f19, dyn
csrrs x15, fflags, x0
fmin.s f16, f16, f16
csrrs x18, fflags, x0
slliw x13, x18, 3
fsgnjx.s f17, f13, f19
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x20, x19
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
c.sub x14, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 0(x8)
csrrs x13, fflags, x0
fsgnjx.d f17, f14, f14
csrrs x14, fflags, x0
addiw x20, x20, 386
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrsi x15, dpc, 25
fadd.s f14, f14, f19, rmm
csrrs x16, fflags, x0
fsgnjn.s f17, f16, f13
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x20, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -5040383407401878287 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7902577782629702459 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x18, f19, f17
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x18, x14
fence.i
li x8, 2415919041
flw f14, 3(x8)
csrrs x17, fflags, x0
c.li x18, 30
fltq.d x15, f18, f14
csrrs x18, fflags, x0
csrrsi x13, frm, 0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 7(x10)
csrrs x20, fflags, x0
li x2, 2415919067
c.ldsp x18, 0(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x18, x20
li x2, 2415919044
c.lwsp x16, 8(sp)
subw x14, x17, x13
fence.i
addi x20, x14, -1697
add x17, x14, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x19
mulhsu x20, x20, x15
slt x14, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x13, x15, x14
remu x17, x19, x19
fli.s f13, 0x1.0p-8
csrrs x14, fflags, x0
fsgnjx.d f17, f15, f19
csrrs x13, fflags, x0
csrrwi x20, dscratch0, 10
c.ebreak
mulhu x17, x19, x14
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
lui x13, 147456
c.andi x15, 15
fcvt.s.lu f17, x16, dyn
csrrs x17, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x18
fsub.s f19, f16, f16, rup
csrrs x13, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x19, x19, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f14, f13, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f20, f16, f18
csrrs x15, fflags, x0
li x13, 8938819147786886927
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, instret, x13
div x13, x13, x15
slti x15, x16, 369
fmv.d.x f19, x13
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x12, 2415919042
lh x17, 6(x12)
srliw x15, x17, 17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x17
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
slliw x19, x18, 11
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, 1447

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