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
li x13, 0x958391d1cb82fb59
li x14, 0xab733615568d55c7
li x15, 0xa017de82b7293d1d
li x16, 0x6cef419361692a74
li x17, 0xa4216972a1d8e000
li x18, 0xec0f5ca8ba042556
li x19, 0xf665c3cc9ec2fef6
li x20, 0xe8e87ad83984b2b2
li x8, 0x5478c316c09a3a82
fmv.d.x f13, x8
li x8, 0xd42cb8068172715f
fmv.d.x f14, x8
li x8, 0x7c3b55f38fdd8b18
fmv.d.x f15, x8
li x8, 0xaddac9ecc80281ad
fmv.d.x f16, x8
li x8, 0x56044dfefc7aa7a0
fmv.d.x f17, x8
li x8, 0xaf561f65b1540b80
fmv.d.x f18, x8
li x8, 0xc0a0963a74614b9
fmv.d.x f19, x8
li x8, 0xd193f68030a1558d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa30ab89b423bd49b
sd x10, 0(x9)
li x10, 0xc64101c7951dd297
sd x10, 8(x9)
li x10, 0x84c0d6c90a3f403f
sd x10, 16(x9)
li x10, 0x7b4161141cbf3672
sd x10, 24(x9)
li x10, 0x81ed7841decd5639
sd x10, 32(x9)
li x10, 0x980edec201a0df81
sd x10, 40(x9)
li x10, 0x24d552f9fefd7d4b
sd x10, 48(x9)
li x10, 0x793b2008b00a2b65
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
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x20, -417
c.and x13, x14
li x13, 1073977932
csrrc x13, dcsr, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x17, f15, f16
csrrs x16, fflags, x0
fli.s f18, 0x1.0p-16
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x13, x15, -1767
fmin.s f13, f14, f14
csrrs x15, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x9)
li x10, 2415919041
lh x16, 14(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
li x2, 2415919068
c.ldsp x20, 16(sp)
fmin.s f16, f17, f17
csrrs x13, fflags, x0
srlw x16, x20, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 29
fence.i
c.sub x15, x14
fence.i
fence.i
mulhsu x15, x14, x16
c.addi16sp sp, 16
fsgnjx.s f19, f19, f16
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x19, 12
fclass.s x18, f19
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x16, rup
csrrs x19, fflags, x0
fmv.w.x f17, x16
csrrs x13, fflags, x0
li x11, 2415919053
fsw f18, 12(x11)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -7944297467405060696 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmax.s f19, f16, f16
csrrs x16, fflags, x0
li x18, 12
csrrw x15, mcause, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919045
fsd f18, 6(x11)
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
rem x19, x13, x16
sllw x18, x20, x17
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x8, 2415919036
sw x16, 3(x8)
csrrci x13, mtval, 30
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x19, x15
fminm.s f17, f20, f15
csrrs x18, fflags, x0
fltq.s x16, f13, f15
csrrs x13, fflags, x0
fsgnjx.s f17, f20, f14
csrrs x14, fflags, x0
mulhsu x16, x16, x19
fcvt.s.w f19, x19, rmm
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x19, fflags, x0
fence.i
fsgnjn.d f14, f20, f20
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 19
fli.d f18, -1.0
csrrs x14, fflags, x0
fleq.s x13, f17, f18
csrrs x17, fflags, x0
fsqrt.d f20, f17, rtz
csrrs x16, fflags, x0
fsgnjn.d f19, f18, f13
csrrs x13, fflags, x0
rem x18, x20, x20
fence.i
fence.i
fdiv.s f17, f16, f18, rup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x19, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x19
fence.i
fmin.d f20, f15, f14
csrrs x20, fflags, x0
fcvt.lu.d x13, f19, rup
csrrs x18, fflags, x0
c.addi x18, 19
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 9(x9)
li x12, 2415919047
sh x19, 1(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 3
fsqrt.s f17, f16, rup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x17
and x19, x17, x15
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 5(x9)
fadd.d f17, f20, f15, rmm
csrrs x18, fflags, x0
divu x20, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f20, f20, f17, f14, rne
csrrs x19, fflags, x0
fleq.d x15, f20, f17
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x15, x14
div x16, x17, x16
fence.i
fcvt.s.d f20, f14, rup
csrrs x20, fflags, x0
fsqrt.d f18, f19, rmm
csrrs x13, fflags, x0
addw x20, x18, x17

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