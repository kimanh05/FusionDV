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
li x13, 0xcb124d5b277cc1aa
li x14, 0x27d12f5068226d4e
li x15, 0x891a40a4e86ddbe4
li x16, 0xf531b369e9432e90
li x17, 0xa6b516379302b354
li x18, 0x6291a2a7b64c7623
li x19, 0xed527b7a9375ea9b
li x20, 0x710254c069c54a70
li x8, 0x62c14f21bc5d9727
fmv.d.x f13, x8
li x8, 0xc1b38e6550ada573
fmv.d.x f14, x8
li x8, 0xf764ceb7d5acce81
fmv.d.x f15, x8
li x8, 0xf50aa2ca73140eb4
fmv.d.x f16, x8
li x8, 0xea30da37452f08df
fmv.d.x f17, x8
li x8, 0x8684640176e0a03d
fmv.d.x f18, x8
li x8, 0x3ac60ea30529a867
fmv.d.x f19, x8
li x8, 0x709a7660a1f2a685
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xee9350a58b98cbc6
sd x10, 0(x9)
li x10, 0xe0acb57b53dab8fd
sd x10, 8(x9)
li x10, 0xff3dabe49b929d7e
sd x10, 16(x9)
li x10, 0x83f58a054d003b8d
sd x10, 24(x9)
li x10, 0xa3a084a370ac4471
sd x10, 32(x9)
li x10, 0xd25a09087b8b0bbc
sd x10, 40(x9)
li x10, 0x25e61321ecc9c847
sd x10, 48(x9)
li x10, 0xad01064e4a6f052e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fcvt.d.wu f18, x16
csrrs x14, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 6(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x20, fflags, x0
sra x18, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 12(sp)
rem x17, x17, x15
srai x14, x19, 45
li x20, -1 # SDModel boundary_value: integer boundary operand
subw x16, x20, x14
fcvt.lu.d x18, f16, rup
csrrs x17, fflags, x0
fcvt.w.s x18, f16, rne
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f17, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919043
c.lwsp x13, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmadd.s f18, f19, f20, f16, rne
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x19
fcvt.d.s f15, f13
csrrs x15, fflags, x0
c.ebreak
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x13, x18, x13
remw x14, x15, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x20
fence.i
c.ebreak
li x20, -3546230223198865465
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x20
fmadd.s f14, f20, f13, f14, rdn
csrrs x20, fflags, x0
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 0(x12)
fltq.s x16, f14, f17
csrrs x15, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 11(x10)
fence.i
sltu x16, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f19, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x16, f16, dyn
csrrs x16, fflags, x0
fence.i
li x8, 2415919037
sw x19, 7(x8)
c.sub x15, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x16, x14, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x14, x19
fence.i
fsub.d f16, f14, f20, rtz
csrrs x14, fflags, x0
fsgnjx.d f16, f13, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x15, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 11(x9)
csrrs x13, fflags, x0
remuw x15, x18, x20
fcvt.l.d x16, f14, rne
csrrs x18, fflags, x0
fence o, ior
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, -214
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
slti x13, x14, -1991
c.xor x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919064
lb x17, 1(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
srai x16, x15, 24
c.addw x14, x13
li x9, 2415919034
lbu x20, 11(x9)
c.and x13, x15
csrrsi x13, fcsr, 24
rem x18, x17, x18
fle.d x18, f17, f17
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
fadd.d f13, f20, f13, dyn
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x17
csrrsi x18, dscratch0, 7
rem x19, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, dyn
csrrs x20, fflags, x0
fadd.d f13, f13, f18, rne
csrrs x16, fflags, x0
fence.i
c.addi x13, -7
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x19, x14
c.add x18, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x13, x15, x17
fcvt.s.d f17, f15, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x20, x20, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f14, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x16, x16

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