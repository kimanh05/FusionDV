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
li x13, 0x4d3a92a6b21193dd
li x14, 0x1e5dbd69d0a0de21
li x15, 0x2eeae99f2b434548
li x16, 0x69d75a718171adfd
li x17, 0xc66341ae7119a8ff
li x18, 0x5f348fc284ee76a
li x19, 0xd5fb86fe44bca592
li x20, 0xa71127f257a00711
li x8, 0x4776c90275c73b03
fmv.d.x f13, x8
li x8, 0x9438d417dd1c6b5
fmv.d.x f14, x8
li x8, 0xd9a54f1c4ca9ac9f
fmv.d.x f15, x8
li x8, 0x4d3e8b4ad97e41f4
fmv.d.x f16, x8
li x8, 0xe7151136561ef580
fmv.d.x f17, x8
li x8, 0xfd5e6b513e5ee525
fmv.d.x f18, x8
li x8, 0x2c1c83b73861b85b
fmv.d.x f19, x8
li x8, 0x8703331a1b29dfa0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x88d4cc36b30825e
sd x10, 0(x9)
li x10, 0x26bcda777259a29f
sd x10, 8(x9)
li x10, 0x990ab2bdaf3ed40a
sd x10, 16(x9)
li x10, 0x276efa6bc38f9c7b
sd x10, 24(x9)
li x10, 0xeecfd5c59b1168cf
sd x10, 32(x9)
li x10, 0x28764a475c360e8c
sd x10, 40(x9)
li x10, 0x45ddb752e3d13512
sd x10, 48(x9)
li x10, 0x83727d8c16b40045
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
fadd.d f17, f14, f13, rup
csrrs x20, fflags, x0
li x12, 2415919039
c.sd x14, 16(x12)
li x2, 2415919058
c.sdsp x17, 8(sp)
fmul.s f20, f19, f16, dyn
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x17
fcvt.d.wu f13, x16
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 131827778810379513 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1351872911446018732 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.s f14, f18, f20, dyn
csrrs x17, fflags, x0
li x15, 135
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, fcsr, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x16
fmul.d f18, f20, f19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4291634123 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2968244764 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
fence.i
fcvt.lu.s x16, f16, dyn
csrrs x18, fflags, x0
li x2, 2415919056
c.ldsp x13, 0(sp)
fence.i
rem x16, x20, x13
fsgnjx.d f16, f20, f19
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.addi x13, -6
fclass.s x14, f17
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x17, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x16, f19, f19
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x20
fltq.s x17, f18, f16
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rtz
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 1(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x15, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2927012702 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3698554698 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x19, fflags, x0
csrrci x15, time, 5
remu x15, x19, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x14, x17, x14
sltu x14, x17, x14
li x8, 2415919063
fsd f16, 7(x8)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.d f18, f13, f20, rne
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 28
fli.s f18, 0x1.0p-15
csrrs x15, fflags, x0
remw x19, x15, x13
froundnx.s f17, f18, rdn
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x14
fli.s f16, nan
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x13
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x20, -1195
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x10)
csrrs x14, fflags, x0
fminm.d f16, f16, f17
csrrs x16, fflags, x0
slti x15, x19, -595
fltq.d x15, f15, f16
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, 16
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
srai x18, x17, 31
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x20, fflags, x0
fence.i
li x11, 2415919032
lh x17, 3(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x20, x18, 96
fcvt.d.s f16, f13
csrrs x14, fflags, x0
li x12, 2415919046
flw f13, 10(x12)
csrrs x17, fflags, x0
fcvt.d.w f14, x17
csrrs x16, fflags, x0
li x18, -7028408099377593608
csrrc x18, dpc, x18
li x19, 25
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x18, mcause, x19
divuw x14, x16, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919041
fsw f19, 10(x10)
csrrs x17, fflags, x0
fsgnj.s f14, f13, f13
csrrs x18, fflags, x0
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access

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