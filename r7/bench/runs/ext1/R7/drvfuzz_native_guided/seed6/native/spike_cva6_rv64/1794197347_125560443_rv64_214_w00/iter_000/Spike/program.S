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
li x13, 0x27eaf02961f62cd4
li x14, 0xbfec43581a41c7e7
li x15, 0x12c582d9ef3339fe
li x16, 0x2292f12bdb291004
li x17, 0x1932b2400449ee6
li x18, 0xc320de64248ce33a
li x19, 0xe8658ade9fec4bc7
li x20, 0x27a9000349998b6c
li x8, 0xb8cbfef1feea658d
fmv.d.x f13, x8
li x8, 0xdd9cb56975b017c6
fmv.d.x f14, x8
li x8, 0x9debb07d1362fa59
fmv.d.x f15, x8
li x8, 0x482e3f3d37b715
fmv.d.x f16, x8
li x8, 0x90b6e719e7f73ab5
fmv.d.x f17, x8
li x8, 0x8c4d59a37b49d32e
fmv.d.x f18, x8
li x8, 0xd7c3088b68b3ca28
fmv.d.x f19, x8
li x8, 0x140664f27d4a7990
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x934a3fc06e4048e0
sd x10, 0(x9)
li x10, 0x98f10a1e54140bb6
sd x10, 8(x9)
li x10, 0xd7545ba84023071a
sd x10, 16(x9)
li x10, 0x1f897c03bd0b0502
sd x10, 24(x9)
li x10, 0x95256231db183e83
sd x10, 32(x9)
li x10, 0xa2feac728d87a494
sd x10, 40(x9)
li x10, 0xb8f8d31eb33a2c0b
sd x10, 48(x9)
li x10, 0x38f2ce79fd023549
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
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x16, fflags, x0
fcvt.lu.s x13, f14, rup
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x15, x20
fminm.d f14, f17, f18
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x20, 215
csrrci x17, dscratch0, 20
c.srai x15, 52
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x20, -1698
div x19, x13, x19
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 12(x12)
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x15, x13, x16
mulw x18, x13, x19
fmul.s f18, f14, f13, rmm
csrrs x16, fflags, x0
fclass.d x16, f14
csrrs x16, fflags, x0
fmaxm.s f20, f13, f17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x18
fcvt.wu.s x20, f13, dyn
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919070
lwu x20, 16(x11)
fence.i
remu x14, x14, x16
srai x14, x20, 43
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 2(x11)
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x18
csrrsi x15, frm, 20
addiw x20, x19, -1451
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919039
fld f16, 14(x8)
csrrs x14, fflags, x0
fcvt.d.s f15, f18
csrrs x14, fflags, x0
slliw x15, x17, 24
fsgnj.s f13, f20, f20
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, rtz
csrrs x16, fflags, x0
fcvt.s.w f13, x19, rtz
csrrs x16, fflags, x0
c.addiw x13, -19
fence.i
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x16, x14
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x15
fcvt.d.w f14, x14
csrrs x18, fflags, x0
remuw x14, x16, x15
fnmadd.s f14, f16, f13, f18, dyn
csrrs x19, fflags, x0
fmsub.d f13, f15, f14, f15, rdn
csrrs x13, fflags, x0
fmadd.d f20, f13, f20, f17, dyn
csrrs x13, fflags, x0
fli.s f17, 8.0
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fltq.d x17, f15, f13
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 22
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
c.or x15, x14
fmin.d f13, f18, f18
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f16, 0.25
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3053398431 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 213343232 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f13, f14, f14
csrrs x13, fflags, x0
fence.i
fminm.s f13, f19, f19
csrrs x14, fflags, x0
sub x19, x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x13
li x9, 2415919032
fsw f16, 6(x9)
csrrs x14, fflags, x0
fence.i
mulhu x18, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x19, x18, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 35
fmv.x.d x17, f16
csrrs x14, fflags, x0
li x9, 2415919069
fld f19, 9(x9)
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x17, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x18, -31
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fnmadd.s f20, f15, f15, f14, rmm
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x20
froundnx.s f17, f16, dyn
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 16(x8)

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