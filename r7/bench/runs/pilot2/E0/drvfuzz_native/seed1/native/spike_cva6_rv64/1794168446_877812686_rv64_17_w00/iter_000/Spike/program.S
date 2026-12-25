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
li x13, 0x56cfaa486a6d1ddd
li x14, 0x1f45340f73676f58
li x15, 0x774633f7301ff7f
li x16, 0xfd68721719c664c9
li x17, 0xed0077d1b8cf3198
li x18, 0x7abc1266e59242eb
li x19, 0x13be1a96cd10b287
li x20, 0xab5defb66bd03985
li x8, 0x1f6b29ad86ce6d02
fmv.d.x f13, x8
li x8, 0x1299b4fc3477fbef
fmv.d.x f14, x8
li x8, 0xd13e577e4477cfa9
fmv.d.x f15, x8
li x8, 0x79fba2d9ef915104
fmv.d.x f16, x8
li x8, 0xeac4a162cdd0cdfa
fmv.d.x f17, x8
li x8, 0x54d26b7679415f01
fmv.d.x f18, x8
li x8, 0xce4349c06e96166d
fmv.d.x f19, x8
li x8, 0x8b13867c3254e11e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa8208c2fb7f5df2a
sd x10, 0(x9)
li x10, 0x10beef9551030902
sd x10, 8(x9)
li x10, 0xc8abc32420bf0ee8
sd x10, 16(x9)
li x10, 0xc4e6089712d89834
sd x10, 24(x9)
li x10, 0xf6269c003fd02bdd
sd x10, 32(x9)
li x10, 0xa58627bcb33d9e89
sd x10, 40(x9)
li x10, 0x3995888074f2fcc7
sd x10, 48(x9)
li x10, 0x3ed1c63d7b2e3180
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919046
fsw f18, 5(x10)
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
csrrsi x18, mscratch, 14
fmv.x.w x13, f17
csrrs x19, fflags, x0
fence.i
li x2, 2415919064
c.swsp x14, 8(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x20, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
slliw x20, x13, 3
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
divw x15, x19, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 20
fence.i
li x12, 2415919064
lb x19, 7(x12)
fcvt.d.wu f19, x20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x14, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi x17, 8
fmin.s f16, f13, f18
csrrs x18, fflags, x0
fence.i
c.addiw x14, -15
fence.i
flt.d x20, f13, f20
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x17, x17
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x17, x14
froundnx.d f13, f18, dyn
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 58
fleq.d x19, f20, f17
csrrs x14, fflags, x0
fcvt.l.s x16, f20, dyn
csrrs x13, fflags, x0
fence.i
sub x18, x13, x16
li x11, 2415919052
fld f14, 5(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.lu f19, x17, dyn
csrrs x14, fflags, x0
li x10, 2415919039
lh x17, 12(x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x15, 8
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f18, f15, f19, f13, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rdn
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x15, x13
li x12, 2415919045
fsd f17, 9(x12)
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x16
froundnx.s f13, f18, rmm
csrrs x18, fflags, x0
mulw x20, x20, x16
remu x17, x13, x18
srli x19, x17, 56
li x13, 0 # SDModel boundary_value: integer boundary operand
add x16, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -5688143565642857785
csrrc x17, cycle, x13
c.srli x15, 31
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x13
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 1(x8)
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x13, 0xfffee
fence.i
fleq.s x17, f15, f18
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f18, x14
csrrs x13, fflags, x0
fcvt.w.d x20, f20, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x13, x15, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 55
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, -10
fcvt.s.lu f14, x14, rmm
csrrs x16, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 3(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919069
sh x14, 15(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919047
c.lw x13, 4(x10)
sraiw x13, x15, 14
fence.i
c.andi x13, 23
mulw x17, x13, x13
fmax.s f18, f15, f16
csrrs x13, fflags, x0
fcvt.d.lu f16, x13, dyn
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x20, x20, 857
sll x15, x15, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
andi x18, x15, -1134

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