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
li x13, 0xe6130abac6908d81
li x14, 0xe761d36f170f90a7
li x15, 0x818201a753c828fa
li x16, 0x4d24e279eac2d102
li x17, 0xc75e9ea035149933
li x18, 0x1763539b2378c377
li x19, 0xb36824835962f834
li x20, 0x7064b6d0c26d1965
li x8, 0x20599a9c3fb068b6
fmv.d.x f13, x8
li x8, 0x9d163e869ca30ed
fmv.d.x f14, x8
li x8, 0xbb32a9daa894ad82
fmv.d.x f15, x8
li x8, 0x7ceac60f1c59d095
fmv.d.x f16, x8
li x8, 0xbe45daa0d524d77b
fmv.d.x f17, x8
li x8, 0x589a6a192f5e7502
fmv.d.x f18, x8
li x8, 0xafdc9167310b96a3
fmv.d.x f19, x8
li x8, 0xdc75d9b4d973b49
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4040e3f90b7d3498
sd x10, 0(x9)
li x10, 0x651490327a039a70
sd x10, 8(x9)
li x10, 0x40dd986034c51792
sd x10, 16(x9)
li x10, 0x857c62c26a799930
sd x10, 24(x9)
li x10, 0x8d42fccece59d8aa
sd x10, 32(x9)
li x10, 0xbdcfa2a5ea5ca4ce
sd x10, 40(x9)
li x10, 0x4b6b110cea4948d3
sd x10, 48(x9)
li x10, 0x6e475e1c1e8f6d0d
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
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
fnmsub.d f19, f18, f19, f19, rup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x13, x18, x13
c.lui x17, 0x17
li x17, 6287388985280458830
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sllw x16, x18, x15
c.sub x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x13, x18
li x11, 2415919048
fsw f14, 10(x11)
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x18, x16
fsgnjx.d f14, f18, f14
csrrs x20, fflags, x0
csrrwi x16, mtval, 1
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x13, x15, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x18, x14, 1555
li x2, 2415919034
c.lwsp x18, 12(sp)
c.li x17, 20
li x13, 0 # SDModel boundary_value: integer boundary operand
sub x16, x13, x13
fsgnj.d f14, f18, f18
csrrs x20, fflags, x0
fcvt.d.w f14, x20
csrrs x16, fflags, x0
fmaxm.s f17, f15, f13
csrrs x16, fflags, x0
fsub.s f16, f20, f13, dyn
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
divu x14, x15, x17
fcvt.s.wu f18, x16, rne
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x19, -544
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x14, x18
fmsub.d f13, f19, f13, f17, dyn
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f13, f16, f13, f17, rtz
csrrs x16, fflags, x0
fli.d f13, 0.25
csrrs x14, fflags, x0
fence.i
li x19, -5419737432308974745
csrrc x14, time, x19
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 200469095 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 350804716 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f18, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
or x18, x13, x14
li x18, 8500308775658048422
csrrc x16, cycle, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
srli x17, x13, 22
fmv.x.d x15, f15
csrrs x17, fflags, x0
c.xor x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f13, x13, dyn
csrrs x20, fflags, x0
li x2, 2415919060
c.sdsp x17, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1664132895051671103
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch0, x13
srlw x20, x15, x20
li x8, 2415919041
lbu x19, 6(x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, rdn
csrrs x20, fflags, x0
sub x18, x17, x16
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 9(x11)
fnmsub.d f13, f17, f14, f19, rtz
csrrs x17, fflags, x0
csrrci x15, fcsr, 13
fcvt.l.d x15, f16, rdn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x14
fsgnjn.d f17, f18, f18
csrrs x15, fflags, x0
fmin.s f19, f18, f17
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slt x15, x20, x19
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x19, x14
xor x17, x20, x19
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x13, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x16
fcvt.s.wu f15, x13, rdn
csrrs x20, fflags, x0
mulh x17, x13, x15
fleq.s x17, f14, f13
csrrs x13, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, dyn
csrrs x16, fflags, x0
fleq.s x17, f16, f17
csrrs x15, fflags, x0
fli.s f20, 1.0
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x15
mulh x16, x19, x15
fltq.d x17, f15, f15
csrrs x19, fflags, x0
c.addi16sp sp, 16
remu x20, x18, x18
c.srai x13, 6
c.xor x13, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup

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