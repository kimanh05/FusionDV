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
li x13, 0xeb68a58b18d7b92a
li x14, 0x8fa06c906cfecc20
li x15, 0x1d28b39c7a2b2e10
li x16, 0xe97c8b12256287da
li x17, 0x5a7e04dc32389489
li x18, 0xf1539c80e3711fb1
li x19, 0x5c6a412f5ccaf90d
li x20, 0x2790f0679826b1d
li x8, 0xbc0bca1d9845fbe7
fmv.d.x f13, x8
li x8, 0x2f93d286c04e7c1e
fmv.d.x f14, x8
li x8, 0xee3128b65514cd7f
fmv.d.x f15, x8
li x8, 0x9ad098e9c7163a3a
fmv.d.x f16, x8
li x8, 0x60f9f4be8861a547
fmv.d.x f17, x8
li x8, 0x498a7a9276ef00d1
fmv.d.x f18, x8
li x8, 0xfcea16debc6dc8e7
fmv.d.x f19, x8
li x8, 0x7f4da94136986157
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x185b566d2f80a242
sd x10, 0(x9)
li x10, 0xc791100496be1ebf
sd x10, 8(x9)
li x10, 0xc45d6bd49124d307
sd x10, 16(x9)
li x10, 0xdddfcb25ead724cb
sd x10, 24(x9)
li x10, 0x2153379ccc60e58c
sd x10, 32(x9)
li x10, 0x16c02ef0891f4ef2
sd x10, 40(x9)
li x10, 0x4b5ca83b45fbf97a
sd x10, 48(x9)
li x10, 0x3eab7bfa7fa032c2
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
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 10
mulh x13, x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x13, 11
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence.i
fcvt.lu.d x13, f14, rne
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x17
fence.i
fcvt.wu.s x15, f13, rmm
csrrs x18, fflags, x0
addiw x13, x15, 384
c.subw x13, x14
c.nop
addi x13, x16, -1467
fence.i
c.mv x18, x15
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 7(x12)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f16, f18, f15, f20, dyn
csrrs x19, fflags, x0
c.addi x17, 22
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1659440585 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1169185052 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x13
fmax.d f19, f17, f18
csrrs x16, fflags, x0
fcvt.wu.d x20, f15, rne
csrrs x15, fflags, x0
fence.i
li x14, -7552893056642151480
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, dpc, x14
fsqrt.s f13, f20, rtz
csrrs x14, fflags, x0
fcvt.s.wu f13, x19, rup
csrrs x18, fflags, x0
csrrsi x20, instret, 24
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmv.d.x f14, x17
csrrs x15, fflags, x0
fnmsub.d f17, f15, f18, f20, rdn
csrrs x17, fflags, x0
froundnx.s f17, f19, rtz
csrrs x15, fflags, x0
fadd.s f18, f15, f18, dyn
csrrs x15, fflags, x0
fle.s x18, f18, f19
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x15
c.or x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x14
fcvt.d.wu f15, x17
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x18, 27
fence.i
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.s.lu f19, x20, dyn
csrrs x14, fflags, x0
fsqrt.s f15, f17, rne
csrrs x19, fflags, x0
c.srli x15, 56
fmul.d f14, f18, f17, dyn
csrrs x15, fflags, x0
fmaxm.s f20, f16, f17
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x15, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x15, 0xd
fmv.x.d x14, f14
csrrs x13, fflags, x0
slliw x13, x18, 0
li x8, 2415919044
flw f17, 0(x8)
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
fround.s f20, f15, dyn
csrrs x18, fflags, x0
li x12, 2415919069
c.lw x15, 8(x12)
fence.i
divuw x19, x18, x18
li x12, 2415919038
c.sd x13, 0(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fnmsub.d f15, f18, f17, f18, dyn
csrrs x13, fflags, x0
divw x16, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x14, 0xffffd
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f14, f17, f17
csrrs x15, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x15
fli.s f17, 1.25
csrrs x13, fflags, x0
fdiv.s f15, f18, f20, rdn
csrrs x16, fflags, x0
remuw x15, x14, x17
mul x19, x19, x18
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 8(x12)
fcvt.w.d x13, f13, rdn
csrrs x17, fflags, x0
fcvt.lu.s x20, f20, rtz
csrrs x18, fflags, x0
xori x15, x19, -1735
csrrwi x13, dpc, 1
fleq.d x13, f18, f14
csrrs x18, fflags, x0
fence.i
subw x13, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rne # Post data-sensitive cleanup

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