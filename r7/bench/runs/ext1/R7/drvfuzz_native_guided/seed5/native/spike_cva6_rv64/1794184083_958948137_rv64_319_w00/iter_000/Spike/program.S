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
li x13, 0xdc0882f5da1c6aab
li x14, 0x63b88dfb4ada6271
li x15, 0x4ec166855240d68b
li x16, 0xd513110fc1b93e3a
li x17, 0x613f2e8b793f6868
li x18, 0xb762cb601e641cd8
li x19, 0x5a5a3900dbcde30c
li x20, 0x3ab02ba644a271b7
li x8, 0xc51c67d8105286f6
fmv.d.x f13, x8
li x8, 0x95bcf9c8e0432ce9
fmv.d.x f14, x8
li x8, 0xd701b939f2adad50
fmv.d.x f15, x8
li x8, 0xd845c2b031c5952a
fmv.d.x f16, x8
li x8, 0xad715beff697f03d
fmv.d.x f17, x8
li x8, 0x7c2865d2fe0d7bef
fmv.d.x f18, x8
li x8, 0xc08df82c3843c5c
fmv.d.x f19, x8
li x8, 0xd7101b38186803bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf774665abeda7ad1
sd x10, 0(x9)
li x10, 0x8585d68186b3cde8
sd x10, 8(x9)
li x10, 0xef597e86ea1ff58b
sd x10, 16(x9)
li x10, 0x50a6af64d9a53e2
sd x10, 24(x9)
li x10, 0x343aa958d2a899e3
sd x10, 32(x9)
li x10, 0xcefd1b16527b8da9
sd x10, 40(x9)
li x10, 0x9d1cf205e423aaf3
sd x10, 48(x9)
li x10, 0xf3eedbb99ba48bae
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
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
add x13, x14, x20
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x14
fence.i
c.addiw x15, -8
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x19, x14
fdiv.s f18, f20, f15, rmm
csrrs x13, fflags, x0
lui x17, 376832
fdiv.s f13, f19, f18, rmm
csrrs x20, fflags, x0
c.ebreak
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x18
mul x13, x16, x14
fmadd.s f13, f17, f19, f13, rtz
csrrs x18, fflags, x0
fmsub.s f15, f19, f13, f15, dyn
csrrs x19, fflags, x0
fcvt.d.l f16, x15, rtz
csrrs x13, fflags, x0
sll x17, x13, x16
mul x15, x19, x16
fence.i
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 141119200 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2040953261 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x14, x16, x13
remw x20, x18, x17
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 6(x8)
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x16, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x20, 4
c.addw x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x20, f13, f19
csrrs x13, fflags, x0
fdiv.s f13, f18, f18, rne
csrrs x19, fflags, x0
fmadd.s f16, f13, f15, f16, rtz
csrrs x13, fflags, x0
c.li x14, 6
fminm.s f18, f18, f14
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x13, fflags, x0
remuw x17, x13, x18
srl x16, x14, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x18, fflags, x0
fence.i
fence.i
c.and x15, x15
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x17, x20
csrrsi x14, dcsr, 23
li x15, 2
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, frm, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
csrrs x15, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x16, x18
fnmsub.s f19, f13, f15, f19, rtz
csrrs x13, fflags, x0
fround.d f20, f13, rdn
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fcvt.d.l f18, x19, dyn
csrrs x20, fflags, x0
fnmadd.s f16, f19, f14, f16, rup
csrrs x13, fflags, x0
c.and x15, x15
c.addi x20, -1
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x15
fli.d f13, 0.75
csrrs x18, fflags, x0
fence.tso
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x17, x16
fltq.s x18, f13, f19
csrrs x20, fflags, x0
divw x15, x17, x19
divuw x19, x18, x15
fcvt.d.s f17, f19
csrrs x20, fflags, x0
fcvt.s.l f20, x13, dyn
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x16
fnmadd.s f16, f14, f16, f13, rne
csrrs x17, fflags, x0
fcvt.d.lu f13, x20, rup
csrrs x17, fflags, x0
xori x15, x20, 987
c.andi x13, -30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x16, f18, f17
csrrs x20, fflags, x0
fnmsub.d f13, f17, f18, f18, dyn
csrrs x19, fflags, x0
srli x18, x19, 1
fmul.s f14, f19, f17, dyn
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x20, 1083
fmaxm.d f18, f18, f18
csrrs x14, fflags, x0
fnmsub.d f20, f19, f17, f13, rdn
csrrs x16, fflags, x0
fcvt.wu.d x19, f19, dyn
csrrs x20, fflags, x0
fence.i
li x17, -5261552814611403393
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x19, cycle, x17
lui x15, 544768
fli.s f19, 0.625
csrrs x14, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x12)
li x15, -8585666844723277968
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, mtval, x15
c.andi x13, 22
li x19, 1 # SDModel boundary_value: integer boundary operand
xor x18, x19, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rmm
csrrs x15, fflags, x0
fround.d f15, f13, rup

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