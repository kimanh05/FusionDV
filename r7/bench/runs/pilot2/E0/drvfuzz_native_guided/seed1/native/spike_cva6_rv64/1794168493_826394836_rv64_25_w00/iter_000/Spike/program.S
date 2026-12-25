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
li x13, 0x22c6e250f8518639
li x14, 0xda8e6aef50dfe52c
li x15, 0x180140c5598d1cf8
li x16, 0xca822785b2ca6def
li x17, 0x81c1dd93e78706a6
li x18, 0x996ddf097781f4ec
li x19, 0xff7acfef2ec5bc0d
li x20, 0xd9e28cdc3a8da7b9
li x8, 0x3e3136ec524a4243
fmv.d.x f13, x8
li x8, 0x1d694cd8781f52f8
fmv.d.x f14, x8
li x8, 0x97aebfb132ecdb3a
fmv.d.x f15, x8
li x8, 0xfcb5eda7dc77e32f
fmv.d.x f16, x8
li x8, 0x333bd6b27a5a133f
fmv.d.x f17, x8
li x8, 0xe921d25810cd63c5
fmv.d.x f18, x8
li x8, 0x7ab0ac2042037aa
fmv.d.x f19, x8
li x8, 0x86a685fd6e61cfd1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x30455c2c51f77a59
sd x10, 0(x9)
li x10, 0x5adf78f604098e85
sd x10, 8(x9)
li x10, 0xc9b53c543bc76100
sd x10, 16(x9)
li x10, 0xdfda67950cb5f4d0
sd x10, 24(x9)
li x10, 0x702297692191aa0
sd x10, 32(x9)
li x10, 0xacc931d617c8a40
sd x10, 40(x9)
li x10, 0xa5ae490669345d89
sd x10, 48(x9)
li x10, 0x890d6822c30a5a4f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fence.i
fnmadd.s f14, f20, f19, f13, rtz
csrrs x18, fflags, x0
li x11, 2415919070
c.sd x13, 16(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x15, x15
fminm.s f16, f20, f16
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x20
mulhu x18, x13, x15
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 1(x10)
csrrs x16, fflags, x0
fle.s x16, f19, f18
csrrs x15, fflags, x0
remu x20, x15, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2749903802 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 913098509 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x16
csrrci x14, cycle, 11
fsqrt.d f20, f16, rup
csrrs x15, fflags, x0
fmsub.s f19, f20, f19, f17, dyn
csrrs x14, fflags, x0
fmul.d f13, f17, f19, dyn
csrrs x14, fflags, x0
fle.d x14, f19, f13
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
ori x15, x16, -521
fence.i
c.subw x14, x13
fmax.d f15, f17, f16
csrrs x18, fflags, x0
li x11, 2415919044
sw x13, 13(x11)
li x9, 2415919060
lw x15, 12(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x13, x17
li x12, 2415919048
sw x20, 11(x12)
fsqrt.s f16, f16, rdn
csrrs x13, fflags, x0
fli.d f19, 4.0
csrrs x20, fflags, x0
mulw x20, x18, x19
fcvt.l.d x13, f14, rtz
csrrs x18, fflags, x0
fsgnjn.s f17, f16, f15
csrrs x13, fflags, x0
divw x14, x20, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sll x16, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919047
lwu x16, 15(x10)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 9(x8)
csrrs x13, fflags, x0
fcvt.lu.d x16, f13, rtz
csrrs x17, fflags, x0
fmax.d f20, f14, f18
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x14, fflags, x0
fence.i
flt.d x19, f19, f19
csrrs x13, fflags, x0
fnmadd.s f19, f16, f13, f16, dyn
csrrs x17, fflags, x0
remu x16, x15, x20
fclass.d x13, f20
csrrs x19, fflags, x0
fmaxm.s f17, f18, f17
csrrs x14, fflags, x0
fence rw, w
csrrci x18, dscratch0, 5
sub x16, x14, x13
li x17, -5511681688301522912
csrrc x18, dpc, x17
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x18, 27
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
fence.i
fence.i
fleq.s x16, f14, f14
csrrs x17, fflags, x0
csrrwi x18, mscratch, 21
div x16, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sllw x15, x13, x16
c.ebreak
fmaxm.d f20, f14, f13
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919040
c.lw x13, 4(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x14, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x15, x15, -176
c.andi x15, -10
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x14, x18
fence.i
c.add x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x20, f14, rtz
csrrs x15, fflags, x0
xor x18, x20, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f15, 0.75
csrrs x18, fflags, x0
mulw x13, x16, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, dyn
csrrs x14, fflags, x0
c.add x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand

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