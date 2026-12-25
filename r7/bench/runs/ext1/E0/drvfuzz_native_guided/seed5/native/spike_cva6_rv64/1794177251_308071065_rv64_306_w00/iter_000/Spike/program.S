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
li x13, 0x2b1e4b93560040aa
li x14, 0x2411365cc4878c46
li x15, 0x2a24186d17d80349
li x16, 0x51bc160432486d3b
li x17, 0xee8e163e5f6962ce
li x18, 0xf1522dd0e7e81c9d
li x19, 0x37c11dcc2f334a00
li x20, 0xfe601182dcd64271
li x8, 0xcaae7413a98794a2
fmv.d.x f13, x8
li x8, 0x8b5b216a58147d92
fmv.d.x f14, x8
li x8, 0x336cbc99026fa15c
fmv.d.x f15, x8
li x8, 0x1b761dc8d1d2d134
fmv.d.x f16, x8
li x8, 0x64271ec6379155a6
fmv.d.x f17, x8
li x8, 0x8634cf422dc3ea1
fmv.d.x f18, x8
li x8, 0x8b7a4b77ff0320a2
fmv.d.x f19, x8
li x8, 0xe98a3fdf95203da4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x553439edd7079184
sd x10, 0(x9)
li x10, 0xb2f6464f4b68b6cf
sd x10, 8(x9)
li x10, 0x7f7e6901e8731699
sd x10, 16(x9)
li x10, 0xba4ce23a34089bd7
sd x10, 24(x9)
li x10, 0x30deb7fcdb2ee572
sd x10, 32(x9)
li x10, 0xaafa3591883a3429
sd x10, 40(x9)
li x10, 0x7e1a91e49ac3f96
sd x10, 48(x9)
li x10, 0x9730da9361090fc9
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
sra x20, x14, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x20, x17
li x10, 2415919056
fld f15, 6(x10)
csrrs x16, fflags, x0
fence.i
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 12(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x17, x20, x20
fmaxm.d f20, f20, f20
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x14, x13
li x9, 2415919054
lh x14, 11(x9)
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x13, x20
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
remuw x13, x18, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 28
fcvt.wu.s x14, f14, dyn
csrrs x13, fflags, x0
fmadd.s f18, f19, f19, f16, rdn
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 2(x8)
fence.i
rem x14, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.d x16, f16, rne
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 10(x12)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.s f20, f19, f16, f15, dyn
csrrs x19, fflags, x0
fmul.d f13, f15, f18, rne
csrrs x20, fflags, x0
fround.d f19, f16, rtz
csrrs x18, fflags, x0
fmv.w.x f17, x16
csrrs x13, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 3(x12)
csrrs x16, fflags, x0
fcvt.d.l f15, x17, rdn
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x14, x17
mulh x18, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x15
fle.s x15, f17, f17
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fsgnjn.s f14, f18, f13
csrrs x14, fflags, x0
fcvt.wu.d x19, f16, rup
csrrs x20, fflags, x0
mul x19, x14, x16
li x16, 30
csrrw x16, mcause, x16
csrrci x14, time, 28
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x18
fcvt.lu.d x17, f13, dyn
csrrs x14, fflags, x0
fmsub.d f14, f15, f17, f14, rtz
csrrs x20, fflags, x0
c.lui x19, 0xffffc
fcvt.s.d f13, f15, rdn
csrrs x16, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, dyn
csrrs x13, fflags, x0
li x12, 2415919065
lwu x18, 5(x12)
fli.s f17, 0.4375
csrrs x20, fflags, x0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, -22
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 2
mulhu x16, x16, x16
fence.i
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x16, f16, dyn
csrrs x15, fflags, x0
fli.s f20, 0x1.0p-15
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1141407952
csrrc x13, dcsr, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x13
sra x17, x16, x20
fcvt.d.s f20, f13
csrrs x17, fflags, x0
fmaxm.d f16, f20, f13
csrrs x17, fflags, x0
srai x15, x20, 52
fcvt.l.s x17, f19, rdn
csrrs x16, fflags, x0
fsqrt.s f14, f15, rtz
csrrs x13, fflags, x0
mulh x17, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, -9
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x14
fmax.s f18, f15, f15
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 1532
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x17, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x18, x17, x17
fence.i
c.sub x13, x15
li x12, 2415919045
ld x18, 13(x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
fmsub.s f16, f14, f15, f13, rup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x17, x18, x18
slt x20, x17, x13
li x12, 2415919064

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