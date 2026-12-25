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
li x13, 0x447b5810591834e
li x14, 0xda2e3707bc00c748
li x15, 0x8305b4af1c78a60c
li x16, 0xda9c4c08c0ba281d
li x17, 0x30501e69cdc51077
li x18, 0xa165c74c09455917
li x19, 0x79f45a24c55cebeb
li x20, 0xba23601d534482f
li x8, 0x486c2189103f0ed8
fmv.d.x f13, x8
li x8, 0xb407a7407f8d4271
fmv.d.x f14, x8
li x8, 0x6c0ec2e22436d022
fmv.d.x f15, x8
li x8, 0x98bacb2cfc3032d8
fmv.d.x f16, x8
li x8, 0x5194877e83c32276
fmv.d.x f17, x8
li x8, 0x25272e2fdbdfdb3f
fmv.d.x f18, x8
li x8, 0x7e712dc885b90738
fmv.d.x f19, x8
li x8, 0x712478722ea92c94
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6cd52c10b14ea63e
sd x10, 0(x9)
li x10, 0xa3a13227babd9bc7
sd x10, 8(x9)
li x10, 0xaf8bc83ecb753b4a
sd x10, 16(x9)
li x10, 0x3f16b9c3b64c79ab
sd x10, 24(x9)
li x10, 0x3d65374dfaed0333
sd x10, 32(x9)
li x10, 0xaa040c4b826ab991
sd x10, 40(x9)
li x10, 0xddc4274ad3100542
sd x10, 48(x9)
li x10, 0xdf0792a4a11e2960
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919070
sb x15, 13(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x13
fence.i
li x8, 2415919052
lbu x18, 15(x8)
ori x16, x18, -1179
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 44
subw x18, x19, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, dyn
csrrs x15, fflags, x0
fcvt.d.wu f13, x20
csrrs x18, fflags, x0
c.slli x17, 2
c.add x17, x18
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 14(x8)
csrrs x14, fflags, x0
fmin.d f16, f13, f13
csrrs x20, fflags, x0
fsgnjx.s f20, f16, f16
csrrs x19, fflags, x0
fclass.s x19, f16
csrrs x15, fflags, x0
csrrci x13, dscratch1, 6
fltq.s x16, f15, f16
csrrs x20, fflags, x0
li x12, 2415919036
fld f19, 3(x12)
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f20, f17, f17
csrrs x14, fflags, x0
li x8, 2415919042
ld x18, 2(x8)
fleq.s x15, f19, f17
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f15, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.d x20, f19
csrrs x16, fflags, x0
fltq.s x18, f17, f19
csrrs x14, fflags, x0
fmin.s f17, f19, f18
csrrs x14, fflags, x0
divw x16, x18, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rtz
csrrs x16, fflags, x0
fltq.s x14, f17, f15
csrrs x16, fflags, x0
fcvt.d.lu f17, x18, rdn
csrrs x17, fflags, x0
fleq.d x16, f20, f18
csrrs x14, fflags, x0
feq.s x20, f13, f17
csrrs x14, fflags, x0
c.or x13, x13
c.lui x15, 0x1f
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 8(x10)
fence.i
li x8, 2415919050
lb x14, 11(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x14
add x19, x18, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
slli x17, x13, 19
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 3(x11)
csrrs x14, fflags, x0
c.add x15, x13
fence.i
fcvt.d.w f15, x17
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f16, f13, f14
csrrs x19, fflags, x0
fcvt.d.w f15, x15
csrrs x16, fflags, x0
fmax.s f19, f20, f18
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 59
fmaxm.d f16, f17, f14
csrrs x13, fflags, x0
remuw x16, x20, x17
li x2, 2415919057
c.sdsp x15, 16(sp)
rem x17, x15, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x20, x14
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x16
li x14, 12
csrrs x16, fflags, x14
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 5(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x19, fflags, x0
mulhsu x19, x17, x19
fence.i
c.subw x13, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x14
fence.i
fnmadd.s f15, f13, f20, f14, dyn
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fcvt.s.l f17, x16, rne
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x19, x18
fclass.s x20, f13
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x20, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x17
divu x16, x17, x16
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, -16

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