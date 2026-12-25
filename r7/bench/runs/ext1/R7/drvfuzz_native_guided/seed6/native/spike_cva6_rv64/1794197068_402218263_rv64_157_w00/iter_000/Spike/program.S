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
li x13, 0x66dfb3b3e70edbce
li x14, 0xbbe4b595ef07bc5f
li x15, 0x3448e9ac399df8fe
li x16, 0xf8807846e42933ec
li x17, 0x758f75c7c70a14e8
li x18, 0xc86ea05aff9e4b5b
li x19, 0xfae2f8d30601d678
li x20, 0x52d70b46a54fde4c
li x8, 0xb3830d55254f99d6
fmv.d.x f13, x8
li x8, 0x37c7fa5cb8580153
fmv.d.x f14, x8
li x8, 0xc07b0467ba0d694a
fmv.d.x f15, x8
li x8, 0x67d060fac338257f
fmv.d.x f16, x8
li x8, 0x3a36986d88b7708
fmv.d.x f17, x8
li x8, 0x45b3e97075f8abc7
fmv.d.x f18, x8
li x8, 0xc2d34d76a3da4c7e
fmv.d.x f19, x8
li x8, 0xcb42277ff5d44d46
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4f509a128d7b86e0
sd x10, 0(x9)
li x10, 0xa750328694c73975
sd x10, 8(x9)
li x10, 0x1838a45a6f2c7bec
sd x10, 16(x9)
li x10, 0x977ff1b62d03432
sd x10, 24(x9)
li x10, 0xafab9e0f7e5f9472
sd x10, 32(x9)
li x10, 0xe1baab776798a82f
sd x10, 40(x9)
li x10, 0x7f394b9ad710ddb1
sd x10, 48(x9)
li x10, 0xa5f94a6381a66a8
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
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 51
fmaxm.s f16, f19, f19
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 4(x8)
csrrs x16, fflags, x0
li x12, 2415919047
lb x18, 10(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x15
fmadd.s f19, f17, f15, f16, rmm
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x15, x16, x15
fmax.s f13, f16, f19
csrrs x14, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x20
fcvt.wu.s x18, f19, rne
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x19
div x14, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -3794846923977196021 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x18, x19, x20
fmsub.d f14, f20, f14, f17, rne
csrrs x19, fflags, x0
fence.i
fsgnjx.s f17, f17, f13
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x19, x13, x16
fcvtmod.w.d x13, f17, rtz
csrrs x20, fflags, x0
li x11, 2415919035
flw f17, 12(x11)
csrrs x13, fflags, x0
c.nop
fcvtmod.w.d x14, f14, rtz
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x18, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x16, x20, x18
fltq.s x20, f13, f19
csrrs x13, fflags, x0
srli x16, x14, 10
fcvt.s.l f20, x19, rne
csrrs x13, fflags, x0
c.sub x13, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, dyn
csrrs x15, fflags, x0
fmul.s f18, f17, f13, rdn
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
fmadd.d f19, f13, f20, f16, rdn
csrrs x14, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 10(x9)
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x18
fence.i
fmin.d f20, f13, f19
csrrs x18, fflags, x0
fmin.s f13, f17, f17
csrrs x18, fflags, x0
fmaxm.s f18, f20, f16
csrrs x16, fflags, x0
fence.i
addiw x20, x18, -976
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x14, x20
mulw x14, x13, x15
andi x19, x17, 885
li x17, -7665331402176042664
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch0, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
and x15, x18, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f15, f13, f18, dyn
csrrs x16, fflags, x0
c.li x16, -26
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 50
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x15
fence.i
fence.i
li x17, 8899916137247822203
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, instret, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x15
fsqrt.s f20, f14, dyn
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919039
c.sw x15, 4(x11)
li x13, 3
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x16, fflags, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fli.d f20, inf
csrrs x13, fflags, x0
li x9, 2415919053
sw x14, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmv.x.d x16, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rdn
csrrs x15, fflags, x0
li x9, 2415919056
fsd f15, 1(x9)
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, dyn
csrrs x19, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.w.d x19, f13, rup
csrrs x16, fflags, x0
fcvt.s.l f18, x19, rmm
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.slli x13, 5
fmv.d.x f20, x19
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x19
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x16, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x18
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup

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