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
li x13, 0xa5c89dd25dd18c64
li x14, 0x40ea487ba46712c5
li x15, 0xc5ad02ad8d3e69c5
li x16, 0x2fe7a3e1384bda12
li x17, 0x84917f216d096045
li x18, 0xfda9b1f054d6086
li x19, 0x9c122eddb64bee23
li x20, 0x53569375ce58e5af
li x8, 0xb8090b2eaab29839
fmv.d.x f13, x8
li x8, 0x6c12501e8d618cf7
fmv.d.x f14, x8
li x8, 0x1d1bd081be39012d
fmv.d.x f15, x8
li x8, 0xd1f10861abc25c22
fmv.d.x f16, x8
li x8, 0xecc997024ddaa33e
fmv.d.x f17, x8
li x8, 0x9019a5ce0208da02
fmv.d.x f18, x8
li x8, 0xc641590d17144a2b
fmv.d.x f19, x8
li x8, 0x6f7d0e8740c17414
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x66c801073fa07019
sd x10, 0(x9)
li x10, 0x91916aa3699eaccb
sd x10, 8(x9)
li x10, 0xf5e6f035b961785e
sd x10, 16(x9)
li x10, 0x968c8be8c0f4c0be
sd x10, 24(x9)
li x10, 0x1d54f4452dfc4589
sd x10, 32(x9)
li x10, 0xea6af6a2b0b9d00b
sd x10, 40(x9)
li x10, 0x57664bd861bfaaf7
sd x10, 48(x9)
li x10, 0x86c69e89df9546db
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
li x8, 2415919054
sb x20, 15(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7304656362743330428 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2713712587955886826 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x13, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x18, f17, f13
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, -31
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f14, f19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
mulh x16, x17, x14
fcvt.d.wu f14, x20
csrrs x16, fflags, x0
fcvtmod.w.d x13, f19, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x20, x16
fdiv.d f13, f13, f13, rmm
csrrs x17, fflags, x0
sltiu x20, x17, -1739
fsgnjn.d f16, f14, f13
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x20, x15
fle.s x15, f13, f18
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x17, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x14, x20, 17
lui x20, 897024
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x14, f20, f15
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
c.or x14, x14
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x17, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x19, fflags, x0
li x2, 2415919048
c.lwsp x17, 12(sp)
fdiv.d f20, f17, f18, rup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fround.d f15, f13, dyn
csrrs x17, fflags, x0
xori x16, x17, 769
fcvt.wu.s x16, f14, dyn
csrrs x19, fflags, x0
csrrwi x17, dpc, 13
divw x19, x17, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x17, 22
fence.i
c.andi x13, -22
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x18, x20
fence.i
fence.tso
fcvt.d.l f16, x13, dyn
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x14, x18
divw x16, x19, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x17
fcvt.s.d f15, f19, dyn
csrrs x14, fflags, x0
fence.i
li x9, 2415919039
lh x18, 12(x9)
fmin.s f14, f14, f17
csrrs x14, fflags, x0
c.subw x15, x15
fdiv.s f18, f15, f17, rup
csrrs x17, fflags, x0
remw x18, x20, x14
fsgnjn.s f17, f18, f18
csrrs x20, fflags, x0
mul x15, x17, x20
c.addw x14, x14
fmsub.s f16, f19, f16, f15, rne
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x16, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x18, x18, x15
csrrwi x20, frm, 31
ori x13, x20, 1207
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x16, x19
fmadd.d f13, f17, f17, f13, dyn
csrrs x16, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 7(x8)
li x12, 2415919060
ld x20, 6(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x20
fnmsub.s f13, f20, f16, f15, rmm
csrrs x17, fflags, x0
c.lui x18, 0x4
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x20, x20, -2023
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f14, x15, dyn
csrrs x19, fflags, x0
addiw x20, x14, -1408
li x2, 2415919063
c.swsp x17, 0(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.d.lu f16, x19, rmm
csrrs x13, fflags, x0
addw x20, x18, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4049131359 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1568051860 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2273063391 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f13 # Post data-sensitive cleanup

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