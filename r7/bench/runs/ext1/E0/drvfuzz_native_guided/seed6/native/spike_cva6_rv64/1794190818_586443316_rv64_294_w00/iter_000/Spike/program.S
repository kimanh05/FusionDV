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
li x13, 0xd27a0ec250d943ac
li x14, 0x6e3a623db8f8d03a
li x15, 0xa60323695bdedc3c
li x16, 0x4088c2ca3dfa64f1
li x17, 0x3f5c5124518cfd84
li x18, 0x6560da6ab2c222f4
li x19, 0xcb1025af697a62a4
li x20, 0xb572bc26d17e13ba
li x8, 0x2403efe909acfa3f
fmv.d.x f13, x8
li x8, 0xf480d76d54bfb34a
fmv.d.x f14, x8
li x8, 0x6369693c6219d1d2
fmv.d.x f15, x8
li x8, 0xb6e60e9780be13ba
fmv.d.x f16, x8
li x8, 0x2f58d1d57f165b9e
fmv.d.x f17, x8
li x8, 0x6ad48b672b77d537
fmv.d.x f18, x8
li x8, 0xb8d728f01d74731d
fmv.d.x f19, x8
li x8, 0x3867846060de18a4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x17cae496736b3fe8
sd x10, 0(x9)
li x10, 0x6b13669bb6939234
sd x10, 8(x9)
li x10, 0x158a4d3748c4801a
sd x10, 16(x9)
li x10, 0x51e43333e4d19a8a
sd x10, 24(x9)
li x10, 0x35b535e63698f93f
sd x10, 32(x9)
li x10, 0xb2316194538bd117
sd x10, 40(x9)
li x10, 0x3a4960506583d573
sd x10, 48(x9)
li x10, 0xbc93a46ef75555eb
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x17, x16, x13
csrrwi x15, mcause, 6
fmsub.d f16, f13, f16, f15, dyn
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x20
flt.s x15, f13, f20
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x15, fflags, x0
fence.i
fcvt.d.w f13, x16
csrrs x13, fflags, x0
c.li x15, -9
divuw x14, x16, x16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x18, f15, f13
csrrs x19, fflags, x0
fcvt.lu.s x13, f17, dyn
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x20, x17, x17
remu x16, x14, x17
fsgnj.s f17, f19, f18
csrrs x19, fflags, x0
fcvt.lu.d x14, f20, rmm
csrrs x19, fflags, x0
fcvt.d.w f19, x13
csrrs x18, fflags, x0
fcvt.d.wu f13, x18
csrrs x19, fflags, x0
fcvt.s.w f19, x16, dyn
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
and x15, x14, x19
c.lui x13, 0xfffe3
fcvt.s.lu f19, x19, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 4(x8)
fence.i
c.li x14, 9
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x15, x13
c.sub x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
fli.d f14, nan
csrrs x14, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x16, x15, -1267
li x17, -133436100598254140
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x14, mtval, x17
fcvt.w.s x16, f14, rne
csrrs x15, fflags, x0
slti x16, x19, 258
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3147472054 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2010908148 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f15, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x14, x14, x16
li x11, 2415919056
fsw f14, 14(x11)
csrrs x15, fflags, x0
fmadd.d f20, f19, f13, f15, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f19, x16, rup
csrrs x16, fflags, x0
addiw x18, x13, -959
divu x13, x13, x13
froundnx.s f15, f18, rmm
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x15, dscratch0, 2
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x15
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x17, x13
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 14(x9)
subw x19, x16, x20
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x18, x18
remu x20, x17, x17
fence.i
fence.i
addiw x19, x14, 36
li x12, 2415919060
c.sd x13, 0(x12)
csrrci x18, mtval2, 15
li x8, 2415919071
lbu x17, 8(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
ori x19, x20, 1459
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fadd.d f15, f19, f16, dyn
csrrs x20, fflags, x0
fmv.x.d x15, f18
csrrs x19, fflags, x0
c.li x13, 19
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x20, x14
fence.i
c.addw x13, x13
froundnx.s f17, f20, dyn
csrrs x20, fflags, x0
c.addiw x16, -3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x20, f13, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x20
fcvt.d.l f19, x19, dyn
csrrs x19, fflags, x0
mul x19, x14, x15
mul x18, x13, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14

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