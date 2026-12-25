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
li x13, 0x2732edcb22ce8c43
li x14, 0xcdd4863b2ba5fd28
li x15, 0x8989e8375267d4da
li x16, 0x3d322a9f176da343
li x17, 0xfd3c9f5f17264d8a
li x18, 0x926e377a45ee0adc
li x19, 0x2ba838de7cb9aa27
li x20, 0x881790e47de75f2d
li x8, 0x4590c0e8edcf1277
fmv.d.x f13, x8
li x8, 0xc0d5557b7e80e3a8
fmv.d.x f14, x8
li x8, 0x789bb7a869596050
fmv.d.x f15, x8
li x8, 0x2b4bf8f883c87c9c
fmv.d.x f16, x8
li x8, 0xf2b7a48403a9084f
fmv.d.x f17, x8
li x8, 0x408e643d351c543c
fmv.d.x f18, x8
li x8, 0x2adbb6f9d5c87063
fmv.d.x f19, x8
li x8, 0x322604f6a1bcb984
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4aa13ef7e9b75f9c
sd x10, 0(x9)
li x10, 0x22ccbf1b804aba1e
sd x10, 8(x9)
li x10, 0xedd2b369920a2cc8
sd x10, 16(x9)
li x10, 0x211ae3ad0614bae
sd x10, 24(x9)
li x10, 0x959f6c79468447d7
sd x10, 32(x9)
li x10, 0xe540f233744e42a2
sd x10, 40(x9)
li x10, 0x2e59c13d9dc64989
sd x10, 48(x9)
li x10, 0x51950e379b0aa066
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
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fnmadd.s f17, f16, f14, f15, dyn
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x11, 2415919056
flw f16, 15(x11)
csrrs x15, fflags, x0
mul x17, x19, x16
li x8, 2415919044
fld f19, 1(x8)
csrrs x20, fflags, x0
li x11, 2415919044
lb x13, 13(x11)
fnmsub.d f15, f16, f16, f19, rdn
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, dyn
csrrs x20, fflags, x0
fence.i
li x2, 2415919034
c.sdsp x19, 8(sp)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 1(x11)
csrrs x14, fflags, x0
c.srli x15, 12
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f18, f18, f18
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f14, x19, dyn
csrrs x13, fflags, x0
fcvt.l.d x18, f16, rne
csrrs x19, fflags, x0
fcvt.lu.s x13, f14, dyn
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 41
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f13, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x19, f15, f15
csrrs x18, fflags, x0
fsub.d f17, f20, f20, rtz
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x18
fence.i
sltiu x17, x13, 1238
fltq.d x14, f19, f20
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x16, x17, 50
fence.i
mulh x13, x15, x20
fence.i
fminm.d f14, f13, f19
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 0(x10)
li x18, 2841279897526859529
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch0, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -8586350946858438343 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.s f19, f14, f19
csrrs x18, fflags, x0
sltiu x15, x13, -1629
remuw x13, x13, x13
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x17, x19
fminm.d f13, f15, f16
csrrs x18, fflags, x0
fadd.s f17, f19, f15, rup
csrrs x17, fflags, x0
divu x16, x14, x17
addiw x14, x19, -284
fcvt.w.d x14, f17, dyn
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x11)
li x10, 2415919060
c.lw x15, 8(x10)
addiw x15, x13, -746
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x15, x17
mulhsu x15, x15, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x16, f18, f15
csrrs x13, fflags, x0
fence.i
mul x15, x14, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
srli x19, x15, 25
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x19
c.subw x15, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 5
li x18, -1 # SDModel boundary_value: integer boundary operand
addw x19, x18, x19
slliw x20, x19, 20
fli.s f13, 8.0
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x20, x14, 940
c.or x14, x15
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, dyn
csrrs x13, fflags, x0
fround.d f16, f17, rmm
csrrs x18, fflags, x0
c.ebreak
fcvt.lu.d x13, f14, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x13, dcsr, 15
li x2, 2415919057
c.ldsp x19, 16(sp)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x15, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, dyn
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x13, x13
fence.i
fleq.s x17, f19, f13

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