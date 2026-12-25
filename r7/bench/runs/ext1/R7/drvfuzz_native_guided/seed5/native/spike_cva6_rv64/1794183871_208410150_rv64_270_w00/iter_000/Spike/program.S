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
li x13, 0x2ac5af1261ca2a9f
li x14, 0xd4d4d0ca2c8b39b7
li x15, 0xba717e2504dc5862
li x16, 0xee8ad69c278fc4b4
li x17, 0x40221047672e9a79
li x18, 0xf32ea78b6cfb12cd
li x19, 0x43dd0ee9f6554699
li x20, 0xd90f32b4ce2b7e87
li x8, 0xfcd2b11eb1272bfc
fmv.d.x f13, x8
li x8, 0xbb037281737923a0
fmv.d.x f14, x8
li x8, 0xe913e3ba1147be0f
fmv.d.x f15, x8
li x8, 0x30c80b103422dadf
fmv.d.x f16, x8
li x8, 0x66d40aba8b4e9c13
fmv.d.x f17, x8
li x8, 0xf74675cc833b3de
fmv.d.x f18, x8
li x8, 0x6a1cf31ba90f610a
fmv.d.x f19, x8
li x8, 0x221abdd33e61250c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf6d8e3fa1046bb99
sd x10, 0(x9)
li x10, 0x17f241c41dd7833b
sd x10, 8(x9)
li x10, 0xe3ce155e63514b4d
sd x10, 16(x9)
li x10, 0xf2c07b6f7edcba2c
sd x10, 24(x9)
li x10, 0x33d2c569165f2021
sd x10, 32(x9)
li x10, 0x42d1999071ea66b1
sd x10, 40(x9)
li x10, 0xd4c085dac1d568f3
sd x10, 48(x9)
li x10, 0x404ba20e33f031fb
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
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x16, 24
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x10)
c.ebreak
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fence.i
mulw x18, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f16, f15, f15
csrrs x14, fflags, x0
fmsub.d f19, f14, f20, f13, dyn
csrrs x13, fflags, x0
fadd.d f17, f14, f17, rup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 7
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x18, x14, x20
li x17, 3179322421375145359
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x17
lui x18, 823296
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
csrrsi x20, time, 27
srli x13, x18, 18
fsgnj.d f20, f16, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x13, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x16, x16
mulh x13, x16, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x18
fmin.s f17, f13, f13
csrrs x15, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x16
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rmm
csrrs x18, fflags, x0
fminm.d f20, f13, f17
csrrs x13, fflags, x0
fence.i
li x2, 2415919039
c.ldsp x18, 8(sp)
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 12
li x10, 2415919063
c.ld x14, 0(x10)
fsgnj.s f15, f15, f13
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x14, x13
fmax.d f20, f20, f20
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fcvt.s.lu f20, x13, rup
csrrs x15, fflags, x0
addw x16, x13, x19
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x20
fence.i
fcvt.lu.s x13, f14, dyn
csrrs x19, fflags, x0
mulw x20, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slliw x16, x15, 10
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 8(x10)
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x20, x20
remu x13, x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f14, f14, f18
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x20, x13
remw x19, x20, x14
li x2, 2415919072
c.ldsp x18, 16(sp)
fence.i
fcvt.d.s f15, f20
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 802
fence.i
fence.i
li x8, 2415919036
flw f17, 15(x8)
csrrs x15, fflags, x0
div x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919040
c.sd x15, 8(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.w.d x14, f18, dyn
csrrs x16, fflags, x0
fminm.s f14, f18, f14
csrrs x17, fflags, x0
fence.i
li x8, 2415919046
sw x20, 6(x8)
c.nop
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x19, x18, x19
fsub.d f18, f18, f15, rup
csrrs x15, fflags, x0
fmv.d.x f15, x13
csrrs x17, fflags, x0
li x8, 2415919040
c.lw x13, 4(x8)
fcvt.s.l f17, x19, rdn
csrrs x14, fflags, x0
or x13, x13, x19
fnmadd.d f14, f14, f15, f18, rmm
csrrs x15, fflags, x0
c.andi x14, -23
li x8, 2415919058
fsw f20, 5(x8)
csrrs x17, fflags, x0
div x17, x19, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f15, f18, f18, f18, dyn
csrrs x19, fflags, x0
fround.d f16, f13, dyn
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x18, instret, 28
fmaxm.d f17, f15, f16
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