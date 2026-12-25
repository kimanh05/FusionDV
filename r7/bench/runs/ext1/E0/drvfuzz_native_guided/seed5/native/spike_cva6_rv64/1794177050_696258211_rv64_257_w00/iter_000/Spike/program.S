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
li x13, 0xbafde604c1a1d532
li x14, 0x15f097620239e58d
li x15, 0xf2859c75f64caa7
li x16, 0xbdbfca83933665d4
li x17, 0xe7aa3bdd42cdd4d4
li x18, 0xb520649199ed720f
li x19, 0x450807dc32485a7f
li x20, 0xbb9ac6adb2e21d49
li x8, 0x796765a5c39a07cc
fmv.d.x f13, x8
li x8, 0x6683d7b1edd24ce6
fmv.d.x f14, x8
li x8, 0x5dbc0d9d8560f30b
fmv.d.x f15, x8
li x8, 0x45caedb8fa460725
fmv.d.x f16, x8
li x8, 0x456b6de023278e3f
fmv.d.x f17, x8
li x8, 0xb8b5c9902e31ee22
fmv.d.x f18, x8
li x8, 0xa0f65addbc06b426
fmv.d.x f19, x8
li x8, 0xa0502e7f46b229fc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x780714b12b3fc304
sd x10, 0(x9)
li x10, 0x36031bf862d01647
sd x10, 8(x9)
li x10, 0x3b7ea56056057fa5
sd x10, 16(x9)
li x10, 0x1bdfe2f934da3eeb
sd x10, 24(x9)
li x10, 0x97e1af36c35a41c4
sd x10, 32(x9)
li x10, 0x5e404095e0aacccf
sd x10, 40(x9)
li x10, 0x38a3f0292bb28812
sd x10, 48(x9)
li x10, 0xa446475ea0c08fd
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
fcvt.w.s x20, f16, dyn
csrrs x20, fflags, x0
sub x13, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.and x13, x15
fcvt.l.s x13, f17, rup
csrrs x14, fflags, x0
li x14, 6260576739519297277
csrrw x14, mtval2, x14
c.addiw x16, 29
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, dyn
csrrs x19, fflags, x0
sllw x16, x18, x13
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x17, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 4(sp)
li x2, 2415919041
c.ldsp x17, 8(sp)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 10(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, dyn
csrrs x18, fflags, x0
remu x15, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
divw x17, x13, x13
fcvt.d.l f16, x13, rmm
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f16, f18, f17, rdn
csrrs x13, fflags, x0
fence.i
fmsub.d f13, f15, f16, f14, rtz
csrrs x17, fflags, x0
li x11, 2415919042
lbu x14, 12(x11)
fle.d x14, f16, f13
csrrs x19, fflags, x0
csrrci x15, dscratch0, 13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fsgnj.s f15, f17, f19
csrrs x13, fflags, x0
fsub.d f13, f14, f18, rtz
csrrs x20, fflags, x0
fround.s f18, f16, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f19, f13, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x19, x16, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x16, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 36
li x10, 2415919034
ld x18, 3(x10)
fence.i
fsub.d f19, f20, f13, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -5697848710107565840
csrrc x18, time, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rmm
csrrs x14, fflags, x0
mulhu x13, x14, x19
mul x13, x18, x17
fnmsub.s f19, f16, f18, f15, dyn
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x15, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x18
divu x13, x17, x17
fcvt.s.lu f15, x20, rtz
csrrs x20, fflags, x0
c.addw x14, x15
fcvt.d.w f17, x17
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, 27
li x11, 2415919047
fsw f14, 11(x11)
csrrs x14, fflags, x0
li x2, 2415919043
c.swsp x18, 16(sp)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 8(x11)
csrrs x15, fflags, x0
fcvt.wu.d x15, f15, rdn
csrrs x19, fflags, x0
remuw x16, x14, x18
divw x18, x19, x17
fcvt.l.d x16, f20, dyn
csrrs x16, fflags, x0
c.sub x15, x15
fround.d f18, f20, dyn
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x16
fence.i
fminm.d f16, f18, f14
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 579092650 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2308643031 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 53
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rne
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 4
fence.i
c.addi16sp sp, 16
li x14, 1779991238906289725
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval2, x14
fence.i
fence.i
slli x20, x15, 40
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 13(x10)
csrrs x16, fflags, x0
c.addw x14, x15
li x11, 2415919033
sw x17, 1(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, dyn
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand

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