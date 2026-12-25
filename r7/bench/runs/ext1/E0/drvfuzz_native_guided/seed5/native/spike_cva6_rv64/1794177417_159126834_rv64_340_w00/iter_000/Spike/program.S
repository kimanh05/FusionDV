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
li x13, 0x8bf107e973801503
li x14, 0x418add7d76811aa4
li x15, 0xc0206d6fcbb0a007
li x16, 0xe8edb2d07c07b289
li x17, 0x896836feaf9d3798
li x18, 0x965cfdae70189ff3
li x19, 0xe371b199491271a1
li x20, 0x8c23f4d78eecf496
li x8, 0x61f3ebb266323137
fmv.d.x f13, x8
li x8, 0x616126a212a77f7b
fmv.d.x f14, x8
li x8, 0x4284871160fe6b73
fmv.d.x f15, x8
li x8, 0xb4a15ac5a8c08d80
fmv.d.x f16, x8
li x8, 0x495a2cda2968c3fb
fmv.d.x f17, x8
li x8, 0xaa04cb765c86feb5
fmv.d.x f18, x8
li x8, 0xee998c3b0e1f8b04
fmv.d.x f19, x8
li x8, 0x4f9c99e6af357e03
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4e885a57bc9d7053
sd x10, 0(x9)
li x10, 0xdb7d555e7cc551d5
sd x10, 8(x9)
li x10, 0x81e7032620f7b9a3
sd x10, 16(x9)
li x10, 0xfc9c119bc80e2bc3
sd x10, 24(x9)
li x10, 0xf82338e355030483
sd x10, 32(x9)
li x10, 0x8e3ca7307e516756
sd x10, 40(x9)
li x10, 0xc743fa2b77ea512d
sd x10, 48(x9)
li x10, 0xc2af018d4d2fc551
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
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x13
li x9, 2415919065
c.lw x14, 0(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, -19
fence.i
fminm.d f20, f15, f20
csrrs x16, fflags, x0
fsub.d f13, f17, f14, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f17, f13, f19, f18, dyn
csrrs x18, fflags, x0
div x14, x19, x16
mul x17, x15, x16
sub x13, x17, x13
li x10, 2415919063
lhu x17, 0(x10)
fence io, rw
sra x18, x14, x14
fcvt.s.l f17, x13, rup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
xor x17, x13, x19
mulhu x13, x19, x17
fence.i
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x14
fle.s x19, f15, f17
csrrs x14, fflags, x0
csrrwi x13, dcsr, 18
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x15, x16, x18
li x8, 2415919032
c.lw x13, 12(x8)
fsgnj.s f13, f17, f17
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 5
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, -5
fadd.d f18, f20, f13, rup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x13, x19
xori x16, x13, -933
fmaxm.s f14, f15, f16
csrrs x19, fflags, x0
fsgnjn.s f15, f15, f16
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 9(x9)
csrrs x20, fflags, x0
fence.i
c.srai x14, 15
csrrci x17, dpc, 20
fminm.d f16, f13, f17
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x19, x14
fcvt.wu.d x19, f19, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x15, 17
sltu x18, x17, x17
fleq.s x17, f13, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x18, fflags, x0
remuw x13, x15, x15
subw x16, x19, x14
fmv.d.x f19, x18
csrrs x20, fflags, x0
fence.i
slti x20, x17, -601
c.add x13, x19
fcvt.w.s x14, f20, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 7(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 8457531518805337196
csrrc x14, dscratch0, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x15
fence.i
fclass.d x19, f20
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
srlw x17, x19, x20
c.mv x15, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x13, x15, x16
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 7969127577614843549
csrrs x19, instret, x15
div x14, x13, x20
fmv.d.x f19, x15
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x17
fsqrt.s f20, f19, rtz
csrrs x18, fflags, x0
c.addiw x17, -31
or x18, x13, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x13, x15
fminm.d f13, f18, f14
csrrs x14, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 6(x10)
csrrs x19, fflags, x0
fmsub.d f14, f17, f16, f14, rtz
csrrs x16, fflags, x0
fence.i
fdiv.s f17, f17, f15, rup
csrrs x18, fflags, x0
c.sub x14, x14
c.sub x15, x14
sub x19, x19, x18
divw x20, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 11(x11)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srli x13, 58
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x13
c.addw x14, x15
fli.s f14, 1.75
csrrs x16, fflags, x0
li x12, 2415919045
fsd f15, 4(x12)
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 7(x12)
csrrs x14, fflags, x0
li x9, 2415919053
fsw f18, 1(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup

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