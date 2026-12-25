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
li x13, 0xad8cde9383652fd9
li x14, 0x1eaa638ce73af9bd
li x15, 0x75b7c2d47d017271
li x16, 0xa35965acb0b4db2e
li x17, 0xd27e753274a67394
li x18, 0xe461f7cb415dd93f
li x19, 0x805be78b5281461a
li x20, 0xc5ebde736b280bcc
li x8, 0x1a88fee6ef77225a
fmv.d.x f13, x8
li x8, 0xca312c4a1839b10d
fmv.d.x f14, x8
li x8, 0xfc9a8514592b2c24
fmv.d.x f15, x8
li x8, 0xfc4c61eef797e817
fmv.d.x f16, x8
li x8, 0x7d4292b7c737a241
fmv.d.x f17, x8
li x8, 0xea65b5e83314b65d
fmv.d.x f18, x8
li x8, 0xd2213d29df96859d
fmv.d.x f19, x8
li x8, 0x26360fe1348e30e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9d2a9d5b6342f156
sd x10, 0(x9)
li x10, 0xb492c8faa91d9314
sd x10, 8(x9)
li x10, 0xa37b63155fefe0f4
sd x10, 16(x9)
li x10, 0x8bb5f11121bb3989
sd x10, 24(x9)
li x10, 0x2901183375dd808d
sd x10, 32(x9)
li x10, 0x52b00d7775ffcbb4
sd x10, 40(x9)
li x10, 0x6c4fa00bf33da71b
sd x10, 48(x9)
li x10, 0x109f9547a95bb5ad
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmaxm.s f19, f20, f18
csrrs x19, fflags, x0
subw x14, x15, x16
li x14, 1487938013950365834
csrrc x15, dscratch1, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x20, x20, -1916
fnmadd.d f16, f15, f13, f14, dyn
csrrs x15, fflags, x0
fsgnj.s f16, f14, f18
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x13, x13
li x10, 2415919037
c.lw x14, 16(x10)
addw x14, x18, x19
div x16, x13, x19
fence.i
fence.i
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 3(x11)
csrrs x16, fflags, x0
fence.i
divw x13, x17, x18
mulh x16, x13, x17
mulw x17, x15, x19
li x10, 2415919039
c.sw x14, 4(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x13, x19, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x20, fflags, x0
fmaxm.d f18, f18, f18
csrrs x17, fflags, x0
fmadd.s f18, f20, f19, f16, dyn
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rup
csrrs x20, fflags, x0
remu x18, x13, x16
mulw x16, x15, x17
sll x14, x18, x19
slliw x15, x18, 29
c.li x15, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
fmsub.d f17, f15, f19, f13, rne
csrrs x15, fflags, x0
fnmadd.s f20, f20, f18, f17, dyn
csrrs x20, fflags, x0
c.srli x15, 39
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f17, f15, f16, f17, dyn
csrrs x17, fflags, x0
li x13, -1256913175122771684
csrrw x13, mtval, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fli.s f18, 0x1.0p-7
csrrs x20, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 15(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sll x15, x16, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 0(x11)
div x19, x20, x16
mulh x19, x13, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f15, f13, f17, f18, dyn
csrrs x19, fflags, x0
fcvt.wu.d x16, f14, rdn
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
fcvt.s.lu f17, x18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x13, f19, f20
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f15, x17, dyn
csrrs x14, fflags, x0
fcvt.s.l f19, x13, rne
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
addw x16, x13, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x19
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919056
sb x15, 7(x10)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032
lhu x18, 9(x11)
c.ebreak
fnmsub.d f17, f13, f15, f17, dyn
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x17
srlw x18, x16, x18
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x11)
fmv.d.x f17, x14
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 3(x8)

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