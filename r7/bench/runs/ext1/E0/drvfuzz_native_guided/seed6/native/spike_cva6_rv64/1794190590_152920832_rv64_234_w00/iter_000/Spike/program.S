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
li x13, 0x7ec5c7cad5600d94
li x14, 0xcba4aa0e39caa0cf
li x15, 0x19166dbd8be90cad
li x16, 0x235c476fab304f15
li x17, 0x57beb9ca7a2d3dee
li x18, 0xf5cd9579051a3341
li x19, 0xa1d3e069869f9249
li x20, 0xe1136cf9c4a2a11c
li x8, 0x6e28c86421277f7f
fmv.d.x f13, x8
li x8, 0x7ab860ba30086941
fmv.d.x f14, x8
li x8, 0xc4f033e7b5ba0e42
fmv.d.x f15, x8
li x8, 0xa2ff814dd6afa14c
fmv.d.x f16, x8
li x8, 0xcc426122068ae394
fmv.d.x f17, x8
li x8, 0x1e601bbb0560f1eb
fmv.d.x f18, x8
li x8, 0xa5cf1f1abe20fee6
fmv.d.x f19, x8
li x8, 0x3f1785f130dcfcea
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8bd8429c931d1ad6
sd x10, 0(x9)
li x10, 0x6ff0fedd81c787da
sd x10, 8(x9)
li x10, 0x184820924f2e7fc3
sd x10, 16(x9)
li x10, 0xec0a97a6d91ddc5a
sd x10, 24(x9)
li x10, 0x2914af7b217ad65f
sd x10, 32(x9)
li x10, 0xfe2385ddbed8010b
sd x10, 40(x9)
li x10, 0xe4be7c197d7127a
sd x10, 48(x9)
li x10, 0xcb5793fcc98e45e3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
c.addi16sp sp, 16
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
csrrci x20, mtval, 0
fnmsub.s f19, f14, f14, f17, rdn
csrrs x17, fflags, x0
c.xor x13, x15
fadd.s f20, f15, f13, dyn
csrrs x19, fflags, x0
fence.i
c.addi16sp sp, 16
divu x18, x16, x20
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 14(x9)
csrrs x13, fflags, x0
mulhu x14, x20, x18
fence.i
fleq.d x14, f16, f19
csrrs x17, fflags, x0
fle.s x15, f13, f15
csrrs x20, fflags, x0
remu x20, x14, x13
fcvt.l.d x15, f19, rdn
csrrs x13, fflags, x0
c.or x13, x14
fminm.d f19, f13, f15
csrrs x19, fflags, x0
li x8, 2415919072
c.lw x14, 4(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x19, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x14
fminm.s f20, f16, f15
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 0(x12)
c.srli x14, 30
c.addi x14, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.l f15, x18, dyn
csrrs x20, fflags, x0
li x10, 2415919038
fld f15, 8(x10)
csrrs x20, fflags, x0
fmv.w.x f16, x17
csrrs x20, fflags, x0
c.andi x14, -23
li x10, 2415919040
flw f14, 16(x10)
csrrs x15, fflags, x0
fcvt.lu.d x17, f19, rdn
csrrs x16, fflags, x0
fmaxm.d f20, f14, f13
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x15
fround.d f18, f14, dyn
csrrs x17, fflags, x0
fmul.s f16, f13, f13, rtz
csrrs x13, fflags, x0
li x17, -6116162881142156033
csrrs x19, mtval2, x17
c.andi x14, -24
addiw x17, x13, -1294
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f18, f16, f19
csrrs x15, fflags, x0
c.subw x15, x13
li x12, 2415919072
lw x15, 2(x12)
fence.i
srai x13, x14, 30
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 29
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, 20
li x16, 8214290012214872388
csrrs x17, instret, x16
fmsub.d f14, f17, f15, f18, rne
csrrs x14, fflags, x0
fminm.d f19, f17, f15
csrrs x18, fflags, x0
mulhsu x16, x18, x15
fleq.d x20, f13, f16
csrrs x18, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 22
fround.s f17, f14, dyn
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 5(x12)
csrrs x15, fflags, x0
fence.i
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraiw x15, x18, 3
fcvt.w.d x15, f17, rup
csrrs x20, fflags, x0
fmax.d f19, f18, f19
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 5(x8)
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x20
fence.i
fsub.s f13, f13, f20, rdn
csrrs x19, fflags, x0
fli.s f17, 65536.0
csrrs x20, fflags, x0
sllw x16, x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
fadd.s f18, f18, f16, dyn
csrrs x19, fflags, x0
remu x15, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
remuw x20, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x15, x19
c.andi x14, 6
mulh x14, x13, x16
flt.d x17, f18, f14
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x15
sub x14, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x14, x17, x14
fleq.d x16, f15, f15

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