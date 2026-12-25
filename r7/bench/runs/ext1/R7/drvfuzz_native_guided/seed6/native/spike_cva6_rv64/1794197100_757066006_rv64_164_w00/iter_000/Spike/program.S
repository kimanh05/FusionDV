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
li x13, 0x9231913f9d646db
li x14, 0xef8af461e5a36ee0
li x15, 0x6e7d3b1efcaa6aba
li x16, 0xe9135052d9eacc2f
li x17, 0x8a578c6d0907630c
li x18, 0xf770c1c603fec8b1
li x19, 0xf9a611f38d8e2097
li x20, 0xc39df02e73a0aab8
li x8, 0x882bfd5346a052f2
fmv.d.x f13, x8
li x8, 0x47973a749f314255
fmv.d.x f14, x8
li x8, 0x7eac32c7969cc9e2
fmv.d.x f15, x8
li x8, 0x9d420e4e5ad16bd7
fmv.d.x f16, x8
li x8, 0x27780586b71e98d7
fmv.d.x f17, x8
li x8, 0x665fc8ed0d052f44
fmv.d.x f18, x8
li x8, 0xe420b461ea3b7fd
fmv.d.x f19, x8
li x8, 0xba7e9fae589feb0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4224ffeea1b05c7a
sd x10, 0(x9)
li x10, 0xde9e58f4a7867cf9
sd x10, 8(x9)
li x10, 0xfb066da8c8ed2678
sd x10, 16(x9)
li x10, 0x3a6156ea30ad1571
sd x10, 24(x9)
li x10, 0xf227006cb8e467ba
sd x10, 32(x9)
li x10, 0x9dc42f39b92cecb7
sd x10, 40(x9)
li x10, 0x9c73ccda508bb2c1
sd x10, 48(x9)
li x10, 0xb77b9c46efe1dfce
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f14, f20, f16
csrrs x14, fflags, x0
fmv.x.w x13, f13
csrrs x17, fflags, x0
mul x13, x13, x17
fmaxm.s f15, f17, f19
csrrs x19, fflags, x0
mulw x13, x20, x18
c.sub x15, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 22
fence.i
c.srli x15, 62
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, rtz
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x17, x14
fdiv.s f19, f14, f16, rup
csrrs x19, fflags, x0
froundnx.d f13, f13, rne
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, dyn
csrrs x17, fflags, x0
fnmadd.d f16, f20, f20, f18, rmm
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 9(x8)
csrrs x18, fflags, x0
fadd.d f19, f16, f13, dyn
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.d f17, f19, f15, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 14
fcvt.d.w f14, x14
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmadd.s f13, f14, f14, f19, rdn
csrrs x18, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 8(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x17
fcvt.w.s x18, f17, rmm
csrrs x20, fflags, x0
fence.i
csrrsi x13, instret, 7
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x14
remu x13, x13, x17
fmin.d f20, f15, f16
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x20
fcvt.l.d x14, f15, rmm
csrrs x16, fflags, x0
c.ebreak
fcvt.l.s x19, f15, dyn
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 1(x8)
li x12, 2415919071
c.lw x13, 12(x12)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x19
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x20, x17, x14
mulw x17, x19, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x17, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 142
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x17, fcsr, x20
fence iw, iw
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
fmsub.d f20, f14, f18, f16, rne
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f17, 32768.0
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, dyn
csrrs x15, fflags, x0
slli x19, x15, 30
c.mv x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x17, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x16, 55
fsgnjn.s f17, f14, f16
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f19, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x15, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x16
or x18, x17, x13
flt.s x19, f15, f15
csrrs x14, fflags, x0
fle.s x13, f16, f18
csrrs x18, fflags, x0
fence.i
fadd.d f17, f13, f16, dyn
csrrs x17, fflags, x0
c.ebreak
add x15, x19, x16
fleq.d x19, f13, f20
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f20, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, rne # Post data-sensitive cleanup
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