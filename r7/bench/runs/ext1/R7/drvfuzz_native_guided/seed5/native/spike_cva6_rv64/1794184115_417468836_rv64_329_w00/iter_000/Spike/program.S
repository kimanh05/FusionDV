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
li x13, 0xee34d432e7d8375a
li x14, 0xc3dd2a29f449cbc3
li x15, 0x36f78f02b2a850b9
li x16, 0x3553606b1109690f
li x17, 0x9dbaab45ce548d34
li x18, 0xa8c9a315bf461245
li x19, 0x65ad78e2cabb7bce
li x20, 0x78c20f77c3bf1def
li x8, 0x32cd80a06d4225d1
fmv.d.x f13, x8
li x8, 0xf216cff317ec8ba6
fmv.d.x f14, x8
li x8, 0x9e8cc87c224dd844
fmv.d.x f15, x8
li x8, 0x986b3a6f847214c4
fmv.d.x f16, x8
li x8, 0x681e898ca5a7b6a0
fmv.d.x f17, x8
li x8, 0x6b09626230dd4bf6
fmv.d.x f18, x8
li x8, 0x3c075062fb0708f0
fmv.d.x f19, x8
li x8, 0xb90277fa1f373202
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2ca22f0b1cc9fb48
sd x10, 0(x9)
li x10, 0xc494c4d83215e44f
sd x10, 8(x9)
li x10, 0x4f4975c5e502523e
sd x10, 16(x9)
li x10, 0xe09be9a22f6f0810
sd x10, 24(x9)
li x10, 0x9c3c4946867d38ae
sd x10, 32(x9)
li x10, 0x76521f49c43bffd5
sd x10, 40(x9)
li x10, 0x9d6490e67a9d7912
sd x10, 48(x9)
li x10, 0xe5d0b0a5dfa28de8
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, rne
csrrs x18, fflags, x0
div x18, x17, x14
fmadd.s f17, f13, f18, f17, rtz
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 4(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x17
fence.i
fmadd.d f18, f14, f16, f13, dyn
csrrs x14, fflags, x0
fence.i
fli.d f13, 1.75
csrrs x20, fflags, x0
rem x13, x16, x13
addw x14, x15, x13
fmul.d f20, f17, f18, rne
csrrs x14, fflags, x0
li x8, 2415919064
fsd f14, 7(x8)
csrrs x16, fflags, x0
fence.i
fence.i
sub x19, x15, x16
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x20
fcvt.l.d x19, f14, rne
csrrs x17, fflags, x0
mulh x20, x20, x13
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 16(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 5
fmax.s f20, f19, f17
csrrs x16, fflags, x0
fence.i
fmaxm.s f19, f19, f13
csrrs x13, fflags, x0
fcvt.s.lu f17, x16, rtz
csrrs x13, fflags, x0
li x8, 2415919033
c.sd x14, 16(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x20, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x14, x15
li x8, 2415919047
c.sd x14, 16(x8)
fmv.d.x f16, x14
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, rdn
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, dyn
csrrs x14, fflags, x0
fdiv.s f16, f15, f15, rne
csrrs x15, fflags, x0
fence i, r
c.andi x14, -18
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addiw x20, -32
divu x20, x19, x13
c.subw x15, x15
sra x14, x19, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x16
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x19
fence.i
fmin.d f18, f17, f20
csrrs x17, fflags, x0
fence.i
c.addi x17, -25
fcvt.d.wu f18, x17
csrrs x19, fflags, x0
csrrci x17, dscratch0, 13
flt.d x16, f20, f15
csrrs x20, fflags, x0
fminm.s f15, f14, f18
csrrs x16, fflags, x0
srl x20, x20, x19
fmul.d f13, f19, f13, dyn
csrrs x19, fflags, x0
fsgnj.d f19, f14, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
xori x16, x20, -1994
li x16, -9223372036854775784
csrrw x16, mcause, x16
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x16
fcvt.w.s x19, f17, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1893259735 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1119244892 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
addiw x16, x13, -1905
li x11, 2415919071
lw x17, 15(x11)
fcvt.d.lu f19, x17, dyn
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 11(x10)
csrrs x13, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 7(x9)
c.ebreak
c.ebreak
li x13, 5178626217703500205
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x13, time, x13
divu x16, x16, x14
mul x15, x18, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x17, 60
c.ebreak
sraiw x16, x18, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f20, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f13, f20, dyn
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x14, x19, x17
li x9, 2415919064
sb x18, 5(x9)
slliw x15, x19, 2
fleq.s x17, f13, f14
csrrs x13, fflags, x0
fence.i
csrrwi x17, fflags, 16
fence.i
divuw x16, x17, x19
li x9, 2415919071
fsw f15, 5(x9)
csrrs x18, fflags, x0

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