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
li x13, 0x82b7c2ac2c1e3ec9
li x14, 0xa87edf253f5b1700
li x15, 0x9e62e800c027f679
li x16, 0x56492ddb02c56ced
li x17, 0x3e1622b1ce11b07b
li x18, 0xc3984f604f4210b2
li x19, 0x69d29b2ba3907f27
li x20, 0x4535aef1be927449
li x8, 0x28c97a08bd5c9bf7
fmv.d.x f13, x8
li x8, 0x1a29969f3fc73687
fmv.d.x f14, x8
li x8, 0x99abee41d458fe3b
fmv.d.x f15, x8
li x8, 0xfd7dcdf64a22dc13
fmv.d.x f16, x8
li x8, 0x2764b86daca6d8df
fmv.d.x f17, x8
li x8, 0xe9629f13c052df8c
fmv.d.x f18, x8
li x8, 0xa577926a70b71314
fmv.d.x f19, x8
li x8, 0x9d4f84c2507bb3e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8f52c75cb9bb10a2
sd x10, 0(x9)
li x10, 0xcde6ecb7c9e13262
sd x10, 8(x9)
li x10, 0x8b0ae07e2d050ce0
sd x10, 16(x9)
li x10, 0x7ae598bfb462f86a
sd x10, 24(x9)
li x10, 0xb800dc3fa3b00c
sd x10, 32(x9)
li x10, 0x49eee76e545a906d
sd x10, 40(x9)
li x10, 0xe076ae0cea04bfca
sd x10, 48(x9)
li x10, 0x290a737970dbb0df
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
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 8(x11)
csrrs x14, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 15(x11)
csrrs x17, fflags, x0
fnmadd.s f14, f17, f13, f13, rdn
csrrs x15, fflags, x0
fence.i
fle.s x14, f15, f14
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
and x17, x20, x13
flt.s x17, f20, f17
csrrs x13, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 5(x12)
fence.i
fcvt.l.s x13, f15, rne
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fnmadd.s f16, f15, f13, f17, dyn
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, dyn
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x15
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 6(x11)
fcvt.s.lu f13, x14, rtz
csrrs x14, fflags, x0
c.mv x20, x16
fcvt.d.s f18, f15
csrrs x13, fflags, x0
subw x14, x15, x18
fcvt.d.wu f13, x16
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fle.d x13, f17, f19
csrrs x16, fflags, x0
fence.i
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x11)
fround.s f13, f13, dyn
csrrs x15, fflags, x0
mulhsu x14, x15, x19
li x12, 2415919062
sd x20, 5(x12)
fminm.s f19, f17, f20
csrrs x13, fflags, x0
fence.i
divu x19, x13, x16
fadd.d f15, f13, f20, rup
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 8(x10)
fli.s f19, 0x1.0p-15
csrrs x13, fflags, x0
fence.i
c.lui x20, 0xfffe9
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x13, x17
fli.d f17, 1.75
csrrs x14, fflags, x0
fcvt.wu.d x20, f13, dyn
csrrs x14, fflags, x0
fle.s x20, f16, f15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x15, x13, x16
fmin.d f13, f15, f20
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x20, x18, 1540
fnmsub.s f16, f17, f17, f14, rup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltiu x16, x14, 438
c.and x15, x14
divw x16, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f14, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x15, x15, x15
fsgnjn.s f13, f16, f14
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x15
c.andi x15, 9
fence.i
subw x18, x20, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x15
fence.i
sltu x20, x15, x16
fcvt.wu.d x15, f20, rdn
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x17, 29
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x18
li x2, 2415919072
c.swsp x19, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x16, x20, x18
c.li x18, -13
fminm.d f18, f18, f14
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f19, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919045
c.lw x14, 0(x9)
li x10, 2415919038
c.sw x14, 8(x10)
fleq.d x15, f13, f13
csrrs x13, fflags, x0
fminm.d f19, f16, f15
csrrs x17, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addi x13, 13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x16, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f20, x16, rmm
csrrs x16, fflags, x0
csrrci x16, time, 28
remw x20, x20, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
csrrwi x15, frm, 24
c.subw x15, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup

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