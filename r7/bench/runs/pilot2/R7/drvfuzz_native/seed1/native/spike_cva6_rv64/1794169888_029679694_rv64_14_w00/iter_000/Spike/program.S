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
li x13, 0xa2d1d91682275eb5
li x14, 0x1c9e3857b9a2f88f
li x15, 0xa6ef25be3bfceac4
li x16, 0x914924510409fcf3
li x17, 0x16b2d82e00c4e42
li x18, 0xb89582c91638b39b
li x19, 0x332cd6582d812dd7
li x20, 0x98455246aa002e41
li x8, 0x65e9314b78fbe129
fmv.d.x f13, x8
li x8, 0x6ce2c6391105a570
fmv.d.x f14, x8
li x8, 0x7344666d6801fab2
fmv.d.x f15, x8
li x8, 0xa936b9359fbb0a9a
fmv.d.x f16, x8
li x8, 0x6fcab6a06bef5af2
fmv.d.x f17, x8
li x8, 0xc6d614c58492469e
fmv.d.x f18, x8
li x8, 0x711c56f67f58d504
fmv.d.x f19, x8
li x8, 0xe0d1aa79f8cb7466
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6f6267cf168467bf
sd x10, 0(x9)
li x10, 0xa4cc9509a998a2be
sd x10, 8(x9)
li x10, 0x33a9fe20e399d634
sd x10, 16(x9)
li x10, 0xc36becb0f8fbcbed
sd x10, 24(x9)
li x10, 0xe0bb4c73799cd03
sd x10, 32(x9)
li x10, 0x7749b0c7bd929ae1
sd x10, 40(x9)
li x10, 0xb6a295b5acf3199f
sd x10, 48(x9)
li x10, 0xa3d7f2917ad0d5f8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
mulhsu x20, x19, x15
csrrci x20, frm, 31
rem x20, x15, x16
li x10, 2415919068
flw f20, 3(x10)
csrrs x18, fflags, x0
mulhsu x17, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.w x19, f17
csrrs x15, fflags, x0
fence.i
fadd.s f14, f17, f13, dyn
csrrs x18, fflags, x0
fli.d f19, 0x1.0p-7
csrrs x20, fflags, x0
remw x14, x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x16, fflags, x0
fence.i
addi x20, x17, 1115
li x20, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x13
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 2(x10)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fmadd.d f20, f19, f17, f17, rup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, rne
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.or x13, x13
fcvt.lu.d x13, f17, rdn
csrrs x14, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 4(x12)
csrrs x14, fflags, x0
div x19, x20, x18
fence.i
fmadd.s f14, f17, f18, f13, dyn
csrrs x19, fflags, x0
fnmadd.d f17, f19, f18, f19, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f14, f20, f13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f14, f14, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -1
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x13
li x2, 2415919068
c.sdsp x18, 16(sp)
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x16, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x16, x14, x14
li x12, 2415919042
fsw f14, 13(x12)
csrrs x20, fflags, x0
fmaxm.s f16, f17, f13
csrrs x16, fflags, x0
fence.i
csrrwi x18, dcsr, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x17, x13
c.li x18, -32
fleq.s x16, f17, f14
csrrs x14, fflags, x0
fcvt.w.d x20, f17, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x20
fence.i
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 47
mulhsu x19, x13, x18
fence iorw, or
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919054
c.sw x15, 4(x12)
csrrsi x13, mcause, 5
fmax.s f20, f16, f16
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x13
li x12, 2415919056
lbu x14, 16(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -22
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 6(x10)
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 46
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fnmadd.s f19, f19, f15, f18, rup
csrrs x18, fflags, x0
fence.i
fmsub.d f13, f18, f14, f15, rdn
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 7(x8)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f16, f16, f18
csrrs x13, fflags, x0
divu x18, x18, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 569228341 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 581378648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
slt x17, x18, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 60
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x19
fsqrt.d f14, f15, rup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x13, x16
li x2, 2415919045
c.swsp x15, 16(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x13, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033
lwu x20, 15(x11)
fence.i
fleq.s x16, f19, f17
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8468744738594674636 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1220150793750941136 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0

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