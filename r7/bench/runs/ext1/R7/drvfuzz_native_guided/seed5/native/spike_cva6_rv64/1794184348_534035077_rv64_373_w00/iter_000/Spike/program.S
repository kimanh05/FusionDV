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
li x13, 0x32f2609031217786
li x14, 0xd3e703ca9d41c916
li x15, 0xc84f42bcbb1f4de7
li x16, 0x2f1a24d9e36cb68a
li x17, 0x3d6a412ee7299544
li x18, 0xd1ae7f145e034b94
li x19, 0x82cdd6ce95b48470
li x20, 0x2fb00c8d6e059f7e
li x8, 0x6dae9f5a016ffc48
fmv.d.x f13, x8
li x8, 0x7ff828fcb8c5b86
fmv.d.x f14, x8
li x8, 0x647fb67aa5e2aaf0
fmv.d.x f15, x8
li x8, 0xff44dd336128dda1
fmv.d.x f16, x8
li x8, 0x4b5ed85d039d626a
fmv.d.x f17, x8
li x8, 0xfe826bc721bacf98
fmv.d.x f18, x8
li x8, 0xe7eecef6a37590d7
fmv.d.x f19, x8
li x8, 0x83f5fca779adae57
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4a9b8d3f14d1e599
sd x10, 0(x9)
li x10, 0xc55a4fa39ff94ea3
sd x10, 8(x9)
li x10, 0xf9f80b2f7c928791
sd x10, 16(x9)
li x10, 0x6821aac381995ece
sd x10, 24(x9)
li x10, 0x89e484b03f67cea3
sd x10, 32(x9)
li x10, 0x4ca4de4328c281b1
sd x10, 40(x9)
li x10, 0xb753ae3ea4abf295
sd x10, 48(x9)
li x10, 0x1942f61931aea882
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 26
fsgnjn.d f15, f19, f18
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919069
c.ld x14, 8(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f17, f19, f20, f20, dyn
csrrs x18, fflags, x0
fence.tso
fence.i
li x14, 6763498777199006729
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, mscratch, x14
fminm.s f19, f18, f15
csrrs x13, fflags, x0
fence.i
c.lui x16, 0x3
srliw x14, x17, 11
fmax.s f18, f19, f14
csrrs x20, fflags, x0
fence.i
csrrwi x19, instret, 18
li x2, 2415919039
c.swsp x13, 4(sp)
c.ebreak
li x9, 2415919048
c.sd x13, 0(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.s f13, f14, dyn
csrrs x17, fflags, x0
flt.d x19, f19, f20
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2758900955 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, dyn
csrrs x15, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, dyn
csrrs x15, fflags, x0
sub x16, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f13, f14, f15
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 22
rem x18, x13, x17
slt x13, x16, x16
fmsub.s f13, f20, f20, f16, rdn
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fcvt.lu.d x17, f20, rtz
csrrs x14, fflags, x0
fmin.s f14, f20, f13
csrrs x18, fflags, x0
fence.i
mul x13, x13, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x14
c.andi x13, -7
fcvt.d.w f19, x19
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x17, x18
fli.s f17, 0.375
csrrs x15, fflags, x0
fleq.s x19, f17, f14
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 15(x11)
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 3
fence.i
fence.i
mulh x20, x18, x19
divu x20, x15, x15
rem x15, x14, x14
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x14, x15
li x12, 2415919062
lw x19, 4(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919066
c.sw x14, 16(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rne
csrrs x19, fflags, x0
c.sub x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3763078658 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 539874082 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x15, x20, 343
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
ori x20, x14, 304
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f14, 128.0
csrrs x15, fflags, x0
fmv.w.x f15, x20
csrrs x18, fflags, x0
c.addi x16, 5
c.li x15, 4
fmul.d f13, f17, f13, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f20, f14, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x17, x13
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 13(x12)
fsgnjx.d f20, f15, f18
csrrs x16, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 13(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x16, rdn
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x14
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 11(x12)
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x18, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.lu f20, x13, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x17
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x18
fence.i
fence i, ow
c.addw x13, x15
c.addiw x13, 25
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 12(x10)
fsgnjx.s f16, f18, f18
csrrs x17, fflags, x0
fcvt.wu.d x18, f14, dyn
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x13, rtz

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