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
li x13, 0x82bbf21eed71b455
li x14, 0x14970f8e92616d6c
li x15, 0xde4e4c90234e18c5
li x16, 0x3f9e07e077f172a
li x17, 0x360e44382d8c4af4
li x18, 0x73d4d6c5309fc0ed
li x19, 0x8d6b1c824bf4b9b0
li x20, 0x4b10980d26ab7097
li x8, 0x448dff1a7077418b
fmv.d.x f13, x8
li x8, 0x2feaf7d532c30bdb
fmv.d.x f14, x8
li x8, 0x53896c9a647168fc
fmv.d.x f15, x8
li x8, 0xa256bb2af6cb47ee
fmv.d.x f16, x8
li x8, 0x5dc4c62eb84f7a3b
fmv.d.x f17, x8
li x8, 0xb35f34936cc168ff
fmv.d.x f18, x8
li x8, 0x2a058b13306c8ccc
fmv.d.x f19, x8
li x8, 0xc2819a52b79cc376
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x672182332c1a0f2a
sd x10, 0(x9)
li x10, 0xe6497b27bb4555ef
sd x10, 8(x9)
li x10, 0xb9dd017cf54927d2
sd x10, 16(x9)
li x10, 0x8ef305202622adbb
sd x10, 24(x9)
li x10, 0x2aec078fa54d41f3
sd x10, 32(x9)
li x10, 0x74da6783e91c35f0
sd x10, 40(x9)
li x10, 0x4d3f4f691d960082
sd x10, 48(x9)
li x10, 0x5acc1ddabfe107e2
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
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x15
lui x13, 610304
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
flt.d x13, f20, f20
csrrs x18, fflags, x0
fcvt.w.s x13, f13, rdn
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sub x18, x14, x19
fround.d f13, f13, dyn
csrrs x18, fflags, x0
fcvtmod.w.d x18, f19, rtz
csrrs x16, fflags, x0
div x13, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3227014319 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4064588309 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 6(x9)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x18
li x9, 2415919036
fsw f16, 15(x9)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919048
sb x19, 15(x10)
fsqrt.d f20, f14, rdn
csrrs x13, fflags, x0
c.addi x20, -23
fence.i
remw x17, x15, x18
li x8, 2415919035
flw f14, 5(x8)
csrrs x19, fflags, x0
csrrsi x13, dscratch0, 4
fsub.d f17, f17, f17, rdn
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 56
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f16, f15, f18, f20, rne
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, dyn
csrrs x17, fflags, x0
fmv.w.x f20, x18
csrrs x15, fflags, x0
li x12, 2415919058
c.lw x14, 8(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x13
fmsub.d f20, f18, f18, f15, rtz
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f13, f17, f19, f18, dyn
csrrs x19, fflags, x0
divuw x20, x17, x18
c.srai x14, 1
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1761022103773375770
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, time, x13
fmaxm.d f15, f20, f20
csrrs x17, fflags, x0
fcvt.d.l f16, x20, rtz
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x18
c.add x20, x17
fence.i
fltq.s x13, f20, f18
csrrs x19, fflags, x0
remuw x15, x19, x15
c.li x18, 12
fence.i
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x14
fence.i
divuw x17, x20, x15
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
lui x16, 835584
fcvt.wu.s x17, f14, rup
csrrs x13, fflags, x0
fmul.s f13, f18, f16, rtz
csrrs x15, fflags, x0
fcvt.wu.d x18, f19, rup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f19, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x17, f14, f14
csrrs x18, fflags, x0
fmul.s f13, f14, f18, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x16
csrrsi x20, frm, 12
fltq.d x13, f15, f19
csrrs x16, fflags, x0
c.ebreak
li x2, 2415919066
c.sdsp x14, 16(sp)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x15, x19
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x9)
c.lui x17, 0xfffeb
fleq.s x18, f15, f15
csrrs x15, fflags, x0
fmul.d f20, f18, f14, rtz
csrrs x16, fflags, x0
fli.d f19, nan
csrrs x13, fflags, x0
divw x15, x15, x16
fcvt.s.wu f17, x20, rup
csrrs x14, fflags, x0
li x2, 2415919050
c.lwsp x15, 16(sp)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
srli x16, x16, 16
fence.i
remuw x15, x13, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x18, 438
fence i, orw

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