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
li x13, 0xf5bd8ac51948d58f
li x14, 0x43056b00cc9de5
li x15, 0x2715fd7fafa473c7
li x16, 0xf1d719302e77d458
li x17, 0x981dce48a177faf4
li x18, 0xd4b94bb2f3bcf6bf
li x19, 0x2b6725443a2870e5
li x20, 0xb64ac5f8c7418d87
li x8, 0x7ba7cdfb95792b15
fmv.d.x f13, x8
li x8, 0x53632024172889b0
fmv.d.x f14, x8
li x8, 0x775962239f522b0d
fmv.d.x f15, x8
li x8, 0xfcb59c1ea34c3389
fmv.d.x f16, x8
li x8, 0x386dadc88103a13
fmv.d.x f17, x8
li x8, 0x164babf0894e1881
fmv.d.x f18, x8
li x8, 0x14e93f6785189e0a
fmv.d.x f19, x8
li x8, 0xc5ebd78dd3fcf857
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8a741acc90c45b2
sd x10, 0(x9)
li x10, 0xfa2bb137b98da53d
sd x10, 8(x9)
li x10, 0x51409fa9bcefc7f9
sd x10, 16(x9)
li x10, 0x4df361c94f8c0d13
sd x10, 24(x9)
li x10, 0x49bcc9091a9078bd
sd x10, 32(x9)
li x10, 0xc6fef6c289d407cb
sd x10, 40(x9)
li x10, 0x6ccca32459232ae0
sd x10, 48(x9)
li x10, 0x3bfb9a3bf9c76ebf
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
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
c.srli x15, 7
divuw x17, x15, x13
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 13(x9)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x8)
fsgnj.d f18, f13, f16
csrrs x14, fflags, x0
mulh x15, x20, x17
sub x17, x16, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
fence.i
fsub.d f17, f14, f14, dyn
csrrs x19, fflags, x0
flt.s x19, f14, f20
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 846942690 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1157349547 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f15, f15, f17, f17, rmm
csrrs x15, fflags, x0
li x11, 2415919042
c.ld x15, 8(x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x18, x13
divu x20, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x20, x13
fence.i
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, rmm
csrrs x14, fflags, x0
srlw x13, x20, x19
sra x20, x16, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x19, x15, x15
fence.i
li x12, 2415919071
fld f19, 12(x12)
csrrs x19, fflags, x0
fleq.d x13, f17, f17
csrrs x18, fflags, x0
fence.i
fdiv.s f19, f15, f17, rdn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
subw x13, x16, x18
fence.i
fsgnjx.s f19, f19, f16
csrrs x15, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 15(x11)
csrrs x20, fflags, x0
fclass.s x20, f15
csrrs x20, fflags, x0
slliw x13, x15, 1
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x17, x16
fsgnjx.s f18, f20, f20
csrrs x16, fflags, x0
remu x16, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919054
fld f14, 10(x8)
csrrs x20, fflags, x0
li x12, 2415919067
fsd f13, 13(x12)
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 16(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 6(x12)
csrrci x16, dpc, 9
feq.s x18, f14, f16
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x13
remuw x17, x16, x18
remw x19, x13, x16
addiw x17, x13, -43
mulh x19, x17, x16
fence.i
fence.i
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fltq.d x15, f17, f17
csrrs x13, fflags, x0
li x18, 6497181535149259452
csrrc x20, dpc, x18
mulhu x17, x15, x19
addw x14, x20, x20
fminm.d f16, f16, f13
csrrs x16, fflags, x0
fcvt.lu.s x14, f14, rdn
csrrs x16, fflags, x0
fminm.s f13, f16, f20
csrrs x14, fflags, x0
li x2, 2415919057
c.lwsp x15, 16(sp)
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x19, -947749605000103370
csrrw x17, mscratch, x19
div x20, x17, x15
fmax.s f15, f18, f19
csrrs x16, fflags, x0
slt x20, x13, x14
addw x14, x15, x19
c.li x20, 26
fcvt.s.lu f18, x15, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f14, f17, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.subw x15, x15
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x14
fcvt.l.d x19, f17, rup
csrrs x18, fflags, x0
fsgnjx.d f13, f20, f18
csrrs x19, fflags, x0
fcvt.s.wu f19, x14, dyn
csrrs x18, fflags, x0
fltq.d x17, f13, f15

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