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
li x13, 0xec76a50575c43a7f
li x14, 0x8256ebea730f4942
li x15, 0xfd8cfad18712d1f8
li x16, 0x2ea7df933b32e5a7
li x17, 0x2e38d65f41455a61
li x18, 0x8614e18e429b98fc
li x19, 0x48f1d0d4b4938149
li x20, 0xb70ab11bb66cb6f4
li x8, 0x73e324f7649f63ce
fmv.d.x f13, x8
li x8, 0xf10a6ab68d965b4f
fmv.d.x f14, x8
li x8, 0x9599f377c8b10769
fmv.d.x f15, x8
li x8, 0x65cf261cde5a52da
fmv.d.x f16, x8
li x8, 0x5a6785cc4066b111
fmv.d.x f17, x8
li x8, 0xb8ccbb0e4e6c0055
fmv.d.x f18, x8
li x8, 0xb3bdcc95aa040242
fmv.d.x f19, x8
li x8, 0xc82df45ff1adeac5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4cfbc7919afcb2cb
sd x10, 0(x9)
li x10, 0x4380b2ea64404bc4
sd x10, 8(x9)
li x10, 0x604f528288d1b02c
sd x10, 16(x9)
li x10, 0x2c8ae5659920502a
sd x10, 24(x9)
li x10, 0x16518d7a15b9c411
sd x10, 32(x9)
li x10, 0x8e32dce7aeea381c
sd x10, 40(x9)
li x10, 0xab8f078150f3279c
sd x10, 48(x9)
li x10, 0x413566b69bed109c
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
sltiu x17, x15, -1361
fence.i
fcvt.l.s x19, f18, rne
csrrs x15, fflags, x0
fence.i
li x11, 2415919032
flw f17, 12(x11)
csrrs x16, fflags, x0
fltq.s x17, f17, f16
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x16, x16
li x11, 2415919034
fsw f13, 6(x11)
csrrs x16, fflags, x0
mul x16, x19, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x9)
fence iow, r
li x10, 2415919059
lw x16, 7(x10)
remu x19, x17, x18
fmaxm.s f19, f14, f16
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x15
fence.i
c.ebreak
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 16(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x10)
c.addi x18, -21
li x17, 1 # SDModel boundary_value: integer boundary operand
andi x13, x17, -650
flt.s x19, f16, f18
csrrs x13, fflags, x0
fmaxm.d f18, f17, f15
csrrs x20, fflags, x0
c.addi x13, 1
fmin.d f17, f14, f13
csrrs x14, fflags, x0
fcvt.s.lu f13, x18, rtz
csrrs x20, fflags, x0
fence.i
fle.s x14, f18, f18
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 15(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919055
ld x15, 15(x12)
slt x14, x19, x14
flt.d x15, f20, f15
csrrs x20, fflags, x0
li x10, 2415919056
c.sw x14, 8(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, dyn
csrrs x15, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x20, x15
li x8, 2415919043
fsw f15, 13(x8)
csrrs x20, fflags, x0
fclass.d x14, f14
csrrs x20, fflags, x0
fli.d f17, 0x1.0p-15
csrrs x15, fflags, x0
fround.d f15, f16, rmm
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919039
lhu x14, 7(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x19
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x17, fflags, x0
li x12, 2415919048
sh x19, 13(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x18
fence.tso
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x16, x18
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x18, x17
rem x16, x13, x14
divw x20, x16, x16
li x13, 19
csrrw x15, mcause, x13
fsgnjx.s f17, f13, f17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addiw x19, 8
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 13(x10)
subw x19, x19, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x19, x17, x15
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
fround.d f15, f16, rtz
csrrs x16, fflags, x0
li x10, 2415919056
c.ld x13, 0(x10)
fleq.s x17, f19, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x14
li x11, 2415919045
sb x14, 4(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fmul.d f19, f20, f16, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.d f17, f15, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x18, f19, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrci x20, fcsr, 27
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x18
fmax.d f17, f15, f13
csrrs x13, fflags, x0
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 4(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand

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