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
li x13, 0x872b0a6cc3e0d878
li x14, 0x56a987828170b334
li x15, 0xb68a093cc5f347f4
li x16, 0x900e98193fd49202
li x17, 0xfffc1400cb6b78ed
li x18, 0xfef2f838c9c27570
li x19, 0x8eaf33f3333b3644
li x20, 0x940eb0ae3d0c9dd3
li x8, 0xf9deb5d99fcf6721
fmv.d.x f13, x8
li x8, 0x1ca2f7997141cc2e
fmv.d.x f14, x8
li x8, 0x9eb896935c1c623
fmv.d.x f15, x8
li x8, 0x1e46068ec32311d4
fmv.d.x f16, x8
li x8, 0xa14935b20ad0eaca
fmv.d.x f17, x8
li x8, 0x91c872f22441fbad
fmv.d.x f18, x8
li x8, 0x461a1872ad0c41ea
fmv.d.x f19, x8
li x8, 0xc81134e8104d3401
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd4ecb2701fa200cf
sd x10, 0(x9)
li x10, 0xfd518003a5a00569
sd x10, 8(x9)
li x10, 0x7f0f768996c626fe
sd x10, 16(x9)
li x10, 0xcc43fc2ee69d5e95
sd x10, 24(x9)
li x10, 0x5a6a915f870c8070
sd x10, 32(x9)
li x10, 0x90a0f902c55f505a
sd x10, 40(x9)
li x10, 0x100be30ef74a93bf
sd x10, 48(x9)
li x10, 0xa292794939d134bd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x20, x18
fcvt.w.d x18, f16, rmm
csrrs x15, fflags, x0
sub x20, x16, x19
fsub.d f18, f20, f17, dyn
csrrs x15, fflags, x0
slliw x16, x19, 23
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x14, x20
divw x14, x15, x20
fle.d x14, f16, f16
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 5(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
c.add x15, x17
divu x17, x14, x15
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rtz
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 35
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6044250699329224367 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4167967060925272874 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x14, f14, f15
csrrs x13, fflags, x0
c.or x13, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x17, -1112
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x16
fence.i
fle.s x13, f15, f15
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, 30
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2730316727 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x15, 57
subw x16, x20, x13
fleq.s x20, f13, f13
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x13
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x18, x17
froundnx.s f19, f15, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x19, x19
li x20, 21
csrrc x14, mcause, x20
csrrwi x20, cycle, 3
fence.i
fcvt.w.s x16, f14, rne
csrrs x18, fflags, x0
c.and x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.w f13, x13, rdn
csrrs x20, fflags, x0
fli.d f15, 0.75
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x14
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 29
fmin.s f14, f16, f17
csrrs x17, fflags, x0
slt x15, x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x17, -959
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x18, fflags, x0
rem x16, x15, x13
fence.i
sraw x16, x19, x13
mulw x16, x20, x16
c.addi x19, -23
fmul.s f16, f15, f13, rmm
csrrs x14, fflags, x0
fnmadd.d f17, f15, f19, f17, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x14, x20, x20
c.xor x14, x15
li x16, 6613728856179129040
csrrc x17, time, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919049
sw x20, 8(x10)
c.mv x16, x19
li x10, 2415919038
fsw f17, 6(x10)
csrrs x14, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 11(x8)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x13, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 9(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.w f17, x13
csrrs x18, fflags, x0
fmadd.s f18, f20, f19, f15, dyn
csrrs x20, fflags, x0
c.mv x15, x15
ori x17, x15, 478
csrrwi x16, instret, 21
mulw x19, x14, x17
fli.d f16, 2.5
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x13, fflags, x0
mulh x14, x14, x15
c.sub x14, x15
fmv.x.d x19, f15
csrrs x17, fflags, x0
fmv.w.x f20, x19
csrrs x19, fflags, x0
divuw x20, x16, x19
li x8, 2415919069
c.sw x14, 12(x8)
c.nop
fmin.s f14, f14, f13
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
fsgnj.d f14, f14, f16
csrrs x19, fflags, x0
froundnx.d f17, f17, dyn
csrrs x16, fflags, x0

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