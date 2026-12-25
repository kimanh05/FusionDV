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
li x13, 0x37a235a62d49f43f
li x14, 0x14724bc33ba75584
li x15, 0x2874a7ed8da42b3e
li x16, 0xf46c29142d9558f2
li x17, 0x4af8d400bbdfe93
li x18, 0x6161cf58b854f9c7
li x19, 0x419ef5271bb00bb3
li x20, 0x5be3cb45192b86a9
li x8, 0xa955da1165e1ebaa
fmv.d.x f13, x8
li x8, 0x66516a141d316dc7
fmv.d.x f14, x8
li x8, 0x6d1a194c72985449
fmv.d.x f15, x8
li x8, 0x63dee0b1ce8802f5
fmv.d.x f16, x8
li x8, 0x43455e8473a21a08
fmv.d.x f17, x8
li x8, 0x694a5de3ea5f461f
fmv.d.x f18, x8
li x8, 0x4314c94d6a24adb5
fmv.d.x f19, x8
li x8, 0xf9d188eced1f84f2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf282c94c25edd503
sd x10, 0(x9)
li x10, 0xa5eefd4e7790c12e
sd x10, 8(x9)
li x10, 0x28d9a5257ad1ddf1
sd x10, 16(x9)
li x10, 0xd639367d70bbd92c
sd x10, 24(x9)
li x10, 0x5ae609ef4eab8f18
sd x10, 32(x9)
li x10, 0xe194fb377f1cca28
sd x10, 40(x9)
li x10, 0x4458fb0213df07c0
sd x10, 48(x9)
li x10, 0x1db0346fffc7d12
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
fltq.s x17, f14, f13
csrrs x15, fflags, x0
fleq.d x18, f15, f13
csrrs x18, fflags, x0
li x2, 2415919045
c.ldsp x13, 0(sp)
li x16, 140
csrrs x17, fcsr, x16
fmsub.s f15, f15, f14, f17, rtz
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 9(x12)
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, dyn
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
c.xor x13, x13
mulhsu x13, x16, x19
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
srli x13, x17, 57
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x19
li x11, 2415919056
flw f15, 5(x11)
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x13, x19
fdiv.d f15, f19, f14, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f14, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 7316611252692764964
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch0, x15
c.or x13, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x16
c.lui x19, 0xe
fli.d f18, 256.0
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x15, x14, x20
fcvt.s.l f18, x18, rmm
csrrs x17, fflags, x0
fence.i
c.subw x14, x14
c.li x18, -28
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 15(x8)
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3664967590 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4265894476 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x19, 0xffff8
fmul.d f15, f15, f19, dyn
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 12(x8)
fcvt.s.l f15, x14, dyn
csrrs x13, fflags, x0
fle.d x13, f13, f16
csrrs x15, fflags, x0
mulh x17, x13, x18
fcvt.w.s x15, f20, dyn
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x14, x18, 1818
li x8, 2415919070
lw x14, 13(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919037
sd x20, 11(x8)
li x12, 2415919051
lbu x19, 11(x12)
fround.s f18, f16, dyn
csrrs x16, fflags, x0
fsgnjn.s f15, f16, f16
csrrs x17, fflags, x0
div x16, x17, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x14
remw x16, x18, x19
slt x20, x20, x14
fcvt.lu.d x20, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919047
sh x15, 7(x10)
li x10, 2415919037
c.ld x14, 0(x10)
csrrci x17, mtval2, 0
fnmsub.s f14, f19, f19, f13, rmm
csrrs x14, fflags, x0
fdiv.d f19, f18, f19, dyn
csrrs x14, fflags, x0
fcvt.s.lu f13, x19, rmm
csrrs x20, fflags, x0
li x10, 2415919060
c.sd x13, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
srli x14, x13, 8
fence.i
addw x16, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f14, f13, f16, f16, rmm
csrrs x19, fflags, x0
remuw x20, x18, x14
srl x13, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmul.d f18, f13, f16, dyn
csrrs x15, fflags, x0
fence.i
fence.i
c.ebreak
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
sraw x16, x20, x19
li x11, 2415919062
c.sw x13, 4(x11)
slliw x13, x19, 14
fence.i
fminm.d f13, f17, f20
csrrs x19, fflags, x0
li x15, 489179264125808070
csrrw x19, mtval2, x15
fleq.s x13, f15, f20
csrrs x17, fflags, x0
fcvt.d.l f15, x17, dyn
csrrs x18, fflags, x0
remuw x20, x14, x13
li x17, -1676020271980452803
csrrs x16, dscratch1, x17
fleq.d x13, f18, f18
csrrs x13, fflags, x0
fadd.d f18, f16, f19, rtz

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