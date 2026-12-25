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
li x13, 0xc2a794f8fc3f01ad
li x14, 0x21927351112aca9c
li x15, 0x9b72041c502eeb26
li x16, 0x8ddf99c32b58067c
li x17, 0x2d3f6b5a574eaa4d
li x18, 0x819671071fc4d01b
li x19, 0x5dee7f56d99c0f21
li x20, 0x217192b96df6bb63
li x8, 0xfbfb540545f902dc
fmv.d.x f13, x8
li x8, 0xc66fbd13ded32022
fmv.d.x f14, x8
li x8, 0x4aafe7d3dc7a94bd
fmv.d.x f15, x8
li x8, 0xb09eca26cd3eebc7
fmv.d.x f16, x8
li x8, 0x5440902ea36f807e
fmv.d.x f17, x8
li x8, 0x4a069a005a3f57af
fmv.d.x f18, x8
li x8, 0x48c48a0472500b79
fmv.d.x f19, x8
li x8, 0xd8a4498b4614208d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7e60f74c1667e7b2
sd x10, 0(x9)
li x10, 0xa7f830aa9cd907b7
sd x10, 8(x9)
li x10, 0x4bc9ced2002606ed
sd x10, 16(x9)
li x10, 0x268f010c18ce7deb
sd x10, 24(x9)
li x10, 0x83d5e09459e8504a
sd x10, 32(x9)
li x10, 0x4ce8a7977c7a0529
sd x10, 40(x9)
li x10, 0x47b11bbe2c752e8f
sd x10, 48(x9)
li x10, 0xdf425109c56b7f05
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
fence.i
fcvt.d.s f17, f17
csrrs x15, fflags, x0
flt.s x19, f17, f20
csrrs x16, fflags, x0
csrrsi x15, frm, 0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 8(x10)
csrrs x19, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x17
fnmsub.s f14, f15, f19, f16, rup
csrrs x14, fflags, x0
fmsub.d f18, f15, f17, f18, rdn
csrrs x18, fflags, x0
fsgnjn.s f13, f17, f14
csrrs x14, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 62
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 16(x9)
csrrs x18, fflags, x0
c.subw x14, x15
fmadd.d f20, f18, f13, f18, rne
csrrs x18, fflags, x0
li x8, 2415919052
c.sd x15, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f14, f16, dyn
csrrs x18, fflags, x0
fence.i
fmsub.d f19, f20, f14, f19, rtz
csrrs x20, fflags, x0
fence.i
fsqrt.s f16, f17, rup
csrrs x15, fflags, x0
li x9, 2415919067
sw x18, 6(x9)
fence.i
remw x15, x15, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919038
c.ldsp x15, 0(sp)
li x9, 2415919047
ld x14, 3(x9)
mulhu x16, x17, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, 4
fsgnj.s f18, f18, f19
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x14, 0x1c
fence.i
li x9, 2415919047
sh x20, 11(x9)
c.srli x13, 34
c.srli x13, 63
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f15, f20, f13, dyn
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x14
fsub.d f14, f16, f16, dyn
csrrs x13, fflags, x0
fminm.d f20, f13, f15
csrrs x15, fflags, x0
fsgnjn.s f13, f17, f14
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.d.x f19, x20
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x14, 19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x18
fsgnjn.s f18, f16, f15
csrrs x17, fflags, x0
li x9, 2415919072
sb x14, 9(x9)
li x9, 2415919065
ld x16, 2(x9)
feq.s x15, f18, f18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x17, f16, f15
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x17, x19
c.addi16sp sp, 16
li x9, 2415919043
ld x14, 8(x9)
li x11, 2415919070
ld x13, 14(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x16, f16, f13
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x13, x18, -1463
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x20, 48
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 4(x12)
fli.d f15, 0x1.0p-3
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x15
remuw x18, x19, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x14, x17, -1072
li x9, 2415919049
fsw f13, 10(x9)
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 7(x12)
divu x19, x16, x19
fmv.x.d x18, f15
csrrs x17, fflags, x0
mulhsu x20, x13, x14
mulh x16, x17, x18
divuw x19, x20, x14
fnmadd.d f17, f19, f17, f17, dyn
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x19, x16
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 4(x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, rne
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup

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