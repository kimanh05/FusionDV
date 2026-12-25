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
li x13, 0x22ce6a54e72ab4f
li x14, 0xcb4d678aa06285a7
li x15, 0x76e3e0fe6d33aaa4
li x16, 0x532859e6d6bdfbf2
li x17, 0xef091ded48d551d4
li x18, 0x39f7393f85f2d999
li x19, 0x2737e09111d3144e
li x20, 0x9b9cd56a994b20af
li x8, 0xdedce3e2724f0227
fmv.d.x f13, x8
li x8, 0x2162d31d2aa21260
fmv.d.x f14, x8
li x8, 0x1a2fd4658dbe0f68
fmv.d.x f15, x8
li x8, 0x721e3b1ac107197
fmv.d.x f16, x8
li x8, 0x2143ff21d00f8b38
fmv.d.x f17, x8
li x8, 0x38d71d581a133740
fmv.d.x f18, x8
li x8, 0xc01aad85627b2446
fmv.d.x f19, x8
li x8, 0xdf877ed0bbab53fe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa3611757ea31ece5
sd x10, 0(x9)
li x10, 0x3f0143b3bbdef0df
sd x10, 8(x9)
li x10, 0x8d5a73787aa85004
sd x10, 16(x9)
li x10, 0x20f4f04fb712f5f2
sd x10, 24(x9)
li x10, 0xc1eeee0626df6d7d
sd x10, 32(x9)
li x10, 0xbaa09af255d947b
sd x10, 40(x9)
li x10, 0x8c2d4b1053e957b8
sd x10, 48(x9)
li x10, 0x120a397602d85458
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
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x13, x17
li x9, 2415919045
c.ld x15, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x19, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x15, f13, f13
csrrs x14, fflags, x0
fence.i
li x2, 2415919035
c.lwsp x19, 12(sp)
fmadd.s f20, f20, f16, f19, rne
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f18, f13, f17, f17, rmm
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
fence o, iw
li x2, 2415919042
c.sdsp x15, 16(sp)
mulhu x13, x20, x13
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 11(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x8)
fence ior, io
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, -1769
fsub.s f15, f16, f15, rmm
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x17, x19, x18
li x17, 30
csrrw x16, mcause, x17
fsqrt.s f17, f13, rdn
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x19
fmin.d f18, f15, f18
csrrs x20, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.s f20, f14, f18, f14, rne
csrrs x20, fflags, x0
fli.s f13, 2.0
csrrs x13, fflags, x0
li x10, 2415919049
c.lw x13, 0(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, rne
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f14, f15, f15
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, -544
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
rem x18, x13, x17
fleq.d x16, f18, f18
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x17
fence.i
fadd.d f17, f14, f20, rtz
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x19, x20, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x14, x13
li x8, 2415919032
c.lw x14, 12(x8)
c.li x16, 18
divw x13, x19, x16
fence.i
fence.i
fence.i
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x18, x20
fsgnj.d f16, f15, f13
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
c.mv x14, x20
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 16(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rdn
csrrs x18, fflags, x0
li x12, 2415919070
c.sd x13, 8(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f19, f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919041
fld f17, 2(x8)
csrrs x17, fflags, x0
fmaxm.s f14, f15, f20
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, rmm
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
xor x16, x16, x20
fence.i
fcvt.s.lu f14, x17, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7573583813356250415 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4647241989783573304 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919053
c.lwsp x17, 8(sp)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x15, x16, x20
fence.i
c.lui x15, 0xffff2
li x10, 2415919057
c.lw x14, 4(x10)
fence.i
fmv.w.x f17, x20
csrrs x18, fflags, x0
c.addi16sp sp, 16
mulw x14, x20, x20
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 10(x12)
csrrs x18, fflags, x0
fnmsub.s f17, f17, f16, f19, dyn
csrrs x18, fflags, x0
slliw x18, x16, 26
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 25
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x20, x14
fli.d f17, 0x1.0p-4
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, rdn
csrrs x17, fflags, x0
li x11, 2415919071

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