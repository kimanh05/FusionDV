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
li x13, 0x619698934301ad80
li x14, 0x4a346b674db60e1e
li x15, 0xe8df4fc23d417053
li x16, 0x4a1876b2a813e6f4
li x17, 0xd3d9721aa95b09cb
li x18, 0xb8aeb3dd521b8a00
li x19, 0xe348150cb9b0e01
li x20, 0x860e89b70a6a82a3
li x8, 0x5872bdc3218aecfd
fmv.d.x f13, x8
li x8, 0x2331dc54b3383726
fmv.d.x f14, x8
li x8, 0x5d3b9f48d82d7234
fmv.d.x f15, x8
li x8, 0x7965fb6b94b3ec85
fmv.d.x f16, x8
li x8, 0x2c224ebc95534186
fmv.d.x f17, x8
li x8, 0x4066e4875ccd7955
fmv.d.x f18, x8
li x8, 0x4f21457e00929a3f
fmv.d.x f19, x8
li x8, 0xb15f0cbaac496e45
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4149892bf7fa44ec
sd x10, 0(x9)
li x10, 0x20746d9d0d3cf8ba
sd x10, 8(x9)
li x10, 0xcd57ae849c5fbbc6
sd x10, 16(x9)
li x10, 0x4985439fe555bb93
sd x10, 24(x9)
li x10, 0x49e0f904f837517d
sd x10, 32(x9)
li x10, 0xbd01fc640c476283
sd x10, 40(x9)
li x10, 0x69419ecc82e56f2c
sd x10, 48(x9)
li x10, 0x3cbadb1fe794f8de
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
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x8)
srai x13, x18, 26
fcvt.w.d x16, f17, rup
csrrs x16, fflags, x0
li x9, 2415919046
lw x17, 3(x9)
csrrsi x14, fflags, 24
li x8, 2415919036
fld f18, 1(x8)
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x16, -301
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 32
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f14, f19, f16
csrrs x15, fflags, x0
fmaxm.d f18, f19, f17
csrrs x19, fflags, x0
sub x16, x20, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x16, x18, 526
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x14, x16
fcvt.d.w f14, x16
csrrs x20, fflags, x0
fence iorw, rw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919035
c.lw x13, 8(x11)
fcvt.s.lu f18, x17, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f18, f19, f20, f16, rmm
csrrs x18, fflags, x0
fence.i
fsgnj.s f16, f13, f13
csrrs x19, fflags, x0
fcvt.d.wu f17, x18
csrrs x17, fflags, x0
li x12, 2415919070
c.lw x13, 12(x12)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 7(x11)
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x20, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 2(x12)
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x8)
fence.i
fence.i
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x17, 1
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
slt x20, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.wu f15, x13, rup
csrrs x14, fflags, x0
li x2, 2415919062
c.swsp x19, 4(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
fli.s f20, 0.375
csrrs x17, fflags, x0
slli x18, x15, 6
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x16
sltu x15, x20, x15
fleq.s x19, f14, f17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rtz
csrrs x20, fflags, x0
feq.d x14, f20, f20
csrrs x13, fflags, x0
c.slli x13, 39
fle.d x16, f13, f15
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x19, x20, 22
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
c.li x19, -4
fmsub.s f17, f20, f17, f14, rdn
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x13, x20
remw x13, x18, x19
fmv.d.x f20, x20
csrrs x19, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -742246808400959924
csrrs x15, cycle, x16
fence.i
fmax.d f18, f20, f20
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x16, x15
fmv.x.d x18, f19
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f19, x17, rup
csrrs x13, fflags, x0
remu x15, x17, x19
subw x16, x15, x13
divuw x18, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x14, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x19, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x15
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
mulhu x20, x18, x17
fence.i
li x12, 2415919058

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