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
li x13, 0x78dd395e27dac605
li x14, 0x7c344398978cd9
li x15, 0xc4be59dad600bb28
li x16, 0x2a8fb1a710c8ca2
li x17, 0x86758167195e23a5
li x18, 0x795013159f8f6d9c
li x19, 0xf7a4d37e97493204
li x20, 0xdf50b5d4016f6ea8
li x8, 0x78361ab22d56a5e9
fmv.d.x f13, x8
li x8, 0x78f3f7f5ffc236ca
fmv.d.x f14, x8
li x8, 0xcc91b8ca34624206
fmv.d.x f15, x8
li x8, 0xc8065d78b2f42f3f
fmv.d.x f16, x8
li x8, 0x29228fd1de8ddb0e
fmv.d.x f17, x8
li x8, 0x3c78a30406da7ef0
fmv.d.x f18, x8
li x8, 0xb806d037664002ec
fmv.d.x f19, x8
li x8, 0x4f8c8fe155e50f3d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeef02f639d6dc101
sd x10, 0(x9)
li x10, 0x5200369405096d72
sd x10, 8(x9)
li x10, 0x73ea597e9762106c
sd x10, 16(x9)
li x10, 0xf60149dde9e79637
sd x10, 24(x9)
li x10, 0x14791d5cdcb70615
sd x10, 32(x9)
li x10, 0x624198658630f87d
sd x10, 40(x9)
li x10, 0x3030ad3784baaf43
sd x10, 48(x9)
li x10, 0xe648c1c24fb3b5c6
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
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
li x11, 2415919045
fsd f16, 16(x11)
csrrs x14, fflags, x0
fence.i
fcvt.d.wu f17, x17
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919052
c.ld x13, 16(x10)
fsgnjn.d f20, f19, f19
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
or x13, x16, x16
csrrci x14, dcsr, 17
fcvt.s.wu f19, x19, dyn
csrrs x14, fflags, x0
fence.i
fround.s f16, f14, rdn
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, 781
fmax.s f20, f20, f14
csrrs x19, fflags, x0
fence.i
fence.i
fsgnjx.d f14, f19, f14
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fcvt.wu.s x20, f16, rmm
csrrs x20, fflags, x0
fsgnj.s f18, f18, f16
csrrs x19, fflags, x0
c.mv x18, x13
remuw x19, x17, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x17, 792
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x15
fcvt.w.d x18, f17, dyn
csrrs x20, fflags, x0
divuw x15, x14, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x2, 2415919033
c.sdsp x16, 16(sp)
c.ebreak
fmaxm.d f15, f13, f14
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f13, f17, f15, dyn
csrrs x15, fflags, x0
fround.d f18, f19, rne
csrrs x16, fflags, x0
fcvt.s.d f19, f14, rtz
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 16(x12)
sllw x16, x18, x16
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x8)
mul x17, x15, x14
xor x19, x16, x16
fcvt.d.s f17, f16
csrrs x13, fflags, x0
fmadd.d f16, f19, f16, f15, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919041
fsw f17, 7(x10)
csrrs x14, fflags, x0
fence.i
fmul.s f13, f14, f14, dyn
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x19
lui x15, 909312
fli.s f14, 0.25
csrrs x19, fflags, x0
fence.i
fence.i
li x2, 2415919054
c.swsp x13, 12(sp)
slliw x16, x19, 23
li x19, 1 # SDModel boundary_value: integer boundary operand
add x14, x19, x19
fence.i
fclass.s x19, f16
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.or x13, x14
div x16, x15, x16
froundnx.d f20, f20, rdn
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 39
li x10, 2415919041
lwu x17, 9(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x14, 45
addiw x19, x19, -902
c.lui x15, 0x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
fli.d f14, 0x1.0p-16
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x13, x19, x16
mulh x20, x14, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.lu f14, x15, rtz
csrrs x15, fflags, x0
fcvt.lu.s x16, f16, rmm
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srl x15, x17, x19
remw x20, x19, x13
li x8, 2415919060
fsd f13, 6(x8)
csrrs x17, fflags, x0
or x20, x17, x20
li x19, -5176254578484121239
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x14, x20, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, rdn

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