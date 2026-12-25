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
li x13, 0xcb14e196152aec7
li x14, 0xdbbbc51139f3b16c
li x15, 0xcd756b24523d6146
li x16, 0x58bc731319a191c3
li x17, 0x1d2e21f27219b2ee
li x18, 0x3b75c79b99a28b5b
li x19, 0xa0059405100fdef4
li x20, 0xb46d5ff3ecff3652
li x8, 0x76cedfdd06c17ffa
fmv.d.x f13, x8
li x8, 0xeabefc097e0e81ee
fmv.d.x f14, x8
li x8, 0x6ba5c8bd45b788af
fmv.d.x f15, x8
li x8, 0xa60c60b60b863703
fmv.d.x f16, x8
li x8, 0xe7953c68a676e8d3
fmv.d.x f17, x8
li x8, 0xb5f54bfb3a3034c7
fmv.d.x f18, x8
li x8, 0xbbba69eeefca5ef2
fmv.d.x f19, x8
li x8, 0xdc9f62f0da25a0ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa2080ceaa996279b
sd x10, 0(x9)
li x10, 0x42732ca855c99dbb
sd x10, 8(x9)
li x10, 0x9c117dacdcb98800
sd x10, 16(x9)
li x10, 0x148ae41b6837571a
sd x10, 24(x9)
li x10, 0x40a29243db28c3b0
sd x10, 32(x9)
li x10, 0xe283b786b2b9f434
sd x10, 40(x9)
li x10, 0xaa3f9e339d70b2c3
sd x10, 48(x9)
li x10, 0x9518af0dcefe4ac2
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
mulhsu x19, x13, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 30
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
c.lui x17, 0x14
divu x19, x18, x20
fmin.s f13, f15, f13
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
fmaxm.s f18, f15, f14
csrrs x18, fflags, x0
c.add x17, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, rmm
csrrs x15, fflags, x0
c.addw x14, x14
fence.i
mulhsu x17, x13, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
and x18, x13, x19
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x16
fence.i
c.andi x14, 30
c.lui x15, 0xffff6
fence.tso
c.addi x20, 1
fcvt.s.lu f13, x13, rup
csrrs x20, fflags, x0
flt.d x18, f15, f15
csrrs x13, fflags, x0
c.sub x15, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f13, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x15, x15, x17
li x10, 2415919035
sw x20, 15(x10)
fcvt.s.w f20, x18, dyn
csrrs x19, fflags, x0
fence.i
c.add x18, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 30
fnmadd.s f19, f18, f18, f15, rne
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f14, f17, f18, rmm
csrrs x20, fflags, x0
fle.d x15, f20, f18
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x14, x15, 624
fcvt.s.w f14, x17, rdn
csrrs x18, fflags, x0
c.srai x14, 23
li x8, 2415919039
lbu x13, 5(x8)
remu x20, x19, x13
c.nop
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x14, x15
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3038553124187712468 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 610022496247106186 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x17, 0x13
fence.i
fence.i
csrrwi x18, dscratch0, 14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x17, fflags, x0
fli.d f17, 2.0
csrrs x17, fflags, x0
fcvt.s.wu f18, x14, rne
csrrs x18, fflags, x0
fsqrt.s f13, f16, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x18
c.and x13, x15
addw x18, x18, x20
sltu x14, x14, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 28
fcvt.d.w f15, x20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919055
c.sd x14, 8(x10)
subw x19, x13, x13
fcvt.w.s x14, f14, rtz
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
fmul.d f15, f18, f19, dyn
csrrs x20, fflags, x0
divuw x15, x15, x16
fli.d f20, min
csrrs x18, fflags, x0
mulh x13, x20, x18
fmin.s f15, f19, f17
csrrs x15, fflags, x0
fsgnjx.d f18, f20, f16
csrrs x17, fflags, x0
fence.i
mulhu x18, x13, x20
fli.s f13, 8.0
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x16, -513
xori x14, x15, -131
csrrci x18, time, 13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x14, x17, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x16
fsub.d f14, f14, f13, dyn
csrrs x16, fflags, x0
c.srai x14, 35
fcvt.d.s f13, f16
csrrs x19, fflags, x0
li x9, 2415919049
fsd f17, 12(x9)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, dyn
csrrs x20, fflags, x0
fmul.s f19, f19, f13, rdn
csrrs x13, fflags, x0
lui x20, 831488
divu x20, x17, x15
mulhsu x18, x17, x16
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