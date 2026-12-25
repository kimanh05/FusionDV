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
li x13, 0xb8562c8645863a20
li x14, 0x4bff551450cc0d16
li x15, 0x86e971b44780ee81
li x16, 0x2782b1bc9e70c61e
li x17, 0x627e319c74121ccd
li x18, 0x6fe65d1c302340c5
li x19, 0x579b14422d71a495
li x20, 0x655376c3a594937c
li x8, 0xeb4bb8690cb72806
fmv.d.x f13, x8
li x8, 0x2f2494cd10f045df
fmv.d.x f14, x8
li x8, 0xc53951d714f4f454
fmv.d.x f15, x8
li x8, 0x54641bed11140335
fmv.d.x f16, x8
li x8, 0xfd4a80b9eace8958
fmv.d.x f17, x8
li x8, 0xf5125fffa239e244
fmv.d.x f18, x8
li x8, 0x9435cfb55391a579
fmv.d.x f19, x8
li x8, 0xa0e49ee0ff38af96
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1ed3632b1c3351d0
sd x10, 0(x9)
li x10, 0xc70363bf1af53fb
sd x10, 8(x9)
li x10, 0x7f440bd20739d964
sd x10, 16(x9)
li x10, 0xb7e8b5722c733680
sd x10, 24(x9)
li x10, 0xd3b12fa5590058dd
sd x10, 32(x9)
li x10, 0xa34fb8db8e89c344
sd x10, 40(x9)
li x10, 0xa855d5117911aa49
sd x10, 48(x9)
li x10, 0xd82971e0b835216d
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
fence.i
fminm.s f17, f13, f18
csrrs x16, fflags, x0
divw x16, x13, x15
fltq.d x13, f19, f18
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, -17
feq.s x19, f20, f20
csrrs x13, fflags, x0
li x11, 2415919062
lbu x18, 12(x11)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
csrrwi x13, mcause, 30
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rtz
csrrs x13, fflags, x0
li x8, 2415919045
fld f13, 8(x8)
csrrs x16, fflags, x0
addw x13, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 2
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 13(x12)
csrrs x17, fflags, x0
li x13, 25
csrrw x17, fflags, x13
fcvt.s.wu f18, x17, dyn
csrrs x16, fflags, x0
fence.i
fnmsub.d f17, f20, f20, f19, dyn
csrrs x16, fflags, x0
c.and x15, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 10
li x8, 2415919047
fsd f15, 12(x8)
csrrs x17, fflags, x0
fli.s f18, 0.25
csrrs x15, fflags, x0
fminm.s f14, f19, f13
csrrs x16, fflags, x0
mulhsu x16, x16, x19
fle.d x13, f14, f19
csrrs x19, fflags, x0
divu x19, x18, x14
c.and x14, x14
fle.d x17, f18, f15
csrrs x20, fflags, x0
divu x14, x17, x16
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x14
li x12, 2415919060
sh x14, 10(x12)
c.sub x13, x13
fleq.d x16, f17, f19
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, 788
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 25
feq.d x14, f18, f14
csrrs x13, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 10(x8)
csrrs x13, fflags, x0
fadd.d f14, f16, f16, rup
csrrs x20, fflags, x0
li x11, 2415919054
sw x17, 7(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmul.s f16, f17, f17, rtz
csrrs x14, fflags, x0
fmadd.s f18, f19, f14, f14, dyn
csrrs x14, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x2, 2415919071
c.ldsp x18, 8(sp)
fence.i
fence.i
c.or x14, x14
fmaxm.s f15, f18, f17
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f15, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x14, -1328
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rup
csrrs x17, fflags, x0
fcvt.s.w f13, x13, rup
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 13(x9)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 13(x10)
slt x14, x17, x15
fsgnjn.s f14, f15, f15
csrrs x15, fflags, x0
fdiv.s f20, f15, f13, rup
csrrs x17, fflags, x0
fence.i
fnmadd.d f17, f14, f20, f20, rtz
csrrs x14, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
c.or x13, x15
fsqrt.d f16, f20, dyn
csrrs x15, fflags, x0
fminm.d f14, f19, f17
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 16
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x17
fminm.d f18, f19, f13
csrrs x13, fflags, x0
fminm.s f18, f14, f17
csrrs x13, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1551413055517784940 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8205079322844873324 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.mv x18, x18
fleq.d x19, f14, f19
csrrs x15, fflags, x0
fli.s f16, 2.0
csrrs x18, fflags, x0
fence.i
fle.s x17, f17, f15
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