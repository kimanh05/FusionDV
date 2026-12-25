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
li x13, 0x1d4e18e9b4e05db3
li x14, 0x540a067b0fda55de
li x15, 0xe8aa5d831b77674
li x16, 0xa061b5fb9c801007
li x17, 0xb77d5a4cf1bc4fa7
li x18, 0xff9768b0f0b70157
li x19, 0xcec506bfe654a2a8
li x20, 0xe6bed1d7d9a51eaf
li x8, 0x1397a76c85c22fd8
fmv.d.x f13, x8
li x8, 0x11cc42e3c1ede92e
fmv.d.x f14, x8
li x8, 0xd978db277e2f16af
fmv.d.x f15, x8
li x8, 0xbf2fa1baccba32ef
fmv.d.x f16, x8
li x8, 0xe55d70ed4a4b5ea4
fmv.d.x f17, x8
li x8, 0xa00874b933ada460
fmv.d.x f18, x8
li x8, 0x5d1d057128b0cf4b
fmv.d.x f19, x8
li x8, 0x5890f9bbf48b2bc6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x811057a2e20cb33a
sd x10, 0(x9)
li x10, 0x230f03feaf09083a
sd x10, 8(x9)
li x10, 0x9d5f84764d9319bf
sd x10, 16(x9)
li x10, 0x33ccd3c838e49a36
sd x10, 24(x9)
li x10, 0xbb1d268b817db46e
sd x10, 32(x9)
li x10, 0x11dfb8b1f8f602ef
sd x10, 40(x9)
li x10, 0xe35399d95f9d4a0e
sd x10, 48(x9)
li x10, 0xdfb2485b2c75b604
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x19, x14, x13
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 1(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, dyn
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x15, f16, f15
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f13, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 7(x8)
csrrs x16, fflags, x0
fnmsub.s f16, f14, f19, f19, dyn
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 4(x9)
fence.i
fle.s x13, f13, f14
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x16
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919062
c.sd x14, 0(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, -27
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 19
c.subw x13, x14
c.addi16sp sp, 16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rtz
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 7(x11)
csrrs x17, fflags, x0
fcvt.s.wu f13, x19, dyn
csrrs x20, fflags, x0
remw x16, x18, x16
fence.i
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.s f20, f19, dyn
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x16
li x8, 2415919041
ld x19, 10(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919048
c.lwsp x15, 0(sp)
csrrci x17, mscratch, 20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x19, f14, f16
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -6647273145644176092 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
fmv.w.x f13, x16
csrrs x16, fflags, x0
mul x20, x20, x14
fle.d x18, f14, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x19
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x19, x14, -1499
mul x20, x16, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
c.mv x19, x17
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x19
froundnx.d f18, f15, dyn
csrrs x14, fflags, x0
fminm.s f20, f15, f13
csrrs x20, fflags, x0
fmsub.d f18, f14, f16, f17, rmm
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fsgnjx.d f18, f19, f19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x17
li x16, 2
csrrc x13, frm, x16
fli.d f14, 256.0
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 5028567301708350095 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3749349849400909913 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919071
c.sd x13, 0(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x15, x13, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x15, f19, f14
csrrs x17, fflags, x0
sra x19, x14, x20
feq.d x15, f15, f14
csrrs x20, fflags, x0
fltq.s x20, f16, f19
csrrs x18, fflags, x0
li x19, -484381926181598914
csrrw x20, mtval2, x19
c.xor x15, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x20, x18, x15
fltq.s x18, f13, f19
csrrs x17, fflags, x0
mulhu x16, x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x13
fle.d x16, f18, f14
csrrs x15, fflags, x0
fcvt.s.w f13, x13, dyn
csrrs x18, fflags, x0
srliw x14, x20, 15
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
srli x16, x13, 50
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 51
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 9(x12)
or x19, x16, x18
remuw x15, x17, x13
csrrsi x19, mcause, 30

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