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
li x13, 0xfed2e19706619d9f
li x14, 0xc38b376345556d4a
li x15, 0xb0f734a360bdd5d0
li x16, 0xd8b5e4a6cd43c190
li x17, 0x2eafb4bbf4ab4a65
li x18, 0x1c38c2e3f5a22bd3
li x19, 0x268e1aec9b949efa
li x20, 0xe260d02114e2813d
li x8, 0x114e3f3cd9a371a0
fmv.d.x f13, x8
li x8, 0xd7d5838cc8dc0a0d
fmv.d.x f14, x8
li x8, 0x8618c5b00c22c67
fmv.d.x f15, x8
li x8, 0x3d25ff5362a77acb
fmv.d.x f16, x8
li x8, 0x279f24443e47be51
fmv.d.x f17, x8
li x8, 0x44b40c242be93c6a
fmv.d.x f18, x8
li x8, 0x7c7704891729d4b2
fmv.d.x f19, x8
li x8, 0xa7e8810aa82b6138
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x986b49d2d29197b7
sd x10, 0(x9)
li x10, 0x1365d7bf0d47a08b
sd x10, 8(x9)
li x10, 0xf0764cbc88955ec0
sd x10, 16(x9)
li x10, 0xe3044d8520850ea5
sd x10, 24(x9)
li x10, 0xdcd813eae743643c
sd x10, 32(x9)
li x10, 0x3645f45888b2cd9f
sd x10, 40(x9)
li x10, 0xf0d1a75932b62b26
sd x10, 48(x9)
li x10, 0x56a242193c89c1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
fnmsub.s f15, f13, f20, f16, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 160127402 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 249814995 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence i, iow
li x11, 2415919057
c.sw x14, 16(x11)
fmaxm.s f15, f17, f15
csrrs x18, fflags, x0
fsub.s f18, f15, f17, rtz
csrrs x20, fflags, x0
fence.i
fsgnj.s f19, f15, f18
csrrs x20, fflags, x0
mul x13, x18, x20
li x15, 8951164599468041935
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x20, instret, x15
sltiu x16, x15, 454
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x16, x14, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
slt x17, x18, x18
li x12, 2415919067
c.sd x13, 16(x12)
mulh x17, x15, x17
fcvt.lu.s x17, f19, rdn
csrrs x20, fflags, x0
li x12, 2415919038
c.sw x15, 12(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
add x20, x17, x16
li x11, 2415919051
c.lw x14, 0(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.d x20, f17, f17
csrrs x13, fflags, x0
fsgnjx.d f20, f19, f17
csrrs x19, fflags, x0
fclass.d x14, f15
csrrs x13, fflags, x0
c.or x15, x13
sltu x15, x18, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
xori x19, x18, -558
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
rem x16, x14, x17
addw x19, x19, x16
fence.i
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 8(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, rdn
csrrs x17, fflags, x0
rem x13, x19, x20
fmax.s f13, f15, f19
csrrs x18, fflags, x0
c.lui x15, 0xfffec
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2003798520 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2752182846 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fsgnj.s f19, f19, f18
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.lu f17, x16, rdn
csrrs x19, fflags, x0
divu x17, x18, x14
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x15, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x14, 2
fsub.d f15, f18, f18, dyn
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 27
fence.i
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f13, f19, f19, f18, dyn
csrrs x17, fflags, x0
c.addi16sp sp, 16
mulw x16, x20, x18
fleq.d x18, f16, f16
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x17, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x14, x20
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 16(x12)
fmv.x.w x19, f13
csrrs x14, fflags, x0
addw x17, x15, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.d f15, f13, rtz
csrrs x17, fflags, x0
fcvt.w.d x17, f20, rdn
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x20, fflags, x0
and x15, x14, x20
froundnx.s f13, f16, rdn
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fltq.s x14, f18, f20
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x20
fence.i
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, 6
fence.i
fence.i
li x10, 2415919047
fld f15, 12(x10)
csrrs x20, fflags, x0
fli.s f18, 0.875
csrrs x19, fflags, x0
li x8, 2415919061
fld f18, 7(x8)
csrrs x18, fflags, x0
fence.i
fmul.d f17, f18, f18, rtz
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x16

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