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
li x13, 0xf8c6ef1f0e9b4f30
li x14, 0xd3310cde9c4e29a9
li x15, 0xd2b4933794411c6
li x16, 0xd112765e5aa55175
li x17, 0x3dcbc23cf43a1244
li x18, 0x586edeb04b9c050b
li x19, 0x9dcd853fb9760a1f
li x20, 0xcc3221e773e64b40
li x8, 0xcf70598036733910
fmv.d.x f13, x8
li x8, 0xe14c1e01378310c8
fmv.d.x f14, x8
li x8, 0x5fea929d2f808d23
fmv.d.x f15, x8
li x8, 0x8930e7770e399d7e
fmv.d.x f16, x8
li x8, 0x8e156da08cdd270c
fmv.d.x f17, x8
li x8, 0x2167fdc94c57c8e6
fmv.d.x f18, x8
li x8, 0x54974f19f1fa0b8c
fmv.d.x f19, x8
li x8, 0xe746f13e06e3535
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3c7fde8d89697a12
sd x10, 0(x9)
li x10, 0xf756c87fe2e70c4c
sd x10, 8(x9)
li x10, 0x9c6c9dd53fc4f2a2
sd x10, 16(x9)
li x10, 0xc4626e5fac2b6f9e
sd x10, 24(x9)
li x10, 0x1850092fb7f731d2
sd x10, 32(x9)
li x10, 0x8c9fb684f53e64ff
sd x10, 40(x9)
li x10, 0xaf2b6e8b3b702dd8
sd x10, 48(x9)
li x10, 0x77e0f2ffa7d2a56a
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
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 11
fmul.d f19, f13, f18, rup
csrrs x18, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, dyn
csrrs x20, fflags, x0
c.lui x13, 0xffffc
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x19, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919071
c.sdsp x18, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2178639001253995023 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6540118563766482165 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f15, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919038
c.ldsp x17, 16(sp)
c.ebreak
mulhsu x15, x18, x20
c.xor x13, x14
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x16
fli.s f13, 2.0
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919043
c.sw x14, 4(x8)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f14, f20, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x13, x16, x18
divu x15, x20, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x17, x14, x14
fence.i
li x2, 2415919068
c.ldsp x19, 0(sp)
fminm.s f19, f16, f16
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1739452008 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1222691875 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
subw x14, x16, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x19
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 16(x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fcvt.d.lu f17, x18, rup
csrrs x14, fflags, x0
li x11, 2415919038
flw f15, 11(x11)
csrrs x20, fflags, x0
fence.i
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 13(x11)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x10)
mulw x15, x18, x18
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 8(x10)
fcvt.s.wu f16, x14, rmm
csrrs x15, fflags, x0
fminm.d f13, f14, f20
csrrs x18, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.lui x16, 0x5
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x18
fcvt.wu.d x16, f20, dyn
csrrs x19, fflags, x0
li x8, 2415919047
c.sd x14, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x16, x14, x19
addi x13, x18, 709
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, dyn
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 16(x8)
csrrwi x20, dpc, 29
fmax.s f13, f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -5
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x20, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x14, -249
c.addiw x19, 15
c.add x14, x16
fcvt.l.s x20, f18, rmm
csrrs x20, fflags, x0
fence.i
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 12(x9)
div x18, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.d f17, f13, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.wu f20, x16
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x20, x20, x19
li x9, 2415919037
flw f13, 8(x9)
csrrs x16, fflags, x0
remw x16, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.li x18, -2
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x19, dpc, 22
fltq.s x20, f15, f17
csrrs x16, fflags, x0
sltiu x18, x17, 422
li x18, -7027672974132670829
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, mscratch, x18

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