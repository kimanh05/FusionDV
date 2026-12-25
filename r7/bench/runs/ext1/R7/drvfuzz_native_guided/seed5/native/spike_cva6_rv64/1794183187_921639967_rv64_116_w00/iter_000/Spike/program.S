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
li x13, 0x276b1c95f07a6b25
li x14, 0xc5afc0e098db7d2f
li x15, 0x42e167e920ccfc84
li x16, 0x360714a3eac695e0
li x17, 0xbf2eba82805b019f
li x18, 0x753a3800edee3d5f
li x19, 0xa75995e1304f733d
li x20, 0xf3f0ecfdbb34e946
li x8, 0xc7b7292798ff2c65
fmv.d.x f13, x8
li x8, 0x7d515cd55aac8803
fmv.d.x f14, x8
li x8, 0x6de7fc43c231c1e0
fmv.d.x f15, x8
li x8, 0xb499753b1d7f3d4b
fmv.d.x f16, x8
li x8, 0x12ad1ce9b564a3ec
fmv.d.x f17, x8
li x8, 0xf29d8232541e2c6a
fmv.d.x f18, x8
li x8, 0x858701ceaf81442b
fmv.d.x f19, x8
li x8, 0x61a0b7de0c6bf688
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x907d080c3921f475
sd x10, 0(x9)
li x10, 0xc09b5e2fa61a5eac
sd x10, 8(x9)
li x10, 0x541c96e6ca1200d7
sd x10, 16(x9)
li x10, 0x73399507a12c8488
sd x10, 24(x9)
li x10, 0x9a8fd4051cd43e17
sd x10, 32(x9)
li x10, 0x6a2ca6c8e1a56e49
sd x10, 40(x9)
li x10, 0x43f374e114bef606
sd x10, 48(x9)
li x10, 0xe901fbfb7457ac04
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
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 1(x8)
fence.i
srai x17, x15, 43
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
fminm.d f14, f15, f13
csrrs x20, fflags, x0
addiw x15, x17, 563
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x19, x17
li x10, 2415919042
c.sd x14, 16(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence i, ir
fence.i
fence.i
srai x13, x17, 9
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x18
fsub.s f16, f17, f18, rne
csrrs x17, fflags, x0
fnmsub.d f16, f15, f19, f17, dyn
csrrs x16, fflags, x0
addiw x18, x13, 1662
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x9)
andi x19, x16, -1770
c.addi x16, 18
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 5(x12)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fmin.d f17, f18, f18
csrrs x18, fflags, x0
fle.s x16, f15, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919070
fld f18, 3(x12)
csrrs x15, fflags, x0
fmul.s f17, f19, f19, rup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x20
fcvt.d.l f15, x16, dyn
csrrs x17, fflags, x0
c.slli x14, 24
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x18
fcvt.s.wu f15, x15, rne
csrrs x14, fflags, x0
fence.i
fle.d x17, f17, f13
csrrs x13, fflags, x0
c.addi x14, -32
divuw x14, x17, x13
fmin.s f15, f20, f18
csrrs x20, fflags, x0
fsub.d f18, f19, f20, rne
csrrs x20, fflags, x0
li x15, 1090664076
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x14, dcsr, x15
fence.i
c.lui x19, 0xffff0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.s f17, f16, f16, rup
csrrs x18, fflags, x0
fsgnj.s f14, f13, f17
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 18
fsgnjx.s f14, f20, f13
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 28
fence.i
c.srai x15, 55
fleq.s x18, f16, f19
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x15
c.andi x14, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f17, f17, f19
csrrs x18, fflags, x0
andi x16, x17, -1276
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x18
sraiw x17, x13, 27
c.slli x15, 45
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -1470
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 5(x9)
csrrs x18, fflags, x0
div x18, x14, x13
fcvt.wu.d x20, f15, rtz
csrrs x17, fflags, x0
fnmsub.s f20, f20, f16, f15, rmm
csrrs x17, fflags, x0
c.addi16sp sp, 16
fcvt.w.s x13, f13, dyn
csrrs x16, fflags, x0
fence.i
fence.i
remw x16, x19, x13
andi x18, x19, -1631
slti x20, x15, 1285
fmaxm.s f18, f13, f15
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, rtz
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x14
fleq.d x16, f18, f20
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -4
fclass.d x14, f20
csrrs x15, fflags, x0
fcvt.d.lu f14, x18, dyn
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, rne
csrrs x16, fflags, x0
csrrci x14, time, 29
fence r, o
fence.i
c.add x17, x18
fmin.d f17, f14, f16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f14, f20, f18
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f20 # Post data-sensitive cleanup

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