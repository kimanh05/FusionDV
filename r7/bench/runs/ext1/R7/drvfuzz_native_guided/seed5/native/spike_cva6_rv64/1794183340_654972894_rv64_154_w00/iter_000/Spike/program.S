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
li x13, 0xc588011a2a5f8702
li x14, 0x91bd599ddd2c7d84
li x15, 0x4eed33a7b2628c63
li x16, 0x73acc82ca76ce0ea
li x17, 0x31292d0147afd1f7
li x18, 0x61f878b5fbf39206
li x19, 0x68449d2bbda0c2e1
li x20, 0x8ccc7f4024774b76
li x8, 0xfd033e9ef93c24c5
fmv.d.x f13, x8
li x8, 0x11a1ef6e55164644
fmv.d.x f14, x8
li x8, 0x2ca69c9b877d90bf
fmv.d.x f15, x8
li x8, 0x92e340f303c6afb7
fmv.d.x f16, x8
li x8, 0xdde867b12ab9c2b2
fmv.d.x f17, x8
li x8, 0xbf391b18bea03fc1
fmv.d.x f18, x8
li x8, 0x2c81162f18222792
fmv.d.x f19, x8
li x8, 0xca8a8ae1afc1849
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8b331be21837d99e
sd x10, 0(x9)
li x10, 0xa0e1ea57b7b130c5
sd x10, 8(x9)
li x10, 0xbfa4e9b1fe0d711d
sd x10, 16(x9)
li x10, 0xf771eff1cceb93cd
sd x10, 24(x9)
li x10, 0x5c809b4663019104
sd x10, 32(x9)
li x10, 0xbb782b366916ade6
sd x10, 40(x9)
li x10, 0x9aa39543f0cc2feb
sd x10, 48(x9)
li x10, 0x9990220e28da94c7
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
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
srli x20, x16, 34
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x8)
li x12, 2415919071
lhu x13, 16(x12)
srliw x16, x16, 12
c.ebreak
fence.tso
fround.s f14, f14, rdn
csrrs x18, fflags, x0
mulhsu x18, x20, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x13, x18
fmax.d f16, f15, f13
csrrs x20, fflags, x0
fmul.s f14, f16, f16, dyn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 25
fnmadd.d f13, f17, f15, f18, rdn
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x19, -1775
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x12)
li x15, -4837392094358720199
csrrs x20, mscratch, x15
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, 1847
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x19, x15
li x11, 2415919070
ld x19, 9(x11)
mul x18, x20, x13
remuw x15, x18, x13
fmv.d.x f16, x19
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 1593
fnmadd.s f16, f19, f16, f20, dyn
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 42
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 16
fdiv.s f13, f13, f14, dyn
csrrs x20, fflags, x0
fdiv.d f15, f14, f17, rdn
csrrs x16, fflags, x0
fclass.s x20, f19
csrrs x20, fflags, x0
fence.i
fmul.s f13, f14, f18, rmm
csrrs x16, fflags, x0
sra x15, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 13(x8)
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 13(x10)
csrrs x17, fflags, x0
csrrci x20, dcsr, 18
li x11, 2415919046
c.lw x15, 16(x11)
fadd.s f14, f20, f20, rne
csrrs x17, fflags, x0
fcvt.s.wu f15, x19, dyn
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x20
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x13
div x13, x16, x17
remw x14, x15, x13
addw x13, x15, x18
c.sub x15, x14
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x19
li x2, 2415919057
c.sdsp x16, 0(sp)
c.addi x13, -30
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
fence.i
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 7(x12)
csrrs x13, fflags, x0
fsub.s f18, f18, f15, rtz
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919070
lw x14, 15(x8)
rem x20, x13, x13
fmv.x.d x18, f15
csrrs x15, fflags, x0
fmul.d f14, f16, f16, rne
csrrs x13, fflags, x0
csrrci x19, dpc, 26
addw x18, x17, x15
fmadd.s f14, f18, f14, f13, rtz
csrrs x20, fflags, x0
fsgnjx.s f20, f19, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mul x14, x15, x14
csrrsi x14, mtval, 20
fsgnj.s f19, f19, f20
csrrs x14, fflags, x0
c.li x19, -24
li x15, 146
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x18, fcsr, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x14
fsgnjx.s f17, f19, f18
csrrs x20, fflags, x0
fence.i
li x17, 1989508406967803391
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x19, instret, x17
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x16
c.ebreak
li x9, 2415919063
fsw f20, 6(x9)
csrrs x14, fflags, x0
mulw x15, x18, x14
fnmadd.d f15, f15, f17, f19, rmm
csrrs x14, fflags, x0
li x8, 2415919071
lhu x20, 14(x8)
fsub.d f16, f19, f15, rdn
csrrs x14, fflags, x0
fli.d f15, 128.0
csrrs x13, fflags, x0
sll x15, x19, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 5286482779182325999 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5048640273231867365 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f14, 128.0
csrrs x17, fflags, x0
fmin.d f17, f18, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, rdn # Post data-sensitive cleanup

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