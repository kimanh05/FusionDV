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
li x13, 0xe2cdc8245c1d0854
li x14, 0x20a75021165e2526
li x15, 0x559c633b6a7ab2aa
li x16, 0x2f80f070a9a2290e
li x17, 0x9a4c6cccb5a2b51b
li x18, 0x356849c591d18d54
li x19, 0x4983fc6a1ff845b7
li x20, 0x3a6eba22f9353d91
li x8, 0x747b3e92a31c6a51
fmv.d.x f13, x8
li x8, 0x4288a0d109b31c2e
fmv.d.x f14, x8
li x8, 0xa3ce749f26ae0d9c
fmv.d.x f15, x8
li x8, 0x9d92e1a6e824cf61
fmv.d.x f16, x8
li x8, 0xeaf871e703530e4b
fmv.d.x f17, x8
li x8, 0xc0cd955eda6498b5
fmv.d.x f18, x8
li x8, 0xe9b2bc7fdabc491d
fmv.d.x f19, x8
li x8, 0x243dc06a9d341c37
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x777079ab66a54b0c
sd x10, 0(x9)
li x10, 0xb638f7ff7c45af88
sd x10, 8(x9)
li x10, 0xd416d20c08da8ab3
sd x10, 16(x9)
li x10, 0xdf3034a1f09e6db3
sd x10, 24(x9)
li x10, 0xf69f341e66eb9143
sd x10, 32(x9)
li x10, 0xbc57a9e3f506189
sd x10, 40(x9)
li x10, 0xbaad1647d2e223e5
sd x10, 48(x9)
li x10, 0x719577c6b77ab478
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919071
sh x16, 1(x12)
li x2, 2415919063
c.lwsp x15, 16(sp)
fence.i
li x9, 2415919035
flw f18, 8(x9)
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 62
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
fleq.s x19, f16, f19
csrrs x13, fflags, x0
fnmadd.d f15, f16, f17, f18, rne
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.wu f20, x17
csrrs x18, fflags, x0
fence.i
csrrwi x15, mtval, 9
li x2, 2415919042
c.sdsp x16, 0(sp)
fsgnj.s f20, f19, f16
csrrs x15, fflags, x0
fsgnjn.s f15, f15, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.sub x15, x15
fleq.s x17, f18, f14
csrrs x18, fflags, x0
fence.i
sra x20, x15, x15
c.srli x13, 59
fli.s f17, nan
csrrs x16, fflags, x0
fltq.d x18, f18, f18
csrrs x14, fflags, x0
fleq.s x14, f14, f20
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x19, x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fence.i
c.addi x13, 13
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x19
remu x20, x19, x14
fence.i
div x15, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2419341940680340317 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -898965172597907719 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x14, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f14, f13, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmadd.d f13, f14, f16, f16, rup
csrrs x19, fflags, x0
divu x19, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sra x18, x19, x15
add x18, x19, x15
or x17, x20, x18
fmaxm.d f15, f14, f14
csrrs x19, fflags, x0
c.nop
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 0(x12)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 5(x9)
rem x15, x15, x15
ori x16, x16, -58
fmul.s f14, f13, f13, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x17, x20
divw x13, x18, x17
fadd.d f13, f19, f18, rne
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x17, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.lu f18, x15, dyn
csrrs x17, fflags, x0
fnmadd.d f13, f18, f19, f16, rup
csrrs x20, fflags, x0
divuw x13, x15, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x14, x19, x14
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmax.d f15, f20, f20
csrrs x19, fflags, x0
fence.i
fdiv.d f19, f13, f14, rdn
csrrs x20, fflags, x0
c.sub x15, x14
mulhsu x14, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f13, f17, f14
csrrs x16, fflags, x0
fcvt.s.d f15, f19, rdn
csrrs x18, fflags, x0
fnmadd.s f18, f18, f15, f15, rup
csrrs x15, fflags, x0
c.lui x20, 0xc
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fence w, ir
fmax.d f20, f18, f17
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x13, x16, x16
fence.i
fltq.s x19, f15, f16
csrrs x20, fflags, x0
fmsub.s f20, f16, f15, f14, dyn
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x14
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x19, x13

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