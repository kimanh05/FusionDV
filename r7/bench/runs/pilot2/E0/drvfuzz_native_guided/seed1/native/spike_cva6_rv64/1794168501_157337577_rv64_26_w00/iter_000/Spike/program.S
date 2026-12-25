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
li x13, 0xc51a5971bfe02cd1
li x14, 0x37e909399414740d
li x15, 0xef9e03b95e132af9
li x16, 0x3dfd7af5fdd8ecd
li x17, 0xd05719f5b1224dc4
li x18, 0xb3d047b61b859b59
li x19, 0xcef309d5fe83627d
li x20, 0x79fef75a96e858ec
li x8, 0x9926bd0084b6fb32
fmv.d.x f13, x8
li x8, 0x5e0067b317ab9874
fmv.d.x f14, x8
li x8, 0xb45599534f60d6b8
fmv.d.x f15, x8
li x8, 0x95c8b16d8f3fd448
fmv.d.x f16, x8
li x8, 0x31edebf151587c54
fmv.d.x f17, x8
li x8, 0x7aed1052f41ee4b1
fmv.d.x f18, x8
li x8, 0x22002e743e7aa3cb
fmv.d.x f19, x8
li x8, 0xd05b57a02955cd15
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xacbdce865768bd9b
sd x10, 0(x9)
li x10, 0xed73ee6d791de6a8
sd x10, 8(x9)
li x10, 0x4a6629961f2607a2
sd x10, 16(x9)
li x10, 0x9d1438b872bbd629
sd x10, 24(x9)
li x10, 0x7f749a516d0a295
sd x10, 32(x9)
li x10, 0x4b8695261b6b58ce
sd x10, 40(x9)
li x10, 0xa233dc35bc38f28c
sd x10, 48(x9)
li x10, 0x7263837a00713cf5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
srli x15, x16, 8
fnmadd.s f16, f15, f13, f14, dyn
csrrs x17, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 11
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 1(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -705749553179228635 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 7665374747042117638 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x15
c.addw x15, x15
fence.i
slliw x18, x19, 23
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x19
fleq.d x19, f20, f19
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x15, x20, x20
li x19, 5190377643259606710
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x20, instret, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 22
fence.i
fleq.s x13, f17, f13
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x19, x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f17, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
fmin.s f17, f14, f16
csrrs x14, fflags, x0
fcvt.lu.d x20, f20, dyn
csrrs x18, fflags, x0
mulhsu x13, x13, x17
fence.i
fcvt.s.lu f19, x17, rdn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x16, 876
li x11, 2415919034
sw x19, 13(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
remw x17, x17, x19
fence.i
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 15(x10)
fcvt.s.wu f17, x18, rmm
csrrs x17, fflags, x0
srai x16, x19, 18
fmax.d f17, f15, f19
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x19, 574
li x13, 0 # SDModel boundary_value: integer boundary operand
and x14, x13, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fsub.d f18, f15, f18, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x20, 24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.w.x f13, x18
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 11
li x15, 5700497022319665906
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch0, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x17
fleq.d x17, f15, f18
csrrs x20, fflags, x0
fcvt.d.s f18, f13
csrrs x18, fflags, x0
fence.i
li x8, 2415919059
fld f14, 9(x8)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f14, f20, f15
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f13, f20, f20, dyn
csrrs x18, fflags, x0
c.li x17, 10
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.s f19, f16, f18
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 8(x11)
fcvt.w.d x17, f19, rmm
csrrs x20, fflags, x0
c.mv x18, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
remu x15, x14, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x13, x19, x13
fmadd.s f13, f19, f14, f14, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919049
fsw f16, 5(x10)
csrrs x15, fflags, x0
fence.i
divuw x17, x14, x19
fli.d f20, 0.3125
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x13
c.and x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x14, x17
mulhu x14, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2655639761 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f17, f13 # Post data-sensitive cleanup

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