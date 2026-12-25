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
li x13, 0x94b15896c0f9b96c
li x14, 0xd0567019455d9bf
li x15, 0x9c94937a92a29b8c
li x16, 0xbdb0a52e9c5d7479
li x17, 0xbdbffeb1d0f784c5
li x18, 0x5c2fb3a27e1e2c9a
li x19, 0x5812ad31f3529d53
li x20, 0x3f81b3d492ebf316
li x8, 0xbd9cce47621f56db
fmv.d.x f13, x8
li x8, 0xc6289ed3026c2a4e
fmv.d.x f14, x8
li x8, 0xd49142a477996ee4
fmv.d.x f15, x8
li x8, 0xf9cade3ebc2c7d3c
fmv.d.x f16, x8
li x8, 0xd8c0b9745038cc6c
fmv.d.x f17, x8
li x8, 0x2374325aece235b
fmv.d.x f18, x8
li x8, 0xa593075aea99e0ab
fmv.d.x f19, x8
li x8, 0x3b844b7ce7e8c0bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x242a6392db47f313
sd x10, 0(x9)
li x10, 0x9b8a191ba2ca0bf
sd x10, 8(x9)
li x10, 0x24788fc414f3f221
sd x10, 16(x9)
li x10, 0x407597ff28b25407
sd x10, 24(x9)
li x10, 0xc4df5df9fcff1098
sd x10, 32(x9)
li x10, 0x52fbd3896acafcd8
sd x10, 40(x9)
li x10, 0x87d662d08a1f04d4
sd x10, 48(x9)
li x10, 0xb6d6b8f7ffdc6f5c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.s.d f16, f18, rup
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sllw x13, x16, x14
fle.d x19, f19, f20
csrrs x17, fflags, x0
fltq.d x14, f14, f16
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x13, x16, 23
li x2, 2415919042
c.ldsp x16, 0(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x19, x18
csrrwi x20, fcsr, 29
fmaxm.s f14, f16, f19
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x12, 2415919047
ld x20, 0(x12)
fdiv.s f19, f17, f16, rmm
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x13, x13
li x10, 2415919053
fld f18, 10(x10)
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919046
sb x17, 1(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x20
mulw x18, x19, x15
fence.i
div x17, x20, x13
li x18, 20
csrrs x14, mcause, x18
mulhu x16, x20, x13
fmv.w.x f17, x18
csrrs x20, fflags, x0
fround.s f17, f18, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.wu f20, x15
csrrs x16, fflags, x0
fcvt.wu.d x16, f19, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fadd.d f14, f15, f15, dyn
csrrs x15, fflags, x0
csrrci x13, instret, 10
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f20, f19, f17, rdn
csrrs x15, fflags, x0
fli.d f19, 0x1.0p-8
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.d f14, f13, f15, dyn
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x17
sraiw x19, x20, 26
fence.i
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
fnmsub.s f13, f20, f16, f16, rne
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2125020653 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3087807480 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x9)
c.add x18, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -26
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmsub.s f18, f18, f16, f16, rtz
csrrs x13, fflags, x0
fcvt.s.w f14, x19, rup
csrrs x18, fflags, x0
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f18, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x18, x19
fltq.d x16, f15, f19
csrrs x13, fflags, x0
fli.s f18, 1.75
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 61
fcvt.l.d x13, f15, rup
csrrs x20, fflags, x0
fence.i
fence.i
fence.i
mul x13, x15, x18
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 4(x9)
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -8622580932145914324 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -1831544988122551320 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x17, x16, x20
slliw x18, x15, 21
fcvt.s.lu f14, x16, rne
csrrs x16, fflags, x0
fmaxm.d f14, f16, f19
csrrs x14, fflags, x0
li x11, 2415919062
lbu x19, 2(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x16
c.slli x16, 13
divu x15, x16, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x15
fence.i
fence.i
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x15, x19
fminm.s f16, f20, f20
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919051
c.lwsp x18, 12(sp)
fence.i
li x20, -6109097638333762824
csrrw x16, dpc, x20
csrrci x14, fflags, 6
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x15, fflags, x0
fsqrt.d f19, f13, dyn
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x18, x15
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 12(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x16, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 56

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