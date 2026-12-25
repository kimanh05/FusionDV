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
li x13, 0xa854952b2513f38c
li x14, 0x6d7dadeaf1f00e0e
li x15, 0x3f137c7af0278b26
li x16, 0x95b22384c28e5ef1
li x17, 0xfe05637abb26cc0
li x18, 0xfb94185f03b3cca
li x19, 0x44fcf87ad8dfcb1c
li x20, 0x8001e6132a5d9e32
li x8, 0x8927c1b68c1637c
fmv.d.x f13, x8
li x8, 0x5316bfe9c1e146e3
fmv.d.x f14, x8
li x8, 0xdf326ced67a042d
fmv.d.x f15, x8
li x8, 0xdb162302a3c8c63e
fmv.d.x f16, x8
li x8, 0x12af3cc450c54ef6
fmv.d.x f17, x8
li x8, 0x322caeb5c41e3019
fmv.d.x f18, x8
li x8, 0x6376f166511cb406
fmv.d.x f19, x8
li x8, 0xa04a0bbe3463ff76
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfe40ee9eba74f457
sd x10, 0(x9)
li x10, 0x79da9cf1066d0bea
sd x10, 8(x9)
li x10, 0x7a9af1ddb642b970
sd x10, 16(x9)
li x10, 0xffb77100ec1ffd3f
sd x10, 24(x9)
li x10, 0xdc7b69cbc99723f5
sd x10, 32(x9)
li x10, 0xcc920cc9b015ae3a
sd x10, 40(x9)
li x10, 0x8710862bc008f9fb
sd x10, 48(x9)
li x10, 0xd6a439e9994974cd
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
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 3(x9)
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rdn
csrrs x17, fflags, x0
li x12, 2415919059
ld x16, 9(x12)
fnmsub.s f15, f16, f16, f19, rtz
csrrs x17, fflags, x0
li x2, 2415919052
c.sdsp x16, 16(sp)
remuw x19, x15, x17
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fli.d f15, 4.0
csrrs x14, fflags, x0
c.li x16, 17
slliw x18, x13, 22
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
sll x20, x17, x15
c.li x18, 7
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 1(x10)
mulhsu x15, x20, x13
fmsub.s f15, f18, f14, f13, rmm
csrrs x14, fflags, x0
mulhsu x14, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x13, x15
addw x17, x16, x13
fnmsub.s f17, f15, f17, f17, dyn
csrrs x13, fflags, x0
c.addi x18, -25
li x13, 1 # SDModel boundary_value: integer boundary operand
and x14, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f15, 0.375
csrrs x18, fflags, x0
c.or x14, x13
sltu x13, x20, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
froundnx.d f13, f17, rne
csrrs x18, fflags, x0
fence.i
fltq.d x17, f18, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.wu f19, x17, rtz
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 36
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 14(x10)
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x19, f13, f17
csrrs x20, fflags, x0
fmax.s f16, f19, f18
csrrs x19, fflags, x0
fnmsub.s f13, f20, f14, f14, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x18
remuw x17, x14, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fmaxm.d f20, f17, f20
csrrs x13, fflags, x0
mulw x18, x20, x16
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 15(x9)
fcvt.d.s f19, f18
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x14
fli.s f17, 0x1.0p-4
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x18, x20
fence.i
fmaxm.d f18, f14, f16
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4257946892 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1075981815 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x13
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fnmsub.d f19, f16, f17, f19, rne
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f20, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 8(x8)
fle.s x16, f20, f13
csrrs x15, fflags, x0
fence.i
flt.d x17, f19, f20
csrrs x17, fflags, x0
csrrsi x20, dpc, 15
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fnmsub.d f20, f18, f19, f14, dyn
csrrs x14, fflags, x0
fleq.s x15, f13, f16
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x14, x20, -785
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f17, x14
csrrs x20, fflags, x0
c.mv x17, x14
sra x13, x16, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x20, fflags, x0
li x15, 1107826644
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x14, dcsr, x15
csrrci x14, instret, 11
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x16
fmsub.d f20, f16, f13, f20, rdn
csrrs x18, fflags, x0
c.addi16sp sp, 16
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x15
sll x15, x14, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn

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