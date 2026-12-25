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
li x13, 0xe8e1b9d73fc4e783
li x14, 0x954b8f0850f580c
li x15, 0x176f01fa184db28c
li x16, 0x8700d23b50e92a96
li x17, 0xd6c93178961578d6
li x18, 0xb3bee8f093f519f
li x19, 0x771db702d10cc2be
li x20, 0xc4e64420f445ad56
li x8, 0x5ac1ad2a0934645d
fmv.d.x f13, x8
li x8, 0x860080007ef4c728
fmv.d.x f14, x8
li x8, 0xdbc026b830f4d68f
fmv.d.x f15, x8
li x8, 0x7cd78b557f478ba8
fmv.d.x f16, x8
li x8, 0x883422ebd2c271a1
fmv.d.x f17, x8
li x8, 0x7a89b7e753972249
fmv.d.x f18, x8
li x8, 0x51bb839cfaa741c1
fmv.d.x f19, x8
li x8, 0x4a1726a28b86c284
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5d8370b68288fe30
sd x10, 0(x9)
li x10, 0xa94c52ab917f7a65
sd x10, 8(x9)
li x10, 0x4c53009bcec3b096
sd x10, 16(x9)
li x10, 0x9e8315ab6fc7cb51
sd x10, 24(x9)
li x10, 0x43a4475a9ba7a4a5
sd x10, 32(x9)
li x10, 0xfc86c5c7cc08be23
sd x10, 40(x9)
li x10, 0xa6eae1f43227ff8e
sd x10, 48(x9)
li x10, 0x8049e6e4180d35d2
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
divu x16, x20, x15
csrrwi x15, mcause, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x20, fflags, x0
fsqrt.d f18, f16, rmm
csrrs x16, fflags, x0
fnmadd.s f13, f18, f19, f20, rdn
csrrs x18, fflags, x0
remw x19, x19, x13
feq.d x20, f16, f13
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 9(x12)
csrrs x15, fflags, x0
remu x18, x13, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x10)
c.nop
remu x18, x15, x14
fclass.s x14, f13
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
addw x19, x16, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
fclass.d x15, f14
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x15
li x9, 2415919057
sb x14, 11(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x20
fmaxm.s f14, f20, f18
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f16, f18, f17, rdn
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x14, x13
fround.s f15, f14, dyn
csrrs x16, fflags, x0
li x8, 2415919044
lh x18, 15(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x14
feq.d x16, f19, f13
csrrs x19, fflags, x0
fadd.s f15, f15, f14, rup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
li x2, 2415919052
c.swsp x17, 12(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, rne
csrrs x13, fflags, x0
fcvt.s.l f13, x16, dyn
csrrs x17, fflags, x0
csrrci x17, mtval2, 26
fdiv.s f13, f19, f15, rmm
csrrs x20, fflags, x0
fcvt.s.w f20, x17, dyn
csrrs x18, fflags, x0
fence.i
xori x19, x18, -1033
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x12)
fence i, ow
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addw x14, x15
c.slli x13, 46
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 43
slliw x13, x16, 9
fmin.d f19, f17, f14
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x13
fence.i
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x18, x16
li x2, 2415919035
c.swsp x13, 16(sp)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f13, 256.0
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x14, f16, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x13, x17, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 23
fence.i
fcvt.d.s f14, f13
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 27
fmin.s f20, f13, f16
csrrs x19, fflags, x0
c.and x15, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x15, x19, x16
fdiv.s f15, f13, f18, rmm
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x13, x18
srli x14, x19, 44
fdiv.s f16, f18, f17, rdn
csrrs x20, fflags, x0
fminm.d f16, f13, f18
csrrs x19, fflags, x0
c.ebreak
fadd.d f16, f16, f18, rup
csrrs x18, fflags, x0
fence.i
andi x13, x14, 584
csrrci x18, mscratch, 6
fsgnjx.d f14, f16, f16
csrrs x15, fflags, x0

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