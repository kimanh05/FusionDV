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
li x13, 0x1543b318c9535446
li x14, 0x34de667d4cef22c2
li x15, 0x86d200335fdab9d
li x16, 0x1c276169f22b9077
li x17, 0x2ffed738b9d05a22
li x18, 0xe65bbb5b735cc5ed
li x19, 0x7080fc2b57a0baa9
li x20, 0x3841141dd7b0c029
li x8, 0x9e0eaec604ee460e
fmv.d.x f13, x8
li x8, 0x592b47ac062f11b4
fmv.d.x f14, x8
li x8, 0x3822b8f85134c04e
fmv.d.x f15, x8
li x8, 0xe8ae6dd0a8e1a07c
fmv.d.x f16, x8
li x8, 0x8fcd2d8b5cadf903
fmv.d.x f17, x8
li x8, 0x5a161b21515f1ae1
fmv.d.x f18, x8
li x8, 0x45c8f52400b613b2
fmv.d.x f19, x8
li x8, 0xd4551ee987bf347e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1d447c098b8bc28b
sd x10, 0(x9)
li x10, 0x7fe1426426560ef9
sd x10, 8(x9)
li x10, 0xd9e7d31091a7ca7e
sd x10, 16(x9)
li x10, 0x256485007455509c
sd x10, 24(x9)
li x10, 0xf1caa22614f5907b
sd x10, 32(x9)
li x10, 0xd7259bb0aff41467
sd x10, 40(x9)
li x10, 0xc264ae0c7c0ab0b4
sd x10, 48(x9)
li x10, 0x3b78728c163bc629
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
rem x19, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 44
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 15(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919038
fsw f13, 14(x8)
csrrs x17, fflags, x0
csrrsi x17, fcsr, 26
subw x16, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x14
flt.s x19, f18, f15
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x18, 862
li x17, 1544416277685434521
csrrw x13, dscratch0, x17
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 14(x9)
fence.i
fcvt.s.l f20, x14, rup
csrrs x15, fflags, x0
fcvt.s.lu f16, x18, dyn
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x13
mulhu x13, x18, x14
fcvt.s.wu f16, x17, dyn
csrrs x20, fflags, x0
fminm.d f13, f20, f14
csrrs x15, fflags, x0
li x8, 2415919051
c.sw x14, 4(x8)
fmaxm.s f16, f17, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8510159115175567206 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmax.s f18, f19, f15
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x16
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 3(x8)
csrrs x13, fflags, x0
li x9, 2415919049
c.sw x15, 4(x9)
li x9, 2415919062
lw x17, 6(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x13
remu x17, x20, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x14, -1419
fence.i
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x20, 35
fli.d f16, -1.0
csrrs x15, fflags, x0
c.addw x13, x13
mul x13, x19, x19
li x20, 158
csrrs x15, fcsr, x20
fmv.w.x f17, x20
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x15, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 7
fence.i
fnmsub.d f15, f13, f15, f13, rne
csrrs x19, fflags, x0
xor x17, x19, x14
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 10(x9)
csrrs x18, fflags, x0
c.xor x15, x15
fcvt.s.lu f18, x20, rmm
csrrs x14, fflags, x0
li x10, 2415919035
c.sw x14, 8(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3570127435256486981 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -7233652107341251537 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x16, x15, 6
c.sub x13, x13
li x8, 2415919048
sb x14, 14(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fence.i
li x10, 2415919048
ld x18, 2(x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 11(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1489021552 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2428566567 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919037
fld f14, 7(x10)
csrrs x14, fflags, x0
li x20, 2948227716222106259
csrrw x15, instret, x20
fence.i
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x15
li x9, 2415919068
fsd f18, 14(x9)
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.w.x f13, x18
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fmsub.d f16, f13, f15, f14, rdn
csrrs x19, fflags, x0
fence.i
li x2, 2415919065
c.swsp x17, 0(sp)
fcvt.l.s x15, f14, rne
csrrs x17, fflags, x0
c.andi x13, 28
froundnx.d f14, f14, dyn
csrrs x18, fflags, x0
and x13, x13, x14
addi x14, x18, -1895
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x16, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f20, f20, f16
csrrs x19, fflags, x0
fmax.d f18, f19, f13
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f17, f16, f18, dyn # Post data-sensitive cleanup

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