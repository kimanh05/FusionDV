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
li x13, 0xa3b8999fe3d6f010
li x14, 0x69a564f8c493777a
li x15, 0x4a3c340120143c1e
li x16, 0x205e8e5d0cb17ba7
li x17, 0x2fcc0ced7e4105e0
li x18, 0x589f9c5ea814dd58
li x19, 0x8b0ff17c20dcfc0a
li x20, 0x4eac8234ea28ba66
li x8, 0xfed64221604a9a03
fmv.d.x f13, x8
li x8, 0x9a20dfbe8f048afe
fmv.d.x f14, x8
li x8, 0x6ad6fac0e9b80b0e
fmv.d.x f15, x8
li x8, 0x6e7d2f6561616657
fmv.d.x f16, x8
li x8, 0xc5e233cd31d7e117
fmv.d.x f17, x8
li x8, 0x59c8a379b075f7c0
fmv.d.x f18, x8
li x8, 0x2d1a53eb4057a1d1
fmv.d.x f19, x8
li x8, 0x254dc9e02344e916
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6e6f53db07244c78
sd x10, 0(x9)
li x10, 0xbabcce7cdd2e9c09
sd x10, 8(x9)
li x10, 0xf0e1fb4fefc51799
sd x10, 16(x9)
li x10, 0xcee5a1ee8edb6d3b
sd x10, 24(x9)
li x10, 0xe6ffd01800ae662d
sd x10, 32(x9)
li x10, 0x9b74f2c557c3b33e
sd x10, 40(x9)
li x10, 0x4963cd391ead71c4
sd x10, 48(x9)
li x10, 0x2633eca98bb10002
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
li x16, -7954269180933633232
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch1, x16
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919042
lh x13, 6(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x13
fence.i
fence.i
li x10, 2415919037
c.ld x15, 8(x10)
mulhu x17, x15, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x20
c.ebreak
fround.d f17, f17, dyn
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltiu x13, x16, -525
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x16, x20, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x15, x20
mulhsu x16, x18, x18
c.srai x14, 53
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, -243
rem x17, x18, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f16, f20, f20
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 11(x10)
li x2, 2415919052
c.sdsp x18, 16(sp)
c.addw x13, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, rtz
csrrs x19, fflags, x0
fround.d f14, f20, rtz
csrrs x14, fflags, x0
slli x20, x13, 46
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
fltq.s x14, f15, f19
csrrs x18, fflags, x0
fence.i
fleq.d x16, f17, f18
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
c.nop
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x15, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rup
csrrs x13, fflags, x0
li x10, 2415919038
lhu x16, 8(x10)
fcvt.lu.d x19, f17, dyn
csrrs x17, fflags, x0
fsub.d f20, f16, f15, dyn
csrrs x14, fflags, x0
fminm.s f15, f17, f16
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x17, -9223372036854775805
csrrs x16, mcause, x17
fmsub.s f15, f17, f17, f16, rne
csrrs x20, fflags, x0
fence.i
fltq.s x18, f14, f16
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
remuw x17, x15, x15
li x17, -1885715554052227720
csrrs x14, dpc, x17
fli.d f13, 1.0
csrrs x18, fflags, x0
li x2, 2415919047
c.lwsp x14, 0(sp)
fsgnj.s f17, f18, f13
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
fminm.s f16, f19, f19
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fence.i
remu x20, x17, x18
xor x20, x15, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
fnmadd.s f18, f17, f17, f14, rmm
csrrs x16, fflags, x0
li x9, 2415919065
sh x15, 2(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x20
csrrs x16, fflags, x0
fmul.d f13, f15, f15, dyn
csrrs x18, fflags, x0
fence.i
sll x18, x16, x17
rem x14, x13, x14
sltiu x20, x16, -777
li x14, 2767547822591487048
csrrs x17, dscratch0, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
fmadd.d f20, f19, f19, f17, dyn
csrrs x18, fflags, x0
fround.s f14, f19, rup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
fcvt.s.w f15, x13, dyn
csrrs x17, fflags, x0
fsqrt.d f18, f15, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f16, f13, rne # Post data-sensitive cleanup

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