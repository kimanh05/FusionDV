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
li x13, 0xa52e28f7b8d9bdc8
li x14, 0x31060d69c4e0afa5
li x15, 0xd6d082fa1bede069
li x16, 0x7e17f6884a0261b9
li x17, 0x8076dafde0bb98a9
li x18, 0x5c541ad7a6889bcb
li x19, 0x6017dd0a01865352
li x20, 0x43ac3055eba1059a
li x8, 0xd074729e401433e6
fmv.d.x f13, x8
li x8, 0x8ac256e8a78a928d
fmv.d.x f14, x8
li x8, 0x5d256413ceb2652d
fmv.d.x f15, x8
li x8, 0xddb1633c7dfb434e
fmv.d.x f16, x8
li x8, 0xa71b2da73a9e20b1
fmv.d.x f17, x8
li x8, 0x5f94cc1693eee8b6
fmv.d.x f18, x8
li x8, 0xa7afa18d7a78f673
fmv.d.x f19, x8
li x8, 0xe619f9b91bb4cc74
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2cf3ae82637e9625
sd x10, 0(x9)
li x10, 0x57f24f241c0ae432
sd x10, 8(x9)
li x10, 0xf5e8f0ea1a19f358
sd x10, 16(x9)
li x10, 0xc1cad924962f00df
sd x10, 24(x9)
li x10, 0xee089a20b3db70b8
sd x10, 32(x9)
li x10, 0x491efe92dd9f6409
sd x10, 40(x9)
li x10, 0xb67e89cc746fbd77
sd x10, 48(x9)
li x10, 0x7d3dd6942bf0c7ba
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
fence.i
fmadd.d f20, f17, f17, f16, dyn
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x12, 2415919046
lh x13, 4(x12)
froundnx.s f16, f14, rmm
csrrs x16, fflags, x0
slliw x19, x20, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, dyn
csrrs x13, fflags, x0
c.lui x18, 0xffff2
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rdn
csrrs x13, fflags, x0
srl x13, x18, x13
fcvt.l.s x16, f16, rne
csrrs x17, fflags, x0
fleq.s x15, f13, f14
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x20
feq.s x13, f13, f13
csrrs x13, fflags, x0
ori x14, x16, -310
li x2, 2415919071
c.swsp x20, 4(sp)
fmv.x.d x17, f19
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x16
fcvt.w.d x19, f20, dyn
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x17, x14, 7
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x18, x14, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x19
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 8(sp)
li x18, -7097980429331090227
csrrw x17, dscratch1, x18
fence.tso
remuw x16, x20, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x9)
fmsub.d f19, f17, f18, f19, dyn
csrrs x13, fflags, x0
fminm.d f19, f15, f20
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fence.i
li x14, -5114533285137549390
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval2, x14
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 14(x11)
fminm.s f14, f18, f15
csrrs x18, fflags, x0
fence.i
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 6(x9)
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x18, x17, x19
divu x13, x14, x18
fcvt.s.d f14, f17, dyn
csrrs x14, fflags, x0
fcvt.s.l f20, x13, dyn
csrrs x13, fflags, x0
fclass.d x13, f17
csrrs x16, fflags, x0
c.sub x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3814781544 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7699922 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x13, f18, f15
csrrs x20, fflags, x0
mulh x19, x15, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x13, x14, x16
fcvt.lu.d x19, f19, rne
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x20, x20, 1631
fltq.d x18, f14, f13
csrrs x13, fflags, x0
fence.i
srli x13, x14, 54
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, rne
csrrs x13, fflags, x0
csrrsi x18, mtval, 21
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 11(x9)
csrrs x16, fflags, x0
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x19, x18
and x15, x18, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x16, x13
li x20, -7400575414685021841
csrrw x20, mtval, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x18, x13
c.li x17, -20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x18
fmsub.s f19, f20, f14, f14, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 1(x10)
c.lui x20, 0x1
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3146626894288179760 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4118695420863276434 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f13, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltiu x16, x20, -1589
flt.s x19, f13, f16
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x18, x14
fmv.d.x f15, x15
csrrs x16, fflags, x0
fadd.s f16, f14, f15, dyn
csrrs x18, fflags, x0
fcvt.lu.d x16, f13, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x10, 2415919039
c.sw x15, 8(x10)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 11(x11)
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
fli.s f18, 0x1.0p-8
csrrs x20, fflags, x0
fence.i
fsgnjx.d f13, f15, f13
csrrs x14, fflags, x0
mulhu x18, x18, x17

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