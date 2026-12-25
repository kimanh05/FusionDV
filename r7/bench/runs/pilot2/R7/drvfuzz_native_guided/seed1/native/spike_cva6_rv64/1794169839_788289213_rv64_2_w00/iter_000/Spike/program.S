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
li x13, 0x4ebf4baf54752448
li x14, 0x1b25f5746f340536
li x15, 0xebbabc36afc93123
li x16, 0x4c45832d1d655efa
li x17, 0xd02a85c2023b8c06
li x18, 0x8d905a53a8b6d2c9
li x19, 0x85676c9579024bd1
li x20, 0x3db83fd64df84ace
li x8, 0x1d71e024d59531d
fmv.d.x f13, x8
li x8, 0x7a2c5d9b82bf3b89
fmv.d.x f14, x8
li x8, 0xe3859d6ff6fe9217
fmv.d.x f15, x8
li x8, 0xb72ae5e3764e5ba4
fmv.d.x f16, x8
li x8, 0x9a4622e299ffe29b
fmv.d.x f17, x8
li x8, 0x9e2a9265148c3f58
fmv.d.x f18, x8
li x8, 0x2060a00990f4a1a5
fmv.d.x f19, x8
li x8, 0x223f69763a09abc0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfcb925eeb5f4318b
sd x10, 0(x9)
li x10, 0x365fd74a44ab4364
sd x10, 8(x9)
li x10, 0x4d184e90a93d2d89
sd x10, 16(x9)
li x10, 0xdc83e9cddd34a4ae
sd x10, 24(x9)
li x10, 0xec91f5856395da2
sd x10, 32(x9)
li x10, 0xd0c263eda2e4f912
sd x10, 40(x9)
li x10, 0x4737d92a49b80bfd
sd x10, 48(x9)
li x10, 0x42038c12f65518a7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f15, f18, f17
csrrs x13, fflags, x0
li x9, 2415919043
sh x20, 10(x9)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x17, x15, x13
li x2, 2415919033
c.lwsp x15, 4(sp)
fence.i
fmv.w.x f16, x15
csrrs x15, fflags, x0
li x12, 2415919055
fsw f15, 13(x12)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.wu f17, x20, rdn
csrrs x18, fflags, x0
sltu x16, x14, x13
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 11(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x19, x18
fminm.d f14, f14, f15
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x19, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 19
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x10, 2415919056
fsd f20, 11(x10)
csrrs x16, fflags, x0
fnmsub.d f19, f14, f14, f19, dyn
csrrs x17, fflags, x0
li x2, 2415919053
c.swsp x17, 8(sp)
fence.i
c.nop
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x18, x15
fence.i
mulhsu x14, x15, x20
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 9(x10)
fmaxm.d f20, f19, f17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.d f14, f13, f17, rne
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x16, f14, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x17, 1061
mul x13, x14, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x14, x17
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.d f15, f15, f18, f16, rup
csrrs x15, fflags, x0
fence io, irw
divw x17, x18, x17
fmax.s f14, f15, f18
csrrs x17, fflags, x0
fdiv.d f17, f16, f13, rmm
csrrs x18, fflags, x0
fleq.s x20, f13, f18
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x16, f14, f14
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 16(x10)
fence.i
fcvt.lu.s x16, f13, dyn
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x16
fsub.s f15, f20, f20, dyn
csrrs x15, fflags, x0
fcvt.s.lu f13, x14, rmm
csrrs x13, fflags, x0
csrrsi x13, dcsr, 22
fence.i
c.lui x19, 0x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x17
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 9(x9)
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x16, x16
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsub.s f13, f18, f14, rne
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x12, 2415919054
c.sd x13, 16(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2988642573 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 782882860 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x19
fcvt.d.w f20, x17
csrrs x20, fflags, x0
li x9, 2415919050
c.sd x14, 0(x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x20, x20, x20
fmin.d f13, f18, f14
csrrs x18, fflags, x0
fle.s x16, f18, f16
csrrs x15, fflags, x0
fsgnjn.d f18, f15, f19
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, -11
fli.d f15, 1.75
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 15(x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x14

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