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
li x13, 0xbf78a64685c2e257
li x14, 0x95c01a5b5f088448
li x15, 0x4e6b147dce09261c
li x16, 0xb8f0bffc4ddc02c7
li x17, 0xb56c2e3237dc3471
li x18, 0xc45fbace82c31a9e
li x19, 0x262edf168a93c931
li x20, 0xfee4a5a4e585ef99
li x8, 0x8195db4911bd9cd1
fmv.d.x f13, x8
li x8, 0xc407866c065fffe5
fmv.d.x f14, x8
li x8, 0x4da427f63e46966b
fmv.d.x f15, x8
li x8, 0xb21f0628d33274d
fmv.d.x f16, x8
li x8, 0x638b8b2c5cb4f008
fmv.d.x f17, x8
li x8, 0x82a8c1652fcaca02
fmv.d.x f18, x8
li x8, 0xa82fb0bbe87e60a5
fmv.d.x f19, x8
li x8, 0x505070b7e943ea58
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe47de88841fdd4e7
sd x10, 0(x9)
li x10, 0x96f105b52f2217d8
sd x10, 8(x9)
li x10, 0xe1d2ef4e333d9681
sd x10, 16(x9)
li x10, 0xff59b00980c8aeee
sd x10, 24(x9)
li x10, 0x6a2bbf1999b46e6a
sd x10, 32(x9)
li x10, 0xb6a0a0d95eab18fb
sd x10, 40(x9)
li x10, 0x7e85d3d9d365b9fb
sd x10, 48(x9)
li x10, 0xff052c223b034982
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
c.or x13, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 27
fcvt.s.lu f15, x19, rne
csrrs x19, fflags, x0
li x8, 2415919043
fld f20, 7(x8)
csrrs x14, fflags, x0
c.li x17, 25
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x19, fflags, 30
c.li x13, -4
c.and x14, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rtz
csrrs x16, fflags, x0
fsqrt.d f16, f14, rdn
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmul.d f14, f20, f20, rmm
csrrs x13, fflags, x0
c.sub x13, x13
rem x19, x14, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x2, 2415919042
c.sdsp x19, 8(sp)
fadd.s f13, f17, f16, rdn
csrrs x15, fflags, x0
feq.s x18, f14, f13
csrrs x20, fflags, x0
li x16, -5803512892445093722
csrrs x17, mtval, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x20
fence.i
fsgnj.d f17, f16, f19
csrrs x16, fflags, x0
li x15, 1091223516
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x17, dcsr, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, dyn
csrrs x15, fflags, x0
fcvt.d.lu f20, x19, dyn
csrrs x17, fflags, x0
c.slli x17, 38
fsgnjx.s f14, f13, f19
csrrs x14, fflags, x0
li x15, 32
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x13, fcsr, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919051
fsd f14, 13(x9)
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x13
fmv.d.x f14, x14
csrrs x18, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.w.s x15, f16, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltu x13, x17, x20
c.addw x13, x13
fminm.s f20, f20, f19
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f15, f16, f14
csrrs x19, fflags, x0
fminm.d f15, f16, f16
csrrs x20, fflags, x0
fence.i
csrrci x19, mscratch, 3
li x8, 2415919061
c.sd x15, 16(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 34
fcvt.wu.d x14, f16, rtz
csrrs x17, fflags, x0
divw x20, x17, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x15, x20
li x9, 2415919064
fsw f16, 11(x9)
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x20
rem x14, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
xori x15, x17, 145
fcvt.d.w f20, x17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f17, f14, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x17, x13, x16
fence.i
fmsub.s f14, f13, f15, f18, dyn
csrrs x15, fflags, x0
fcvt.s.wu f19, x16, rne
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x16
li x9, 2415919069
sh x15, 8(x9)
sltiu x18, x13, -84
li x12, 2415919032
c.sw x13, 12(x12)
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, rdn
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x20, -1229
mulhu x15, x19, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 37
li x11, 2415919053
fsw f17, 2(x11)
csrrs x17, fflags, x0
fcvt.d.wu f15, x14
csrrs x15, fflags, x0
fmv.x.w x18, f15
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x19, x16, 58
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x17
fence.i
remuw x15, x18, x15
fmadd.s f17, f17, f16, f16, rne
csrrs x18, fflags, x0
flt.d x17, f14, f16
csrrs x15, fflags, x0
fsgnjx.s f16, f18, f19
csrrs x16, fflags, x0
mulhu x15, x13, x13
li x12, 2415919032
c.ld x15, 16(x12)
fence.i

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