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
li x13, 0x73c1a8d8195c04b8
li x14, 0x541ecf5703bfbf5a
li x15, 0xc767aef36ddfd354
li x16, 0x91dea5bcc30d9b03
li x17, 0x70d569081e56c88
li x18, 0xf68cc407dd4947cf
li x19, 0x631112d2c2737485
li x20, 0x829b72da688f0fa7
li x8, 0x87ac28e6b3eb98bb
fmv.d.x f13, x8
li x8, 0x9f71296e3cb83e5
fmv.d.x f14, x8
li x8, 0x3bc247adf8586241
fmv.d.x f15, x8
li x8, 0xb8bc1175d6d7e878
fmv.d.x f16, x8
li x8, 0x2c715715c59d96f4
fmv.d.x f17, x8
li x8, 0x2ffe681391139d1a
fmv.d.x f18, x8
li x8, 0x5b70e0a74161413e
fmv.d.x f19, x8
li x8, 0x40d083004d11d6a7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5a5a84dcc68a22c1
sd x10, 0(x9)
li x10, 0x92940c0f81437e20
sd x10, 8(x9)
li x10, 0x4668dd58b7228341
sd x10, 16(x9)
li x10, 0xb6fa2372c9527a24
sd x10, 24(x9)
li x10, 0xf4658041a5f7569
sd x10, 32(x9)
li x10, 0xa7e1c18647e8423f
sd x10, 40(x9)
li x10, 0xb3215a377bedd373
sd x10, 48(x9)
li x10, 0x24240510aaa726b0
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
fltq.d x20, f18, f20
csrrs x13, fflags, x0
remw x14, x16, x17
fadd.d f13, f15, f13, dyn
csrrs x16, fflags, x0
fence.i
fence.i
mulhsu x19, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f15, 1.25
csrrs x13, fflags, x0
fcvt.lu.d x18, f20, rmm
csrrs x19, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 9(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f18, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x18, 0x6
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 30
sra x15, x20, x19
c.subw x13, x13
fsgnjx.s f20, f17, f16
csrrs x20, fflags, x0
fence.i
fmin.d f13, f15, f13
csrrs x18, fflags, x0
slt x18, x16, x16
fmv.x.d x18, f14
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x17
fclass.s x17, f13
csrrs x20, fflags, x0
fence.i
c.or x15, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
fnmadd.s f18, f18, f20, f20, rup
csrrs x15, fflags, x0
fcvt.d.s f15, f20
csrrs x17, fflags, x0
li x18, -2609385728903208291
csrrs x14, mtval, x18
fmadd.d f18, f16, f14, f14, dyn
csrrs x20, fflags, x0
fcvt.s.d f14, f20, dyn
csrrs x16, fflags, x0
fsgnj.d f18, f20, f15
csrrs x19, fflags, x0
addi x17, x13, -1542
fence.i
fcvt.s.lu f17, x19, rup
csrrs x17, fflags, x0
c.xor x15, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x16, x14
andi x13, x14, -1598
add x16, x14, x18
fli.s f17, 0x1.0p-15
csrrs x17, fflags, x0
fcvt.d.wu f18, x15
csrrs x20, fflags, x0
fcvt.l.s x15, f18, dyn
csrrs x18, fflags, x0
fcvt.l.s x13, f16, rdn
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x18
fmv.x.w x13, f14
csrrs x13, fflags, x0
fence.i
li x8, 2415919066
sh x16, 3(x8)
fence.i
fdiv.s f20, f19, f14, dyn
csrrs x19, fflags, x0
divuw x19, x17, x15
fleq.s x17, f19, f14
csrrs x15, fflags, x0
rem x13, x17, x14
csrrci x14, frm, 4
c.addw x13, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addiw x20, -29
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5075338882287108502 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 6098410628153979470 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919036
sd x13, 6(x12)
lui x13, 339968
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x17
fminm.s f19, f15, f17
csrrs x17, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 14(x11)
fcvt.d.wu f15, x14
csrrs x14, fflags, x0
sub x17, x20, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 28
fence.i
csrrci x16, fflags, 25
rem x16, x13, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x17, x18
c.ebreak
c.addi16sp sp, 16
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 928526983 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1576796494 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x14, x20
fleq.d x18, f18, f16
csrrs x15, fflags, x0
fcvt.s.lu f14, x18, rmm
csrrs x19, fflags, x0
li x2, 2415919038
c.lwsp x16, 16(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x17, fflags, x0
remu x20, x17, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
sltiu x17, x14, -1299
fle.d x14, f18, f18
csrrs x19, fflags, x0
fminm.s f17, f17, f18
csrrs x16, fflags, x0
fmv.d.x f18, x18
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup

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