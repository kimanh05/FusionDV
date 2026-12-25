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
li x13, 0xec2c273d278029b1
li x14, 0xcc0e15db38f6788c
li x15, 0x849c8bffb814bb0b
li x16, 0x6af0ff13dbbb1ce4
li x17, 0xa150fdcbb3c64684
li x18, 0xd0c356e4cfae85f9
li x19, 0x60ebcd716ad3b069
li x20, 0x4676a30c5fba85ac
li x8, 0xb16f6363aa504f3e
fmv.d.x f13, x8
li x8, 0xebef39371336715f
fmv.d.x f14, x8
li x8, 0xe9167eb840eaf8df
fmv.d.x f15, x8
li x8, 0x5712e16a8b7fe988
fmv.d.x f16, x8
li x8, 0x148462496798b245
fmv.d.x f17, x8
li x8, 0x9f20a5ecb6f4d5a6
fmv.d.x f18, x8
li x8, 0x4140fca292f6b50d
fmv.d.x f19, x8
li x8, 0xf2bc559a97e7d4fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x43e76a5132d50742
sd x10, 0(x9)
li x10, 0x83ecea7ffd0f8e57
sd x10, 8(x9)
li x10, 0x4f4ddadc06cb6527
sd x10, 16(x9)
li x10, 0x6b115c3a4bb19302
sd x10, 24(x9)
li x10, 0x520a5a53572b6e9a
sd x10, 32(x9)
li x10, 0xc1e2d83ed0fbce0d
sd x10, 40(x9)
li x10, 0xbc4b2d7b4e85bdc3
sd x10, 48(x9)
li x10, 0xcd90390f29a10f12
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x16, 860160
fcvt.lu.s x14, f14, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x13, x18
li x11, 2415919061
flw f15, 9(x11)
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 519622513 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3773201638 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x16, f19, rne
csrrs x20, fflags, x0
fli.s f13, 32768.0
csrrs x20, fflags, x0
fdiv.s f18, f13, f19, rmm
csrrs x15, fflags, x0
c.nop
fcvt.w.d x20, f19, rtz
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f13, f19, f15, rdn
csrrs x18, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fence.i
fsgnjn.s f14, f20, f20
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6655434368544480040 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -945797206447154758 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x18, f20, f20
csrrs x14, fflags, x0
fltq.d x20, f16, f20
csrrs x18, fflags, x0
fmaxm.s f18, f16, f13
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f18, x18
csrrs x14, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
slti x17, x18, 1150
fleq.d x17, f20, f14
csrrs x18, fflags, x0
rem x19, x15, x14
csrrwi x17, fcsr, 31
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x19, x17, x15
li x11, 2415919060
lwu x18, 13(x11)
divuw x13, x15, x15
remw x16, x14, x18
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
c.slli x19, 44
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f16, x16
csrrs x20, fflags, x0
fsgnjx.s f16, f15, f16
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x16
c.andi x13, 28
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f18, f20, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.s f17, f17, f17
csrrs x16, fflags, x0
remu x15, x17, x14
lui x17, 700416
li x8, 2415919058
sd x20, 11(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x16, x18
fsgnj.d f13, f17, f18
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x18
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x19, x14
mulh x18, x18, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x20, -457
fmin.d f13, f17, f16
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x14
c.add x15, x15
li x12, 2415919055
lwu x16, 5(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rne
csrrs x13, fflags, x0
fence.i
fence.i
slt x18, x16, x17
fence.i
divw x20, x16, x16
fence.i
csrrwi x20, dscratch1, 9
c.nop
li x13, 136
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, fcsr, x13
subw x15, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
xori x15, x17, -398
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 16(x10)
remuw x15, x17, x18
csrrwi x17, fcsr, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f19, f13, f13
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 21
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fmaxm.d f15, f20, f13
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, 15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup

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