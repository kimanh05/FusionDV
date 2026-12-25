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
li x13, 0xd6259cc70b762aa
li x14, 0xbd57b25749974cb7
li x15, 0xe3624628f14d6208
li x16, 0x978644ae3359546b
li x17, 0x6229135507a5258a
li x18, 0x36a17e3013b843c3
li x19, 0x79894f1051b1f222
li x20, 0xa6bc23ace9f2b121
li x8, 0x4288c0fbc5665ab6
fmv.d.x f13, x8
li x8, 0x1d2d339c93a5a1a0
fmv.d.x f14, x8
li x8, 0xcfc5472beefc1585
fmv.d.x f15, x8
li x8, 0xd1fd80600436952e
fmv.d.x f16, x8
li x8, 0x9514ea6b6336d2f3
fmv.d.x f17, x8
li x8, 0xd845c92ab4ab436c
fmv.d.x f18, x8
li x8, 0x1cda657c011dadb7
fmv.d.x f19, x8
li x8, 0x1ed971661bf368b9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xafbfc285d20c7b13
sd x10, 0(x9)
li x10, 0xba4ac5b486b1813
sd x10, 8(x9)
li x10, 0x12a7cd191ba8ef5e
sd x10, 16(x9)
li x10, 0x135485204ddfc292
sd x10, 24(x9)
li x10, 0xb8d71a082f9c0e9
sd x10, 32(x9)
li x10, 0x8ac7d75848726560
sd x10, 40(x9)
li x10, 0xad6ebc830d855713
sd x10, 48(x9)
li x10, 0x4e7cd46511fa4407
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
fcvt.w.s x20, f19, rup
csrrs x19, fflags, x0
mulhsu x17, x19, x17
li x11, 2415919068
lwu x14, 10(x11)
fmax.s f13, f18, f14
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x20
fleq.s x20, f19, f20
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x19, x20
fnmsub.d f16, f17, f14, f17, rne
csrrs x20, fflags, x0
fminm.s f15, f13, f19
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x18, x19
fmadd.d f14, f20, f18, f20, rup
csrrs x18, fflags, x0
li x11, 2415919061
c.sw x13, 4(x11)
flt.d x13, f17, f17
csrrs x16, fflags, x0
fence.i
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x13, x18
fence.i
fcvtmod.w.d x17, f17, rtz
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 30
fmax.d f16, f17, f17
csrrs x15, fflags, x0
fltq.s x18, f18, f14
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x16, 1492
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x19
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
fcvt.w.s x20, f15, rup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3861226420 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 744479793 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x8)
fle.s x16, f14, f20
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x17, 1572
fcvt.l.d x20, f13, rne
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
fence.i
c.li x16, 19
divu x17, x20, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 4
sll x14, x13, x13
fnmadd.s f19, f20, f18, f14, rup
csrrs x15, fflags, x0
c.mv x18, x20
li x14, -7546368867152394712
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x17, dpc, x14
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x19
fcvt.d.lu f16, x16, rdn
csrrs x13, fflags, x0
sltiu x20, x19, -1511
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi16sp sp, 16
sraiw x18, x19, 6
fsgnjn.s f18, f13, f13
csrrs x17, fflags, x0
flt.d x17, f17, f16
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x17
fcvt.wu.d x15, f14, rdn
csrrs x20, fflags, x0
li x8, 2415919045
fsd f14, 14(x8)
csrrs x13, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x18
fmin.d f13, f20, f20
csrrs x17, fflags, x0
fnmadd.s f19, f16, f20, f16, rdn
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x16, x16, x15
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x15
slt x15, x13, x17
addiw x13, x18, -806
li x2, 2415919045
c.ldsp x19, 0(sp)
remuw x16, x15, x14
fence.i
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, -30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919037
flw f18, 14(x9)
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.d f20, f19, f19
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x13
fmaxm.d f15, f16, f15
csrrs x13, fflags, x0
fcvt.d.lu f13, x15, rup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f16, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.and x13, x14
sltu x18, x17, x18
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x15
fmv.w.x f20, x14
csrrs x16, fflags, x0
fmadd.d f19, f15, f16, f16, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rup # Post data-sensitive cleanup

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