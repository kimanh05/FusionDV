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
li x13, 0x8f9cae537df8b719
li x14, 0xcb0d95cde562828f
li x15, 0xfef6cdbd6c98940d
li x16, 0xa83e254a94e87e04
li x17, 0x9adfff1f9f746159
li x18, 0x85a46d6addd45d9e
li x19, 0x9dd5c2764b101a7
li x20, 0x68cf7e02ade8316e
li x8, 0x63012cef42469f64
fmv.d.x f13, x8
li x8, 0x88091176eede05d4
fmv.d.x f14, x8
li x8, 0x8f0b3d851e6c2ac6
fmv.d.x f15, x8
li x8, 0x719523d3663281ab
fmv.d.x f16, x8
li x8, 0xd0cf42e96be87ce5
fmv.d.x f17, x8
li x8, 0x18348dee1db13de7
fmv.d.x f18, x8
li x8, 0x6944a31e897baa93
fmv.d.x f19, x8
li x8, 0x3fbfe3a111992fb7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53f2e07eaf88c4e6
sd x10, 0(x9)
li x10, 0x308732a7bdf1c6f5
sd x10, 8(x9)
li x10, 0xc7ee4c15805ae3ed
sd x10, 16(x9)
li x10, 0xd0724f25417f47a7
sd x10, 24(x9)
li x10, 0xe427cd8bbadf9790
sd x10, 32(x9)
li x10, 0x52ba72d621aa4bb3
sd x10, 40(x9)
li x10, 0x108357b6093b7704
sd x10, 48(x9)
li x10, 0x1fb1128a0b0a7239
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
fli.s f18, 1.25
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8440790083426412730 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -1276634841991945954 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f13, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
fround.d f20, f13, rup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f20, inf
csrrs x13, fflags, x0
fadd.s f19, f18, f14, rne
csrrs x14, fflags, x0
fence.i
addw x17, x18, x13
remuw x19, x19, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x20, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x20
li x20, 24
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x14, fflags, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x19, x15, x19
csrrsi x19, dpc, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.d f16, f14, f14
csrrs x19, fflags, x0
fleq.d x15, f19, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x19, f18, f14
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x17, -1501
fsub.s f13, f20, f20, rne
csrrs x14, fflags, x0
fmaxm.s f14, f14, f17
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, dyn
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fsgnj.s f15, f18, f17
csrrs x16, fflags, x0
rem x14, x18, x20
csrrci x20, fflags, 12
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f16, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x15
fclass.d x13, f19
csrrs x17, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 16(x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, 13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x13
li x12, 2415919033
c.sw x14, 8(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x13
csrrsi x15, time, 15
fence.i
li x8, 2415919042
sd x19, 15(x8)
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 6(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x18, x14, x15
fli.d f20, 0.4375
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x19, x18, x16
li x2, 2415919036
c.swsp x14, 12(sp)
fleq.s x15, f17, f19
csrrs x16, fflags, x0
fence w, rw
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 5(x9)
fence.i
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x15, x16
fcvt.d.w f15, x14
csrrs x19, fflags, x0
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x12)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
fclass.d x19, f13
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x13, x15
fclass.d x16, f14
csrrs x19, fflags, x0
fence.i
remu x13, x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919049
c.lw x14, 0(x9)
slt x13, x18, x14
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 4(sp)
mulw x15, x13, x15
mulhu x19, x13, x17
sllw x20, x13, x13
fround.s f14, f16, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1775349565 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3426459228 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
sltu x15, x19, x20
fclass.s x18, f14
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x10)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 4(x9)
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x18, x15, 923
c.lui x20, 0xa
fnmadd.s f13, f15, f19, f19, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
c.add x13, x16
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 16(x9)
csrrs x20, fflags, x0
fcvt.s.lu f16, x16, dyn
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
xor x18, x19, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x19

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