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
li x13, 0xa0f92a9f3f7bfcec
li x14, 0xc890edb80754b2
li x15, 0x8bf5e35a7d47fac2
li x16, 0xbebde04707c0a57f
li x17, 0x4295adba6dc6eea4
li x18, 0x260c0fb46ce6dd1
li x19, 0x38ff4e447714cddf
li x20, 0x37ac0732a8643876
li x8, 0x3b68d13a7ad46548
fmv.d.x f13, x8
li x8, 0xff75235793d030f1
fmv.d.x f14, x8
li x8, 0xaf81e02720037862
fmv.d.x f15, x8
li x8, 0xbf20e85f39c958b2
fmv.d.x f16, x8
li x8, 0x27e95623d96b9505
fmv.d.x f17, x8
li x8, 0xfd2bfb64b8149e05
fmv.d.x f18, x8
li x8, 0x49be09b17dc83112
fmv.d.x f19, x8
li x8, 0x27511f40c3f0d8f5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6f921d0b5b53a04c
sd x10, 0(x9)
li x10, 0xfe326a6b2767dcdd
sd x10, 8(x9)
li x10, 0xa5836f267469e43a
sd x10, 16(x9)
li x10, 0xd9851370a5b04649
sd x10, 24(x9)
li x10, 0xee087e87ae12ebe
sd x10, 32(x9)
li x10, 0x51afe9326a56b537
sd x10, 40(x9)
li x10, 0xe1a06128bbb05928
sd x10, 48(x9)
li x10, 0x29e744cbaf8ea889
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
divu x20, x20, x15
fleq.s x14, f18, f14
csrrs x18, fflags, x0
li x12, 2415919064
sb x17, 16(x12)
fmv.x.w x18, f16
csrrs x13, fflags, x0
fleq.d x14, f20, f14
csrrs x17, fflags, x0
fcvt.l.d x14, f16, rdn
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x2, 2415919072
c.ldsp x15, 8(sp)
mul x15, x16, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x19
fence.i
fence.i
fclass.s x14, f15
csrrs x15, fflags, x0
fmv.w.x f13, x18
csrrs x13, fflags, x0
c.xor x13, x14
c.mv x18, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x18
subw x14, x18, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x18, fflags, x0
slti x18, x13, -1095
fcvt.s.d f14, f15, dyn
csrrs x19, fflags, x0
li x8, 2415919033
c.sd x13, 16(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x15, fflags, x0
fsub.d f13, f19, f13, rdn
csrrs x20, fflags, x0
c.sub x14, x15
li x2, 2415919051
c.sdsp x15, 8(sp)
lui x13, 671744
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 15(x8)
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919063
sh x14, 10(x8)
slliw x19, x17, 21
li x12, 2415919043
c.ld x14, 0(x12)
li x20, 1
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x19, frm, x20
mulhu x17, x14, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fcvt.lu.s x20, f16, rdn
csrrs x19, fflags, x0
feq.d x13, f16, f16
csrrs x15, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 1
c.li x17, -10
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x17, x13
froundnx.s f20, f17, rmm
csrrs x18, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 15(x8)
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -805563176482020313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7240259606558192993 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3361151743 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x16
fcvt.d.w f14, x15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1140857044
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x14, dcsr, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x13
c.slli x18, 13
fminm.s f13, f20, f20
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x16
fli.s f17, 0.4375
csrrs x16, fflags, x0
fmaxm.d f14, f20, f20
csrrs x18, fflags, x0
flt.d x13, f15, f17
csrrs x16, fflags, x0
c.ebreak
fleq.d x13, f17, f14
csrrs x17, fflags, x0
fcvt.s.wu f13, x20, rmm
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x13, x15, 887
flt.d x19, f13, f17
csrrs x18, fflags, x0
fence.i
sraw x16, x15, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, dyn
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x15, fflags, x0
fltq.d x16, f14, f13
csrrs x15, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 6(x12)
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x20, 1137
fence.i
fmul.s f13, f18, f18, dyn
csrrs x20, fflags, x0
fence.i
remw x18, x18, x18
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 597517123 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1790372584 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x20, x20, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 14
fdiv.s f13, f13, f19, rne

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