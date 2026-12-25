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
li x13, 0x89d39520fdd46ad4
li x14, 0x240fb03490736c05
li x15, 0x6b1a35f049d8959
li x16, 0x88d7442131143c68
li x17, 0x4acff9c4bad1bfa6
li x18, 0xc38914aed5a07d03
li x19, 0x60a41eb0319c6738
li x20, 0x7f5bc1d093dbd8e6
li x8, 0xca7e1d154c939afd
fmv.d.x f13, x8
li x8, 0xf4d7ece4c3c1db03
fmv.d.x f14, x8
li x8, 0x414fe274e4dfb50c
fmv.d.x f15, x8
li x8, 0xa6d9498bf09a5ba7
fmv.d.x f16, x8
li x8, 0x18b096f8d8d0ccfa
fmv.d.x f17, x8
li x8, 0x8bdd5d7e26a42ba7
fmv.d.x f18, x8
li x8, 0x4ba3e107666f2979
fmv.d.x f19, x8
li x8, 0xa706ab3ddc3a097f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71244614bcc850f1
sd x10, 0(x9)
li x10, 0x5589f24831a0b7af
sd x10, 8(x9)
li x10, 0xe74f984266efd37d
sd x10, 16(x9)
li x10, 0xff4bf8a0b5d8ee84
sd x10, 24(x9)
li x10, 0xd42d2419873cd9
sd x10, 32(x9)
li x10, 0x142fe681b3d1498b
sd x10, 40(x9)
li x10, 0x8c11d254a2cb348b
sd x10, 48(x9)
li x10, 0x4d8e3f420c0b9a2b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1817214585591473387 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4297793592645575632 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f15, f15, f16, f16, rdn
csrrs x18, fflags, x0
fround.s f16, f13, rtz
csrrs x14, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 14(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.d x13, f15
csrrs x20, fflags, x0
fsgnjx.s f18, f18, f15
csrrs x14, fflags, x0
or x13, x20, x18
c.ebreak
fli.d f16, 0x1.0p-16
csrrs x20, fflags, x0
fminm.s f13, f15, f14
csrrs x13, fflags, x0
li x11, 2415919033
lhu x14, 10(x11)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
fsgnj.d f17, f14, f14
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x18, x13
csrrsi x13, fcsr, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
addi x13, x14, 170
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x20
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x14, x20, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x18, x18
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2474187657 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 554634548 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.d x19, f19, rmm
csrrs x15, fflags, x0
sll x20, x20, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 8
fltq.d x15, f18, f17
csrrs x14, fflags, x0
c.ebreak
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x16, x17
fcvt.wu.s x18, f17, rne
csrrs x15, fflags, x0
fsgnjn.s f15, f13, f13
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x19, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, -6380022168371615425
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, mscratch, x19
fadd.d f19, f18, f20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.sub x13, x15
li x13, 3628530007804914493
csrrc x17, mscratch, x13
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 6(x8)
csrrs x15, fflags, x0
fsgnj.d f14, f20, f14
csrrs x17, fflags, x0
fmax.d f14, f18, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fsqrt.s f15, f20, rdn
csrrs x20, fflags, x0
c.ebreak
fcvt.l.s x14, f19, rdn
csrrs x14, fflags, x0
li x2, 2415919060
c.sdsp x13, 0(sp)
fence.i
c.addw x15, x13
xori x16, x19, 1917
li x12, 2415919063
lwu x17, 0(x12)
remu x19, x16, x15
fnmsub.d f18, f18, f19, f13, rmm
csrrs x16, fflags, x0
rem x16, x18, x15
li x14, -8855371496762375714
csrrc x16, dscratch0, x14
divuw x19, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f19, f14, f14, rdn
csrrs x14, fflags, x0
fcvt.s.wu f19, x20, rne
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x17, x16
fsgnjx.s f14, f13, f13
csrrs x16, fflags, x0
remu x18, x16, x18
fence.i
fcvt.l.s x20, f13, dyn
csrrs x18, fflags, x0
li x9, 2415919042
fsw f20, 12(x9)
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x19, x19, 3
fence.i
fcvt.s.wu f16, x15, rtz
csrrs x18, fflags, x0
or x13, x18, x17
divuw x20, x15, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x17
fmv.x.d x18, f17
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x20
li x8, 2415919056
lwu x19, 8(x8)
fcvt.w.d x16, f19, rup
csrrs x14, fflags, x0
fence.i
fminm.d f19, f17, f13
csrrs x13, fflags, x0
li x10, 2415919062
lhu x20, 12(x10)
c.addi x20, 17
divu x20, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x16, x13, x15
c.srai x13, 49
mulh x20, x14, x20
and x16, x18, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x20
c.and x15, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand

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