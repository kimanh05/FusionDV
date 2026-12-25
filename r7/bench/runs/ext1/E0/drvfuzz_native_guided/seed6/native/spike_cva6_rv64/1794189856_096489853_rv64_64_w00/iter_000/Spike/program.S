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
li x13, 0x8ad1b28691433c95
li x14, 0x5ec1188e4907a7e8
li x15, 0x8e565f73cc6a4dcb
li x16, 0xb15334e9167c4ef7
li x17, 0x8f832de0380c0e52
li x18, 0xcea4377244aeec49
li x19, 0xfe734334d3991a1c
li x20, 0x7d5baa5d209f05f
li x8, 0xd9eedf83e114ffc
fmv.d.x f13, x8
li x8, 0xa496386d445df322
fmv.d.x f14, x8
li x8, 0x5cc19597066a738e
fmv.d.x f15, x8
li x8, 0x9f347487dd0aa6a1
fmv.d.x f16, x8
li x8, 0xbb346980fa04df94
fmv.d.x f17, x8
li x8, 0x948d6b11775c6aa2
fmv.d.x f18, x8
li x8, 0xcd0b5ec89ed76514
fmv.d.x f19, x8
li x8, 0x494571242a20169b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x543bab3ab5a512c0
sd x10, 0(x9)
li x10, 0xf17895e3d020baa6
sd x10, 8(x9)
li x10, 0x634dde8db6e30e98
sd x10, 16(x9)
li x10, 0xe0acadcfe761e198
sd x10, 24(x9)
li x10, 0x3e8efc078613bbbd
sd x10, 32(x9)
li x10, 0xc84cd215ac53efc2
sd x10, 40(x9)
li x10, 0x2e6a8108a36e1415
sd x10, 48(x9)
li x10, 0xc4dc3638d76bf2c7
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 973773493 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2247477904 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fli.s f17, 0x1.0p-15
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 15(x12)
csrrs x17, fflags, x0
fence.i
and x18, x17, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x19
c.lui x13, 0xfffff
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919034
sw x13, 13(x12)
fsgnj.d f13, f17, f17
csrrs x17, fflags, x0
li x12, 2415919062
c.lw x14, 4(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 3
li x10, 2415919040
fld f19, 11(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x20, f16, f17
csrrs x16, fflags, x0
divw x13, x14, x17
lui x14, 598016
sra x17, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
addw x15, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f19, f13, f13, f19, rtz
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
fcvt.d.w f13, x14
csrrs x20, fflags, x0
slliw x19, x19, 20
c.andi x15, 9
or x13, x16, x18
fmax.d f20, f20, f14
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x20, x13, x17
fmaxm.s f15, f19, f15
csrrs x19, fflags, x0
fence.i
fdiv.d f18, f18, f19, rtz
csrrs x15, fflags, x0
li x10, 2415919043
c.lw x15, 4(x10)
csrrwi x13, mtval, 28
c.xor x14, x13
fclass.s x16, f14
csrrs x16, fflags, x0
c.addw x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f20, 0.625
csrrs x18, fflags, x0
flt.d x19, f19, f17
csrrs x19, fflags, x0
fclass.s x20, f17
csrrs x14, fflags, x0
c.nop
mulhu x17, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x20, x13, x15
li x16, -5254886518954674709
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, cycle, x16
div x18, x19, x19
sllw x13, x18, x20
fcvt.wu.s x18, f17, rup
csrrs x17, fflags, x0
fcvt.d.l f14, x17, rmm
csrrs x19, fflags, x0
fmaxm.s f19, f18, f18
csrrs x13, fflags, x0
fence.i
c.sub x15, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, rdn
csrrs x17, fflags, x0
fcvt.s.lu f19, x16, dyn
csrrs x13, fflags, x0
fdiv.d f14, f17, f17, dyn
csrrs x18, fflags, x0
c.li x19, -31
fence.i
fence.i
fence.i
fcvt.d.lu f13, x17, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x20, x18, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f15, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f16, x13, rdn
csrrs x13, fflags, x0
li x14, 7766635148436815228
csrrs x16, instret, x14
fence.tso
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmadd.s f17, f20, f19, f15, dyn
csrrs x14, fflags, x0
divu x18, x17, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f17, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x18, f19, f15
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
andi x15, x19, 434
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7403614795753227911 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 5300612451314998276 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x17, f15, rup
csrrs x17, fflags, x0
c.nop
sra x20, x19, x14
c.addiw x19, -1
c.andi x15, -8
li x8, 2415919069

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