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
li x13, 0xc34394f247bc0b36
li x14, 0xd9d3dfe1ac4c6ac0
li x15, 0xb57428c392dde287
li x16, 0x2d699ab4809ef028
li x17, 0x478e21c697db121c
li x18, 0x445ebe6b7213ab07
li x19, 0x2393720dfe1f390b
li x20, 0x309f3e8712042678
li x8, 0x483b99f453b74e2c
fmv.d.x f13, x8
li x8, 0x114e35760dfc8ece
fmv.d.x f14, x8
li x8, 0x96b47226f1a08dd
fmv.d.x f15, x8
li x8, 0x7c5fae93cd0e5108
fmv.d.x f16, x8
li x8, 0x42cf0532b3f3463c
fmv.d.x f17, x8
li x8, 0x692617c92c245186
fmv.d.x f18, x8
li x8, 0x56edde1cee017c5d
fmv.d.x f19, x8
li x8, 0x57dc04c27c4fff18
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x51f83582f789ea7f
sd x10, 0(x9)
li x10, 0xb845250934016e34
sd x10, 8(x9)
li x10, 0xfbf024d188a6f13
sd x10, 16(x9)
li x10, 0x7189b7231307f019
sd x10, 24(x9)
li x10, 0x3535ab2f5f3c9ace
sd x10, 32(x9)
li x10, 0xa3bb6688647cabc9
sd x10, 40(x9)
li x10, 0xe273f4ad62e20da0
sd x10, 48(x9)
li x10, 0x879f9d6da200ccb2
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
c.li x18, -13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rup
csrrs x18, fflags, x0
fence.i
mulh x20, x18, x13
feq.s x13, f20, f14
csrrs x19, fflags, x0
flt.d x14, f17, f19
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x16, -858
fmax.d f13, f18, f18
csrrs x14, fflags, x0
fminm.s f16, f17, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f13, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fleq.s x16, f18, f20
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
c.mv x19, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f15, f18, f20
csrrs x13, fflags, x0
li x2, 2415919040
c.ldsp x14, 8(sp)
li x2, 2415919061
c.lwsp x14, 8(sp)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2223462148 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 366785848 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 4(x12)
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x18, -24
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x17, x15, 1385
fence.i
li x12, 2415919036
flw f20, 10(x12)
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srai x17, x18, 60
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x13
c.andi x13, 21
remu x13, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f18, f20
csrrs x16, fflags, x0
c.nop
c.nop
fmax.d f18, f18, f19
csrrs x17, fflags, x0
remuw x17, x16, x14
csrrsi x17, mscratch, 20
fence.i
c.or x15, x13
mulhu x13, x19, x13
fence.i
add x19, x15, x13
fsgnjx.d f17, f15, f16
csrrs x16, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 13(x8)
fmaxm.d f16, f16, f14
csrrs x13, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x18
fmaxm.s f18, f15, f19
csrrs x14, fflags, x0
li x16, -5574871741563244950
csrrw x15, dscratch0, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.lu f16, x16, dyn
csrrs x16, fflags, x0
fsub.d f20, f15, f14, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x14, 61
feq.s x17, f19, f18
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x16
li x12, 2415919061
lwu x20, 10(x12)
fmv.x.d x16, f17
csrrs x18, fflags, x0
li x8, 2415919033
fsd f14, 13(x8)
csrrs x16, fflags, x0
c.addi16sp sp, 16
c.subw x15, x15
mulhu x19, x13, x13
fence.i
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 1(x8)
csrrs x14, fflags, x0
divuw x18, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f16, f20, rmm
csrrs x13, fflags, x0
fsgnj.s f15, f17, f15
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 12
c.sub x14, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x18
li x9, 2415919049
sh x13, 2(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
mulh x15, x19, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x16, x19, x20
c.srli x14, 2
mulw x18, x15, x15
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fli.d f15, 4.0
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
xor x13, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup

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