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
li x13, 0xbac54be76a2dabfd
li x14, 0x86e0308e8e8727cb
li x15, 0x352c70699f920f6b
li x16, 0x43bad618033d1759
li x17, 0x5d1cc9b5dbe1a6eb
li x18, 0x4744a790ea35a28c
li x19, 0xb6550569b9c3d6cf
li x20, 0x814fe6f0d497c0ce
li x8, 0x456f07e3577f77f2
fmv.d.x f13, x8
li x8, 0x906235e9008238a
fmv.d.x f14, x8
li x8, 0x3b03fda2f8e9f795
fmv.d.x f15, x8
li x8, 0x658b3f7b17f7b300
fmv.d.x f16, x8
li x8, 0x473a359dc73368e4
fmv.d.x f17, x8
li x8, 0x9571a61f9ac41c12
fmv.d.x f18, x8
li x8, 0x9ce1ae5bdc75db86
fmv.d.x f19, x8
li x8, 0x672f7bc43b17e00a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x38dd23ec43e5d7c4
sd x10, 0(x9)
li x10, 0xea3faf72f1fe3937
sd x10, 8(x9)
li x10, 0x2d54ef5e4123f36a
sd x10, 16(x9)
li x10, 0x3d420f76a73a80d9
sd x10, 24(x9)
li x10, 0x61368053147b04e6
sd x10, 32(x9)
li x10, 0x3458e4bda142904e
sd x10, 40(x9)
li x10, 0xc16005361b7d04f0
sd x10, 48(x9)
li x10, 0x3e27e0d9705b0ddc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x20, x20, x17
c.ebreak
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x17, f16, f15
csrrs x15, fflags, x0
mulh x16, x20, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x2, 2415919052
c.sdsp x17, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fnmadd.s f19, f14, f19, f18, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 5273742984848314804
csrrw x15, dpc, x18
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 7(x9)
fsgnjn.s f20, f20, f16
csrrs x15, fflags, x0
fleq.s x14, f20, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x17
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 12(x10)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrsi x18, cycle, 10
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x17, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x13, x17
fcvtmod.w.d x20, f15, rtz
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x15, x15, 816
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f20, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f19, x18, rtz
csrrs x14, fflags, x0
fsgnjn.d f18, f17, f16
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x19, x13, 52
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x17, fflags, x0
c.li x15, -11
fltq.s x20, f15, f13
csrrs x16, fflags, x0
li x12, 2415919052
c.lw x14, 12(x12)
li x8, 2415919038
c.sd x15, 0(x8)
fence.i
fmv.w.x f18, x19
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x13, 1
sltiu x16, x16, -719
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x16
fence.i
remu x17, x16, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x15, x15
fcvt.d.wu f20, x15
csrrs x19, fflags, x0
fmaxm.s f15, f15, f15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 1
csrrs x19, frm, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, 21
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x20, x18
divw x16, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 29
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x19, x17
c.sub x15, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x20
sll x16, x16, x13
c.addi16sp sp, 16
fli.d f15, 0.5
csrrs x14, fflags, x0
fleq.s x17, f14, f18
csrrs x17, fflags, x0
c.mv x16, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919035
c.sw x13, 8(x8)
andi x18, x18, -1105
fnmadd.d f20, f15, f16, f17, rdn
csrrs x20, fflags, x0
fence.i
li x20, -5468970576888300714
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x16, mscratch, x20
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remu x18, x17, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x18, fflags, x0
fcvt.d.s f15, f13
csrrs x20, fflags, x0
fmaxm.s f19, f16, f15
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f13, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slt x14, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fsgnjx.d f19, f15, f16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919047
c.swsp x15, 12(sp)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x18
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 10(x11)
div x17, x17, x20
fminm.s f15, f20, f14
csrrs x15, fflags, x0
mulhu x20, x18, x15
li x10, 2415919036
ld x18, 3(x10)
fminm.s f16, f14, f13
csrrs x16, fflags, x0
fence.i
fmaxm.d f15, f13, f20
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 3
c.or x13, x15
fmsub.d f15, f17, f13, f14, dyn
csrrs x18, fflags, x0
c.li x14, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919060
sw x18, 3(x11)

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