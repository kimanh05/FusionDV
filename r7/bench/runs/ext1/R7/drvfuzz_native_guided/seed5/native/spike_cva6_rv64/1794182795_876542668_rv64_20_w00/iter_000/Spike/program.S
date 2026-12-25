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
li x13, 0x80f0f545be4dee75
li x14, 0xf718e55326e27316
li x15, 0xe472788d2d33e500
li x16, 0x887e220f61fce502
li x17, 0x426412fbb1484260
li x18, 0xc64b81ccd75e1ab9
li x19, 0x8df097b8d7e8d3bc
li x20, 0xdd3553f0d8c25515
li x8, 0xbbb2ba51295448b
fmv.d.x f13, x8
li x8, 0x2d08fec3883a2d05
fmv.d.x f14, x8
li x8, 0xf9ef5c1be2b7e5ea
fmv.d.x f15, x8
li x8, 0x611f4d8297b39791
fmv.d.x f16, x8
li x8, 0x5389d34343563eb1
fmv.d.x f17, x8
li x8, 0x50221ce05707dcb7
fmv.d.x f18, x8
li x8, 0x9a662c09d8dbf590
fmv.d.x f19, x8
li x8, 0x781e955c946b5d44
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x84c1c8efa62b3204
sd x10, 0(x9)
li x10, 0xbe3c3fb212081c25
sd x10, 8(x9)
li x10, 0x490f759b8c7f3d9
sd x10, 16(x9)
li x10, 0x9c39119cb8dd99b4
sd x10, 24(x9)
li x10, 0x7407ee063d780ef2
sd x10, 32(x9)
li x10, 0x9b60eb0f039d4ca
sd x10, 40(x9)
li x10, 0x2108afdcee4c3724
sd x10, 48(x9)
li x10, 0x9160cd698621956c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 8
fmul.d f20, f13, f13, rtz
csrrs x20, fflags, x0
fadd.s f15, f14, f14, rne
csrrs x19, fflags, x0
csrrci x20, dcsr, 22
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x19, x18
c.sub x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x14, x16
li x12, 2415919046
lhu x14, 12(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 32
fsgnj.d f15, f15, f15
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x16, x17
rem x20, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x14, mcause, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x18, x18, -1465
fcvt.s.w f14, x17, rup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x20, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x17, x13
fence.i
c.mv x16, x14
fmin.d f17, f16, f13
csrrs x13, fflags, x0
add x18, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4116591095874735352 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x15, x14
flt.s x16, f17, f13
csrrs x19, fflags, x0
c.add x16, x15
csrrci x19, frm, 0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x13, rtz
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x13, 93
li x12, 2415919065
fsw f19, 13(x12)
csrrs x17, fflags, x0
li x8, 2415919036
flw f15, 8(x8)
csrrs x15, fflags, x0
fence.i
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x16, x18
fcvt.d.l f20, x20, dyn
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 4
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x20
divu x14, x14, x20
flt.s x13, f15, f19
csrrs x14, fflags, x0
li x9, 2415919072
fsd f14, 3(x9)
csrrs x16, fflags, x0
fround.s f14, f17, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 12
sltu x17, x14, x18
fcvt.d.lu f16, x13, dyn
csrrs x18, fflags, x0
fcvt.lu.s x15, f13, rne
csrrs x15, fflags, x0
c.addiw x15, 7
fence.i
c.srli x15, 15
divuw x13, x17, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rup
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
remuw x17, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fclass.d x20, f15
csrrs x16, fflags, x0
fltq.d x14, f16, f15
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rmm
csrrs x16, fflags, x0
fmv.w.x f15, x17
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f16, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.s f13, f16, rne
csrrs x15, fflags, x0
li x17, -4763841826834743517
csrrw x14, mtval, x17
fence.i
fminm.d f14, f16, f19
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, -15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.add x15, x17
li x2, 2415919044
c.ldsp x17, 8(sp)
c.li x14, 20
mul x15, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919072
lhu x17, 13(x12)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x10)
remu x18, x16, x19
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 9(x11)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x14, x14
fence.i
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x16, x19
srai x14, x17, 1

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