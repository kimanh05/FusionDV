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
li x13, 0x6268a8842394f4d5
li x14, 0x10ef320f941a02a2
li x15, 0x9c3f17e81b6d21c
li x16, 0x2f0fa3d8d4157bda
li x17, 0xba8063fe582b97ec
li x18, 0x59ebc0c620fbe19
li x19, 0x4a02c14334925e0a
li x20, 0xfcfe6195021b2a20
li x8, 0x48e80d3b7c95b39
fmv.d.x f13, x8
li x8, 0x5c0d906d03ace4e5
fmv.d.x f14, x8
li x8, 0xc385b3384785eeed
fmv.d.x f15, x8
li x8, 0x5b0f43902392bda3
fmv.d.x f16, x8
li x8, 0x1b82089f6494ab10
fmv.d.x f17, x8
li x8, 0x4c81ecf3fcc21929
fmv.d.x f18, x8
li x8, 0x83f96eeb638999bc
fmv.d.x f19, x8
li x8, 0x8c515e56f72419be
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbe46bda845ee7f9
sd x10, 0(x9)
li x10, 0xc9db86435fb48703
sd x10, 8(x9)
li x10, 0x90300bd2e3cbc45b
sd x10, 16(x9)
li x10, 0x6a3154d17041628e
sd x10, 24(x9)
li x10, 0xe0c75d633f17b0d8
sd x10, 32(x9)
li x10, 0xf0428ca88b865fd4
sd x10, 40(x9)
li x10, 0xcc65a010fcf020de
sd x10, 48(x9)
li x10, 0x7e1cf72e17fef58b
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
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 8(x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x15, x17, x15
fence.i
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 45
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.s f15, f17, f18
csrrs x14, fflags, x0
c.addi x19, 24
fmaxm.d f16, f20, f16
csrrs x17, fflags, x0
fli.d f14, min
csrrs x16, fflags, x0
li x8, 2415919042
c.sd x14, 0(x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f14, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919050
c.swsp x18, 12(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, -475
li x20, 4607800767821899905
csrrs x14, dscratch1, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 14
fsqrt.d f13, f17, rne
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x13, x15
fmsub.s f16, f16, f16, f13, rmm
csrrs x18, fflags, x0
fence.i
c.ebreak
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x20
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x17, x19, 1441
fcvt.s.lu f17, x18, rdn
csrrs x14, fflags, x0
c.srai x14, 27
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rmm
csrrs x14, fflags, x0
fence o, iw
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x11)
divuw x17, x14, x19
li x2, 2415919048
c.sdsp x18, 0(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x13, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f16, f13, f20
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x19, x18
fcvt.d.l f18, x20, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f17, f18, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x20, x15
divuw x13, x16, x17
fence.i
c.andi x15, -19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
fence.i
fminm.s f18, f18, f16
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.wu f13, x15
csrrs x14, fflags, x0
fsgnjx.s f19, f17, f17
csrrs x18, fflags, x0
slti x15, x15, -560
remuw x15, x20, x15
csrrci x18, mscratch, 16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 28
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 3(x12)
fence.i
subw x15, x16, x15
mulhu x13, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f19, f14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, rmm
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x15, x17
fence.i
fmin.d f13, f16, f16
csrrs x17, fflags, x0
fli.s f13, 0x1.0p-16
csrrs x20, fflags, x0
div x18, x20, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x18, 563
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, -665
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 11(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
sra x14, x15, x13
c.nop
fleq.s x18, f18, f17
csrrs x15, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 12(x10)
csrrs x13, fflags, x0
fence.i
fli.d f14, 0.625
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup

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