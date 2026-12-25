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
li x13, 0x87970d942f12a21c
li x14, 0x5945dbb58b2ed85d
li x15, 0x5b467566b717046f
li x16, 0x89d771bd8317537a
li x17, 0x69b4b16569a49ba5
li x18, 0x7f596f1b8abd67f9
li x19, 0x9234b8fcf472bb97
li x20, 0x354cd240eb8ceaf
li x8, 0x12b4b2188c297081
fmv.d.x f13, x8
li x8, 0x78a5db637aa6c148
fmv.d.x f14, x8
li x8, 0x81062b0b1a9016fd
fmv.d.x f15, x8
li x8, 0x128d2c5574ffbdfd
fmv.d.x f16, x8
li x8, 0xf1e75e15c8bfd248
fmv.d.x f17, x8
li x8, 0x170b8383edafcacc
fmv.d.x f18, x8
li x8, 0xa143eaf20aa56a34
fmv.d.x f19, x8
li x8, 0x5b2e968b8bc41b7c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xded3ab05b20c5be
sd x10, 0(x9)
li x10, 0x7631f41a835bdc5f
sd x10, 8(x9)
li x10, 0xec66d8c188d193f9
sd x10, 16(x9)
li x10, 0xf4c44e65f3a6f4de
sd x10, 24(x9)
li x10, 0x929cee3e1662a279
sd x10, 32(x9)
li x10, 0x8875ac82094616a3
sd x10, 40(x9)
li x10, 0xf6c8d67f7ff19c49
sd x10, 48(x9)
li x10, 0x7fe9aef7e31e1788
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
fltq.s x14, f16, f19
csrrs x19, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 4(sp)
fence.i
li x8, 2415919066
fsd f18, 11(x8)
csrrs x14, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 10(x9)
fsgnjx.s f14, f19, f16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x17
flt.s x15, f19, f16
csrrs x17, fflags, x0
fence.i
fence.i
xori x20, x19, 478
fli.s f13, 1.25
csrrs x16, fflags, x0
csrrci x16, dcsr, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f20, x20, dyn
csrrs x15, fflags, x0
li x12, 2415919059
lw x20, 8(x12)
c.srli x14, 31
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x17
fcvt.wu.d x19, f15, dyn
csrrs x16, fflags, x0
fcvt.wu.d x14, f14, rup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 10(x12)
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x15
feq.d x14, f20, f17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919049
c.ldsp x15, 8(sp)
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
c.addi x17, 19
remuw x19, x15, x14
li x2, 2415919063
c.ldsp x19, 8(sp)
c.addi16sp sp, 16
sll x20, x14, x19
csrrwi x19, cycle, 27
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 4(x12)
fcvt.d.l f15, x13, dyn
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 24
li x2, 2415919042
c.lwsp x20, 12(sp)
fsqrt.s f16, f18, dyn
csrrs x13, fflags, x0
fence.i
divw x14, x20, x17
fle.s x17, f17, f14
csrrs x16, fflags, x0
slt x17, x20, x18
fcvt.l.d x18, f15, rtz
csrrs x14, fflags, x0
addw x13, x18, x17
fclass.s x16, f18
csrrs x14, fflags, x0
fence.i
lui x13, 925696
fminm.d f13, f13, f16
csrrs x16, fflags, x0
div x14, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x14
c.mv x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x13, x20, x13
fence.i
andi x16, x20, 2007
fminm.d f16, f14, f20
csrrs x13, fflags, x0
li x11, 2415919043
c.ld x13, 16(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x17, x14, -107
fltq.s x19, f15, f17
csrrs x14, fflags, x0
fcvt.s.lu f20, x17, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x19
fmv.x.d x13, f20
csrrs x16, fflags, x0
fsqrt.d f20, f20, rdn
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
srai x14, x15, 58
fmv.w.x f15, x18
csrrs x19, fflags, x0
c.ebreak
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 16(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f17, f13, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6478048233378750853 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4579613977598925620 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x13
c.or x15, x13
li x8, 2415919054
c.sw x14, 0(x8)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 13(x8)
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f14, f18, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0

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