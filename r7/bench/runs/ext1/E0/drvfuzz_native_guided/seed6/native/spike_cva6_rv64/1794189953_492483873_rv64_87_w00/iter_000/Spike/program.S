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
li x13, 0x19c0edf632154e29
li x14, 0x61a823e6e5555a32
li x15, 0x92473ada963ba71a
li x16, 0x2fdbbbc3f4273eba
li x17, 0x57fe224b1a1b54d4
li x18, 0x3e35853c4da8ff94
li x19, 0xe0946ccdf283fad2
li x20, 0xf99250ffed900c5a
li x8, 0x2bfc3ad12c72111a
fmv.d.x f13, x8
li x8, 0x6ebf4e42d9d3d099
fmv.d.x f14, x8
li x8, 0x4709387cff74721b
fmv.d.x f15, x8
li x8, 0xcf2b41125080b575
fmv.d.x f16, x8
li x8, 0x58f0dd37ef847af
fmv.d.x f17, x8
li x8, 0xbfd4aa7ed7fc329c
fmv.d.x f18, x8
li x8, 0xabb83c5ef4b19869
fmv.d.x f19, x8
li x8, 0x481cf24724265ceb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc6a11e113cb34507
sd x10, 0(x9)
li x10, 0x4306f586c0040d9b
sd x10, 8(x9)
li x10, 0xf836713712b1c242
sd x10, 16(x9)
li x10, 0x6d059030863753e1
sd x10, 24(x9)
li x10, 0x248a93fe20f231db
sd x10, 32(x9)
li x10, 0x31c763364a4ba282
sd x10, 40(x9)
li x10, 0x98d4e37621dae08f
sd x10, 48(x9)
li x10, 0xbef8f4ea0b318462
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8228115791172443015 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8083051892339354194 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -1701
fcvt.lu.s x16, f13, rtz
csrrs x17, fflags, x0
li x12, 2415919043
lwu x16, 10(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 13(x12)
csrrs x20, fflags, x0
fmax.s f20, f16, f20
csrrs x20, fflags, x0
srai x15, x17, 28
sub x18, x18, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f15, f13, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.wu.s x19, f14, rne
csrrs x16, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x13, x13
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, -9223372036854775783
csrrc x18, mcause, x15
addw x20, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2587420331 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2378807698 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f18, nan
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x15
fsgnjx.d f14, f20, f15
csrrs x13, fflags, x0
fsqrt.d f13, f14, rmm
csrrs x15, fflags, x0
li x11, 2415919070
lwu x17, 6(x11)
fcvt.l.d x15, f17, rup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, rmm
csrrs x15, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x15, x15
c.xor x14, x15
fmaxm.s f17, f20, f17
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fence.i
c.mv x20, x17
sub x19, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
fsub.s f18, f15, f18, rmm
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, dyn
csrrs x13, fflags, x0
fence.i
fence.i
fence.i
fminm.d f13, f20, f19
csrrs x17, fflags, x0
div x15, x13, x13
rem x19, x18, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f14, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f17, inf
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x15, x16
fminm.s f17, f18, f13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 48
c.lui x20, 0x10
lui x19, 724992
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 15(x11)
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f19, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919069
sw x17, 14(x12)
li x2, 2415919063
c.lwsp x16, 16(sp)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x19
fsgnjn.d f16, f16, f13
csrrs x14, fflags, x0
li x11, 2415919060
fsd f14, 12(x11)
csrrs x13, fflags, x0
fmv.w.x f17, x18
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divu x14, x17, x18
lui x18, 286720
fclass.d x16, f14
csrrs x13, fflags, x0
mulw x17, x13, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.or x15, x14
c.or x13, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f15, x18, rdn
csrrs x17, fflags, x0
divuw x19, x18, x17
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 1(x8)
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x14, x14
fmin.s f14, f20, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13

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