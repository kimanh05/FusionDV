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
li x13, 0xeada6992b725e365
li x14, 0x39d99eacd6f86963
li x15, 0xbe1e438db056d463
li x16, 0x8ea7fc4064c8cb46
li x17, 0xc35169f4098601eb
li x18, 0x6e417d73446c36f
li x19, 0x42cd13c691ed4b58
li x20, 0x3721e4a0b05e2da5
li x8, 0x38e44c4fe655c596
fmv.d.x f13, x8
li x8, 0x6aef27ac63a4a92c
fmv.d.x f14, x8
li x8, 0x77df888661fdf0a0
fmv.d.x f15, x8
li x8, 0x1ebd74e4c921a8f9
fmv.d.x f16, x8
li x8, 0xae3c78a80edc84c
fmv.d.x f17, x8
li x8, 0x1476f70a085e91dc
fmv.d.x f18, x8
li x8, 0x91b279fcb7d615a9
fmv.d.x f19, x8
li x8, 0xf38e785543616114
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x84c9dcab7736fdee
sd x10, 0(x9)
li x10, 0x51aec2771c17a525
sd x10, 8(x9)
li x10, 0xc082188d8880b8fb
sd x10, 16(x9)
li x10, 0xc95d53221b069e3a
sd x10, 24(x9)
li x10, 0x4eaee83e920392b8
sd x10, 32(x9)
li x10, 0x1e28a47cf192a0ec
sd x10, 40(x9)
li x10, 0x53031bd2f18c76d2
sd x10, 48(x9)
li x10, 0x527a55ec8a2aa91b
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
ori x16, x14, -2047
li x2, 2415919057
c.sdsp x16, 8(sp)
flt.d x20, f16, f17
csrrs x13, fflags, x0
subw x16, x19, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x13, x15
divuw x19, x15, x15
fcvt.w.d x20, f14, dyn
csrrs x15, fflags, x0
fence.i
and x17, x14, x20
fence.i
fence.i
fminm.d f19, f18, f14
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1142769138 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1460932246 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, rdn
csrrs x13, fflags, x0
andi x14, x13, 1060
fltq.d x17, f20, f14
csrrs x18, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 6(x9)
li x15, -5142670637571885807
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch1, x15
mulhu x15, x18, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, 10
fence.i
c.ebreak
fround.s f14, f14, rup
csrrs x19, fflags, x0
csrrwi x19, mtval, 13
fmv.x.d x19, f18
csrrs x14, fflags, x0
divu x20, x15, x15
fleq.s x13, f14, f17
csrrs x13, fflags, x0
fround.s f15, f17, rdn
csrrs x13, fflags, x0
fcvt.d.l f15, x20, rdn
csrrs x16, fflags, x0
fsgnjx.d f14, f17, f13
csrrs x20, fflags, x0
li x8, 2415919038
lhu x13, 10(x8)
fnmsub.s f13, f18, f13, f13, rtz
csrrs x19, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, dyn
csrrs x14, fflags, x0
fsqrt.d f20, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 16(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, dyn
csrrs x14, fflags, x0
fcvt.wu.d x13, f20, rmm
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x19, x17, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x17
fmaxm.d f20, f13, f15
csrrs x17, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 14(x10)
fnmsub.s f18, f19, f19, f19, dyn
csrrs x16, fflags, x0
remuw x16, x17, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rup
csrrs x17, fflags, x0
li x12, 2415919034
c.sw x14, 0(x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, -1189
feq.d x17, f20, f20
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
fmadd.s f18, f15, f20, f16, rdn
csrrs x17, fflags, x0
xor x19, x17, x15
fcvt.l.s x18, f16, rne
csrrs x13, fflags, x0
fleq.s x16, f17, f15
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f13, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f13, f18, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence rw, ir
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x17, x14, 6
fsgnjn.s f19, f16, f14
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 8(x8)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x14
addi x15, x13, 813
fence.i
fence.i
c.lui x20, 0xf
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
divu x15, x14, x20
fcvt.d.w f13, x18
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x17
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 15(x12)
csrrs x18, fflags, x0
li x2, 2415919042
c.sdsp x13, 8(sp)
fence.i
mulw x20, x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup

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