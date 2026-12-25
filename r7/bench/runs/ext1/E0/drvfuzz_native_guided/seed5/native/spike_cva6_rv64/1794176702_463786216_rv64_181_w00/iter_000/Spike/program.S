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
li x13, 0x6b1a4a2e753dbdee
li x14, 0x79406e6edc5fc90f
li x15, 0x69f35baaddc7fb81
li x16, 0xabbd072294772b63
li x17, 0x94e467f03dbc47fc
li x18, 0x689e370e94496c4c
li x19, 0x34fb6b3bd5779811
li x20, 0x5d3c1db842b6a447
li x8, 0xbdb4d7ebc397d0fc
fmv.d.x f13, x8
li x8, 0xd70f46d8ac299e30
fmv.d.x f14, x8
li x8, 0x25d287bcbf61de90
fmv.d.x f15, x8
li x8, 0x5782c2c703ff0634
fmv.d.x f16, x8
li x8, 0xaacf45ec2de0bdad
fmv.d.x f17, x8
li x8, 0x556c7d46d694f87b
fmv.d.x f18, x8
li x8, 0x64e7cdcf9a2a7452
fmv.d.x f19, x8
li x8, 0xa1196f5c834b2390
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x646879ffc6fc33a8
sd x10, 0(x9)
li x10, 0x7d29e2d6489d5657
sd x10, 8(x9)
li x10, 0xaacf9858108900d0
sd x10, 16(x9)
li x10, 0x6573703ccc02d2e2
sd x10, 24(x9)
li x10, 0xc15d166eb279d956
sd x10, 32(x9)
li x10, 0x91e447b1bc073042
sd x10, 40(x9)
li x10, 0xab2bdebc1633547f
sd x10, 48(x9)
li x10, 0x66b73d64882c98c7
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
fmsub.s f13, f19, f15, f14, dyn
csrrs x19, fflags, x0
fence.i
ori x14, x19, 693
fence.i
div x16, x15, x13
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x18, x13, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, rtz
csrrs x16, fflags, x0
fcvt.s.lu f19, x17, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -5
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x14
subw x20, x18, x14
c.addi x19, 6
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f13, f17, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x15, x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f17, x16, rdn
csrrs x18, fflags, x0
fcvt.d.w f16, x20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.lui x16, 0x18
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 1
li x12, 2415919051
flw f20, 7(x12)
csrrs x13, fflags, x0
fcvt.d.l f16, x14, dyn
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x15
fcvt.d.s f15, f13
csrrs x16, fflags, x0
fleq.d x19, f14, f17
csrrs x18, fflags, x0
fmaxm.d f15, f19, f20
csrrs x15, fflags, x0
li x9, 2415919071
lbu x15, 8(x9)
fcvt.lu.d x17, f19, rtz
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x15, fflags, x0
li x20, 1090731720
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x17, dcsr, x20
li x8, 2415919037
flw f14, 7(x8)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x19
li x11, 2415919068
c.sd x14, 8(x11)
lui x18, 12288
div x16, x16, x13
fdiv.d f13, f17, f16, rmm
csrrs x19, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x8, 2415919056
lb x18, 3(x8)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, dyn
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x19, 4
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, dyn
csrrs x20, fflags, x0
fence.i
c.nop
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x19, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x18, 4
li x18, -6114913756821187826
csrrc x18, cycle, x18
fsgnjn.d f19, f17, f14
csrrs x20, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 6
c.srli x15, 15
c.addi x20, 25
srli x16, x14, 19
fltq.s x15, f17, f18
csrrs x18, fflags, x0
fclass.d x15, f15
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x15, 24
fmaxm.d f17, f16, f18
csrrs x17, fflags, x0
fcvt.s.w f15, x15, dyn
csrrs x13, fflags, x0
c.srli x13, 61
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x19, x19, x19
fence.i
li x8, 2415919069
ld x18, 14(x8)
fcvt.s.lu f15, x15, dyn
csrrs x13, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 13(x8)
fence.i
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x16
mulhu x13, x20, x14
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 14(x10)
fmv.x.w x14, f16
csrrs x20, fflags, x0
fclass.d x17, f14
csrrs x20, fflags, x0
fsgnj.s f17, f16, f13
csrrs x20, fflags, x0
fmin.d f19, f16, f20
csrrs x15, fflags, x0
mulw x14, x17, x17
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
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