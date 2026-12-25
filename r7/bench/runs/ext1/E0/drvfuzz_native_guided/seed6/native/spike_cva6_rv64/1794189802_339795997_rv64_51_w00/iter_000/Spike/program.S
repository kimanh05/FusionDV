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
li x13, 0x5e210bae378218c5
li x14, 0x77a2ce59f98d238d
li x15, 0xc538208590a8efea
li x16, 0x2f13cc45c397c793
li x17, 0xb99f3ce68b863df
li x18, 0x78d7b42029ccc5c0
li x19, 0xf2a16a7ca06d2414
li x20, 0xbc79e7421dc81e24
li x8, 0xb09b5da4c4b2e92b
fmv.d.x f13, x8
li x8, 0xe8d661559e7d8a18
fmv.d.x f14, x8
li x8, 0x80073b909ce0ecd4
fmv.d.x f15, x8
li x8, 0x96b829a9b3753e1d
fmv.d.x f16, x8
li x8, 0x1319fd43b967680b
fmv.d.x f17, x8
li x8, 0x45670dcf36d41398
fmv.d.x f18, x8
li x8, 0x91e832795acf3f29
fmv.d.x f19, x8
li x8, 0x3e4d25707648e2e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7fb03f3db8517aeb
sd x10, 0(x9)
li x10, 0x37e23d0d7971f4f2
sd x10, 8(x9)
li x10, 0x8b80c186fc1fc2b7
sd x10, 16(x9)
li x10, 0xe23cc890e252b3a2
sd x10, 24(x9)
li x10, 0x311cc479d1ec047f
sd x10, 32(x9)
li x10, 0x8e1419985f3763cb
sd x10, 40(x9)
li x10, 0x316005b2ee3dcdb7
sd x10, 48(x9)
li x10, 0x6f6573732dde934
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
divw x20, x19, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
fcvt.l.d x13, f15, rmm
csrrs x14, fflags, x0
li x11, 2415919043
fsw f19, 12(x11)
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x19
fmax.s f13, f16, f18
csrrs x19, fflags, x0
c.nop
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x13, 162
c.srli x15, 40
fnmadd.d f15, f18, f19, f13, dyn
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 8
mulhu x16, x19, x14
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 60
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x14, x19, x15
slti x19, x19, 621
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.wu f19, x19, dyn
csrrs x13, fflags, x0
li x11, 2415919048
fld f18, 6(x11)
csrrs x16, fflags, x0
feq.d x16, f16, f13
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, rdn
csrrs x15, fflags, x0
fmaxm.d f15, f13, f20
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x9)
fmv.x.d x19, f14
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f16, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x20
mulh x16, x20, x13
fence.i
fmul.d f18, f17, f14, dyn
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x16, x18
sra x17, x14, x16
fclass.d x18, f18
csrrs x15, fflags, x0
c.nop
fence.i
fnmadd.d f14, f19, f19, f16, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
or x16, x20, x15
fmul.s f13, f13, f16, rdn
csrrs x20, fflags, x0
c.subw x13, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x13, x15, x16
c.xor x15, x15
c.ebreak
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x15, x14, x13
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x19
feq.d x15, f15, f19
csrrs x19, fflags, x0
fli.d f16, 0.625
csrrs x14, fflags, x0
li x10, 2415919071
fsw f14, 1(x10)
csrrs x14, fflags, x0
fcvtmod.w.d x19, f17, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.d x17, f17, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x20, x19, x18
fmax.s f16, f15, f19
csrrs x16, fflags, x0
fli.s f15, 16.0
csrrs x17, fflags, x0
fdiv.s f16, f18, f17, rne
csrrs x13, fflags, x0
divuw x15, x18, x20
c.sub x13, x15
csrrwi x14, fflags, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f17, f19, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919065
c.sw x13, 8(x11)
csrrsi x19, mtval2, 5
sllw x19, x16, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x15, fflags, x0
fcvt.d.s f19, f13
csrrs x16, fflags, x0
fround.s f14, f15, dyn
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 4(x8)
fmul.s f20, f19, f15, rdn
csrrs x16, fflags, x0
c.or x13, x14
li x2, 2415919035
c.sdsp x16, 8(sp)
fsub.s f16, f15, f20, dyn
csrrs x17, fflags, x0
fence.i
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner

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