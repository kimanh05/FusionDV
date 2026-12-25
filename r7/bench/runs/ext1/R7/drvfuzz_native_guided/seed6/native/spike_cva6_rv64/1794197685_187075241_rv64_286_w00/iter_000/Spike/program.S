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
li x13, 0xced7cb9fa90811a5
li x14, 0x8fdfa519b08ec50e
li x15, 0x48414b59b849592c
li x16, 0xe42ee375d596337f
li x17, 0xb88fef6ae2b71c4f
li x18, 0x598e3fc4d81d308c
li x19, 0x9eccee41ac0a9e25
li x20, 0xf9712303d4984b6f
li x8, 0x92f03e9b0aa948e4
fmv.d.x f13, x8
li x8, 0xcf483c8f6ad15607
fmv.d.x f14, x8
li x8, 0x9ecc4ccac41c2428
fmv.d.x f15, x8
li x8, 0xc3dc1e74196056ed
fmv.d.x f16, x8
li x8, 0xc10c3b8604c7d1d8
fmv.d.x f17, x8
li x8, 0xebedf18641d5b021
fmv.d.x f18, x8
li x8, 0xb6be8afd7d775989
fmv.d.x f19, x8
li x8, 0x8c589c743d4cbad4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x88a2b1f8eba689fb
sd x10, 0(x9)
li x10, 0x3bb80c90e182a953
sd x10, 8(x9)
li x10, 0x65e0a448e425e7e0
sd x10, 16(x9)
li x10, 0x18d572071d19dfc2
sd x10, 24(x9)
li x10, 0x1c567cc41fa246da
sd x10, 32(x9)
li x10, 0x23d72acb6e68a486
sd x10, 40(x9)
li x10, 0x941d2d255bc41d72
sd x10, 48(x9)
li x10, 0xb523463c3d05c7e0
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
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x10)
fltq.s x17, f14, f18
csrrs x15, fflags, x0
c.subw x14, x15
fence.i
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 2(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 31
li x18, 2254316494233343672
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrw x16, dpc, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x14, fflags, x0
srliw x13, x19, 6
fence.i
fnmsub.d f17, f16, f16, f13, rtz
csrrs x13, fflags, x0
lui x13, 548864
addw x17, x20, x16
li x11, 2415919068
lh x20, 6(x11)
remu x19, x20, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x14, 48
fminm.s f15, f15, f14
csrrs x19, fflags, x0
remuw x16, x14, x13
fmax.s f18, f19, f14
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x20, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f20, f15, f18, rmm
csrrs x18, fflags, x0
fence.i
fence.i
c.subw x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x16, x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x13, 557056
c.slli x15, 60
li x10, 2415919061
fsd f15, 5(x10)
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, dyn
csrrs x19, fflags, x0
fence.i
fsqrt.d f20, f20, dyn
csrrs x17, fflags, x0
divuw x13, x20, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x13, x14
csrrsi x19, time, 11
fli.s f18, 1.25
csrrs x13, fflags, x0
fleq.d x13, f13, f19
csrrs x17, fflags, x0
mulhu x17, x17, x15
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 2(x12)
csrrs x19, fflags, x0
li x8, 2415919050
sb x14, 0(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x14, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f16, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f14, f14, f13, f13, rtz
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
c.li x18, -17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.d.x f18, x13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x15, fflags, x0
fence.i
divw x16, x16, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x20
remw x15, x15, x20
li x10, 2415919034
fsd f14, 9(x10)
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rtz
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x17, x15, 0
fadd.d f18, f16, f19, dyn
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 27
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
srl x18, x16, x17
li x11, 2415919053
lwu x16, 15(x11)
c.slli x17, 27
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x20, x20
fmv.x.d x16, f14
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x15, x14
rem x14, x20, x17
fence.i
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919059
c.sdsp x13, 16(sp)
c.sub x15, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
c.sub x15, x14
fsqrt.s f15, f13, rtz
csrrs x16, fflags, x0
li x17, -1061696465451735458
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x17, instret, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.l f18, x19, dyn
csrrs x18, fflags, x0
li x9, 2415919069
ld x16, 14(x9)
li x14, 1141054096
csrrs x16, dcsr, x14
fsqrt.d f18, f16, rmm
csrrs x17, fflags, x0
li x2, 2415919046
c.lwsp x15, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f14, f16, f18, f13, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0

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