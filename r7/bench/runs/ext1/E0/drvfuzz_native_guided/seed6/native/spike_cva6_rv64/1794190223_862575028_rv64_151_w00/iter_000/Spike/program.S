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
li x13, 0x9bb894bbba72f53a
li x14, 0x2a6e0a0bce31f3d8
li x15, 0xf8d002d51bba8091
li x16, 0xf884a8d66fccd3de
li x17, 0x6a5f4226ce269673
li x18, 0x14699e3d7d22decf
li x19, 0xe4c785a6e8d6522e
li x20, 0x6478c0baaf8ef950
li x8, 0x57d118c057019fc6
fmv.d.x f13, x8
li x8, 0x714ba3b80a5fc880
fmv.d.x f14, x8
li x8, 0xcecb8aee43520d18
fmv.d.x f15, x8
li x8, 0x6fcd2c3b6017f0b7
fmv.d.x f16, x8
li x8, 0xbc34b30a52865ebd
fmv.d.x f17, x8
li x8, 0xd151730294b5718d
fmv.d.x f18, x8
li x8, 0x5ced5cda4a373027
fmv.d.x f19, x8
li x8, 0x5b57fc4cae5b870d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe4e49533702d47e1
sd x10, 0(x9)
li x10, 0x3bed00398c70e03b
sd x10, 8(x9)
li x10, 0xba7183494b2a9294
sd x10, 16(x9)
li x10, 0x670ff9ec78babff4
sd x10, 24(x9)
li x10, 0x6018956ecec966f8
sd x10, 32(x9)
li x10, 0x48a3ec9868d1c594
sd x10, 40(x9)
li x10, 0x49cee51b4c8f63a0
sd x10, 48(x9)
li x10, 0x41150a4e51d04bb5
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
fcvtmod.w.d x20, f19, rtz
csrrs x17, fflags, x0
fleq.s x16, f19, f17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.mv x18, x19
fmul.s f18, f15, f13, dyn
csrrs x17, fflags, x0
fnmadd.s f15, f14, f20, f20, dyn
csrrs x16, fflags, x0
fclass.d x15, f13
csrrs x18, fflags, x0
c.ebreak
fcvt.w.d x14, f16, rup
csrrs x20, fflags, x0
fcvt.s.w f20, x19, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 2415919045
c.sdsp x19, 16(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x18, 26
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
c.li x20, -2
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.or x13, x14
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 7(x11)
csrrs x14, fflags, x0
fmv.x.d x19, f16
csrrs x17, fflags, x0
fence.i
fsgnjn.d f15, f20, f20
csrrs x15, fflags, x0
divuw x15, x15, x20
fnmsub.d f17, f13, f16, f19, rup
csrrs x15, fflags, x0
froundnx.d f20, f14, dyn
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x19
fsub.d f15, f13, f16, dyn
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 12(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x16, x19
fnmsub.s f15, f14, f15, f20, dyn
csrrs x20, fflags, x0
fmv.x.w x18, f13
csrrs x18, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x20
fence.i
c.nop
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x14, x20, x13
csrrwi x20, frm, 23
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x18
div x19, x18, x13
sub x14, x20, x14
c.or x15, x13
c.addi16sp sp, 16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x17, x16, 1672
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x16
sllw x14, x15, x19
fence.i
remu x19, x14, x18
fcvt.s.wu f15, x13, dyn
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, -31
fdiv.s f15, f17, f19, dyn
csrrs x16, fflags, x0
fnmsub.d f13, f17, f17, f16, dyn
csrrs x19, fflags, x0
fdiv.d f16, f17, f15, rtz
csrrs x19, fflags, x0
li x11, 2415919061
lwu x15, 13(x11)
fmadd.d f16, f14, f13, f18, rtz
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x16, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x18, rup
csrrs x15, fflags, x0
or x13, x13, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x17, -393
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x19, x19
remw x14, x17, x14
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 7(x10)
add x13, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 10(x12)
csrrs x16, fflags, x0
rem x13, x14, x18
fsqrt.s f16, f18, dyn
csrrs x15, fflags, x0
fence.i
li x11, 2415919070
c.sw x13, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f13, f19, f16, rtz
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fmul.s f16, f18, f17, rdn
csrrs x20, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 10(x9)
remuw x17, x17, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
slt x16, x20, x14
fmul.d f15, f19, f16, rdn
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slti x19, x16, -655
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x16
fcvt.s.l f19, x18, rne
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
mulw x20, x13, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f20, f14, f15
csrrs x13, fflags, x0
li x13, -4377347628674871894
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x15, cycle, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x17, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
fence.i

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