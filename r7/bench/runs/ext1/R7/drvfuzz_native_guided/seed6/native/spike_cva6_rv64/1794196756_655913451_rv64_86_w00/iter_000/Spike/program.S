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
li x13, 0xb3b00f01fc31ac0b
li x14, 0xe7028e0cdcf6c19
li x15, 0x196add09a8b641b1
li x16, 0xff0edf2ec31b1d56
li x17, 0x6cb4f4c981a6ffba
li x18, 0x9ced0507e990a465
li x19, 0xce145d11920611b7
li x20, 0xf120aabc60943731
li x8, 0x50f60f0f5877dde1
fmv.d.x f13, x8
li x8, 0xc7bc710480428306
fmv.d.x f14, x8
li x8, 0x6f0238f45c11caf3
fmv.d.x f15, x8
li x8, 0x69336dd81983883c
fmv.d.x f16, x8
li x8, 0x8a5cc2e2a46a90e7
fmv.d.x f17, x8
li x8, 0x3a61f3b5e76ef8de
fmv.d.x f18, x8
li x8, 0x64067829d5863a9
fmv.d.x f19, x8
li x8, 0xbe554066caf4ce1e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x52bed5939ee19c70
sd x10, 0(x9)
li x10, 0xf1e8640f48487fdc
sd x10, 8(x9)
li x10, 0x1668c00582bdfd7d
sd x10, 16(x9)
li x10, 0xa7e79a1e9daf8aa
sd x10, 24(x9)
li x10, 0xe0a469b2dcd79c0
sd x10, 32(x9)
li x10, 0x61a197495997ff59
sd x10, 40(x9)
li x10, 0xead3f84d6dc0ca1d
sd x10, 48(x9)
li x10, 0x19486cc6b0fa4387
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
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x9)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f18, f14
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x19, x15, 5
fleq.d x17, f20, f19
csrrs x16, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x12)
fmin.s f13, f16, f13
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
fsgnjn.d f13, f19, f16
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fcvt.s.d f15, f14, rdn
csrrs x14, fflags, x0
li x10, 2415919068
lh x18, 2(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
srliw x16, x15, 6
fnmadd.s f13, f20, f14, f16, rdn
csrrs x16, fflags, x0
c.mv x20, x18
csrrwi x19, instret, 3
fcvt.w.d x14, f13, rne
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x14, 27
fence.i
fence.i
fli.d f20, 0.375
csrrs x16, fflags, x0
remuw x15, x15, x18
div x20, x18, x16
fltq.s x20, f16, f20
csrrs x20, fflags, x0
remu x16, x19, x19
fcvt.lu.d x14, f17, dyn
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x16, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x17, -1345
csrrci x13, mtval, 30
feq.s x15, f13, f16
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2194384823 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2235410453 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.d x13, f14
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x16
li x18, 31
csrrs x17, fflags, x18
fdiv.s f20, f14, f16, dyn
csrrs x19, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 12(x11)
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x14
fence.i
fleq.s x17, f16, f20
csrrs x13, fflags, x0
c.add x19, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 4(x9)
fence.i
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 11(x11)
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 27
remu x14, x16, x19
or x17, x13, x15
fminm.s f19, f19, f16
csrrs x20, fflags, x0
remu x20, x18, x16
fence.i
fminm.d f16, f17, f16
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, rup
csrrs x13, fflags, x0
c.addw x14, x13
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 2(x11)
csrrs x13, fflags, x0
fmv.d.x f14, x17
csrrs x19, fflags, x0
fcvt.l.s x20, f19, rne
csrrs x14, fflags, x0
li x9, 2415919049
c.sd x14, 16(x9)
fence.i
flt.s x13, f15, f13
csrrs x17, fflags, x0
remw x17, x20, x17
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x13
c.addi16sp sp, 16
fmv.x.w x19, f18
csrrs x16, fflags, x0
sllw x19, x16, x18
mulh x15, x16, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, 282
li x12, 2415919050
lhu x15, 11(x12)
fltq.s x19, f16, f15
csrrs x15, fflags, x0
fcvt.s.l f18, x18, rup
csrrs x20, fflags, x0
fleq.s x20, f15, f18
csrrs x15, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.wu f16, x17, dyn
csrrs x13, fflags, x0
fcvt.s.w f15, x15, rdn
csrrs x18, fflags, x0
c.addw x14, x13
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 3(x12)
div x19, x17, x19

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