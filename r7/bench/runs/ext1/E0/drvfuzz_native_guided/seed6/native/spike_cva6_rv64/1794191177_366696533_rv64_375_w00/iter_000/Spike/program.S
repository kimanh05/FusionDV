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
li x13, 0x8b98282fe5baa263
li x14, 0x701480ede6adf56c
li x15, 0xfb67264ab5c93f59
li x16, 0x696999acdea67976
li x17, 0x84355370ef4bdf5c
li x18, 0x7a600da9a6f957f1
li x19, 0xcaf16e8d37e3938
li x20, 0xb99ff554b79953e5
li x8, 0x91b867e87d375d4a
fmv.d.x f13, x8
li x8, 0xa7baa44182a03bff
fmv.d.x f14, x8
li x8, 0x1c381ded32ede5e0
fmv.d.x f15, x8
li x8, 0x6329abb185adac97
fmv.d.x f16, x8
li x8, 0x2e89269f4810e3bf
fmv.d.x f17, x8
li x8, 0xf17e55cdc38ed4ec
fmv.d.x f18, x8
li x8, 0xaee7ff0501ce6492
fmv.d.x f19, x8
li x8, 0xf58515cd156b3a9f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb68f9fa0c3fb0e32
sd x10, 0(x9)
li x10, 0xbbdb70384720dabe
sd x10, 8(x9)
li x10, 0x4e93aa4e28406dd7
sd x10, 16(x9)
li x10, 0x4aff365afac4e9fe
sd x10, 24(x9)
li x10, 0x5595055ab6955bd0
sd x10, 32(x9)
li x10, 0xc4f44724b04a8433
sd x10, 40(x9)
li x10, 0x4536ee0217b1778
sd x10, 48(x9)
li x10, 0xed9b6457d5199510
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
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x16, fflags, x0
li x8, 2415919046
c.sw x14, 8(x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, -21
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3547075028 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1741680308 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f15, f16, dyn
csrrs x16, fflags, x0
fsqrt.s f20, f19, dyn
csrrs x13, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x14, x20
c.ebreak
fmul.d f13, f15, f13, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x17
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 11(x11)
fence.i
li x2, 2415919063
c.sdsp x16, 16(sp)
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x14
li x10, 2415919039
flw f14, 10(x10)
csrrs x15, fflags, x0
fsqrt.s f16, f18, dyn
csrrs x17, fflags, x0
srai x17, x14, 58
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x12)
fmax.d f14, f17, f17
csrrs x17, fflags, x0
fence.i
fmul.s f15, f17, f18, rmm
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 7(x12)
flt.s x14, f17, f19
csrrs x16, fflags, x0
fround.d f14, f15, rne
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x18
fmax.d f20, f18, f13
csrrs x18, fflags, x0
c.srai x14, 55
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.tso
c.subw x15, x15
fdiv.s f16, f16, f20, rne
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, dyn
csrrs x20, fflags, x0
fleq.s x20, f20, f17
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x15
fence.i
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x16
fence.i
fence.i
li x2, 2415919046
c.lwsp x19, 8(sp)
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 10(x12)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x20, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
and x18, x15, x20
li x8, 2415919070
c.lw x13, 8(x8)
fminm.s f18, f18, f14
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x18
c.lui x15, 0x19
srliw x13, x13, 19
mul x18, x18, x19
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x15, -15
fence.i
fmin.d f20, f14, f17
csrrs x13, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 6(x9)
fmax.d f15, f16, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
or x17, x18, x20
c.addi x20, -8
fmadd.s f19, f20, f20, f18, dyn
csrrs x15, fflags, x0
li x9, 2415919057
fld f16, 11(x9)
csrrs x19, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 9(x11)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x20
remw x17, x15, x17
rem x14, x20, x13
fleq.d x16, f14, f17
csrrs x18, fflags, x0
srliw x18, x19, 21
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f15, x16, rtz
csrrs x15, fflags, x0
remu x17, x14, x20
remw x16, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f17, f18, f15
csrrs x14, fflags, x0
srliw x14, x18, 19
remuw x13, x15, x18
sll x19, x19, x16
fmax.d f16, f13, f14
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand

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