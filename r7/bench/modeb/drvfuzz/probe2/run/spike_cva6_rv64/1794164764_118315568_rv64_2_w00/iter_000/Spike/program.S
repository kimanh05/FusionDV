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
li x13, 0x540eea45e15fc89d
li x14, 0x98de014a8e28f17
li x15, 0xd273ae0ec491e33
li x16, 0xee6add3f6c073564
li x17, 0x9435f2cd884a064b
li x18, 0xcfd0eba68a2924f8
li x19, 0x2d9ee86ac2973f2c
li x20, 0x6d5980b2aa8d8120
li x8, 0xa103cbd58a301a56
fmv.d.x f13, x8
li x8, 0xc33b629bf38ed132
fmv.d.x f14, x8
li x8, 0x9c1aaa5020921735
fmv.d.x f15, x8
li x8, 0xd638b49d18327bd0
fmv.d.x f16, x8
li x8, 0xe525325c268ee537
fmv.d.x f17, x8
li x8, 0xe6950847b4454077
fmv.d.x f18, x8
li x8, 0x6625c14253e64337
fmv.d.x f19, x8
li x8, 0xb0a42ba920591aa7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd54d01d5d5f49c3a
sd x10, 0(x9)
li x10, 0xcf3c42de57f30a04
sd x10, 8(x9)
li x10, 0x35c14114c4f85785
sd x10, 16(x9)
li x10, 0x43032851ade7548c
sd x10, 24(x9)
li x10, 0x584a2dae47aa03d
sd x10, 32(x9)
li x10, 0x234954a6ce9d4325
sd x10, 40(x9)
li x10, 0x5eeb41016b1b0b0a
sd x10, 48(x9)
li x10, 0x2945cd75cc9fe332
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.l.d x14, f16, dyn
csrrs x15, fflags, x0
fminm.s f20, f19, f17
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
fcvt.wu.s x20, f13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f17, f16, f20, f17, dyn
csrrs x15, fflags, x0
fence.i
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 3(x8)
c.sub x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x16, x20
fmsub.d f17, f17, f17, f14, dyn
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x14
fence.i
mulh x15, x17, x17
div x14, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x15, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -20
li x2, 2415919033
c.swsp x20, 16(sp)
fsgnjn.d f13, f17, f13
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x20, x19, x18
fnmsub.s f13, f15, f15, f15, dyn
csrrs x15, fflags, x0
fmsub.s f19, f20, f19, f19, rne
csrrs x20, fflags, x0
fence.i
mulhu x19, x13, x20
fle.d x13, f18, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
fence.i
fence.i
c.nop
fli.s f17, 0.4375
csrrs x15, fflags, x0
froundnx.s f13, f20, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x8)
li x9, 2415919034
lh x19, 11(x9)
div x20, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f17, f15, f16, f19, dyn
csrrs x17, fflags, x0
mulw x17, x18, x17
c.and x13, x14
fmax.s f18, f19, f17
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
slli x17, x18, 37
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x18, x18, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
lui x14, 122880
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x18, x16, x19
fmul.d f19, f13, f17, dyn
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 4
andi x20, x19, -859
fcvt.s.l f19, x17, rup
csrrs x18, fflags, x0
fnmsub.s f19, f18, f17, f16, rne
csrrs x19, fflags, x0
c.addiw x16, 1
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f20, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x20, x18
sll x19, x14, x17
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rtz
csrrs x15, fflags, x0
li x8, 2415919045
c.lw x14, 4(x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x15, -21
div x13, x19, x18
add x14, x13, x15
fnmadd.d f19, f18, f18, f13, rne
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 0(x10)
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 60
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 3(x11)
li x18, 1140962004
csrrs x13, dcsr, x18
fcvt.s.d f17, f18, rne
csrrs x20, fflags, x0
li x2, 2415919066
c.lwsp x15, 0(sp)
remuw x13, x20, x13
fmax.d f18, f19, f13
csrrs x13, fflags, x0
fence.i
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 6(x12)
divuw x18, x19, x20
fcvt.s.lu f20, x20, dyn
csrrs x16, fflags, x0
fence.i
fsgnjn.s f16, f17, f13
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f15, f19, f15, f14, rup
csrrs x18, fflags, x0
fmaxm.d f19, f18, f20
csrrs x15, fflags, x0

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