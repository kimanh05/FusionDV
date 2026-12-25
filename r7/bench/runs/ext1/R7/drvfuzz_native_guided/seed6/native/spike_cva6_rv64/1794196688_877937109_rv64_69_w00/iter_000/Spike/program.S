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
li x13, 0x892ebf07d6ed9fc2
li x14, 0xee73310585cb2548
li x15, 0xce5304bce9f1b906
li x16, 0x39b1fd12b0023dba
li x17, 0x7a529f2534f5af64
li x18, 0x70d6ea5a846c29ec
li x19, 0x2d75c1d4c216758
li x20, 0x166b965fb625cd26
li x8, 0x1d3e043405a42d04
fmv.d.x f13, x8
li x8, 0x6b1c09b8d5d16261
fmv.d.x f14, x8
li x8, 0x1dbc78169aacfa81
fmv.d.x f15, x8
li x8, 0x6cd9679152e06845
fmv.d.x f16, x8
li x8, 0x3fed75baec9e586d
fmv.d.x f17, x8
li x8, 0x3c3a0bed597dc104
fmv.d.x f18, x8
li x8, 0xc693e3c26bd2568a
fmv.d.x f19, x8
li x8, 0xc214bced1d79b4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8b99df818e6c8e48
sd x10, 0(x9)
li x10, 0x551c0136c399aab6
sd x10, 8(x9)
li x10, 0x4c29d312ff858a53
sd x10, 16(x9)
li x10, 0x2bce52864f49e16f
sd x10, 24(x9)
li x10, 0x494bc1e67b029197
sd x10, 32(x9)
li x10, 0x1ac7fc15b44b45ca
sd x10, 40(x9)
li x10, 0x571b02236bc51e17
sd x10, 48(x9)
li x10, 0x30e1805c3cab2e8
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
fence.i
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f15, f13, f17, rne
csrrs x17, fflags, x0
fmul.d f13, f15, f16, dyn
csrrs x15, fflags, x0
li x9, 2415919033
c.ld x14, 0(x9)
fcvt.wu.d x20, f19, dyn
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x13, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x10)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x16, x20, 763
fmaxm.s f20, f13, f20
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.sub x14, x14
fcvtmod.w.d x20, f15, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.s x16, f19, rup
csrrs x15, fflags, x0
li x9, 2415919037
sh x16, 0(x9)
fltq.s x20, f19, f19
csrrs x16, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 9(x9)
csrrs x18, fflags, x0
fcvt.s.w f14, x16, rdn
csrrs x20, fflags, x0
fence.i
froundnx.s f15, f16, rmm
csrrs x19, fflags, x0
c.li x16, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f16, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x13
remu x14, x14, x15
li x8, 2415919048
lhu x15, 3(x8)
fadd.d f20, f18, f18, dyn
csrrs x13, fflags, x0
fcvt.s.lu f18, x14, dyn
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x18
li x2, 2415919070
c.ldsp x19, 16(sp)
fence o, iow
mulhsu x14, x14, x14
fmin.d f17, f18, f15
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, -787
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 27
fsgnjx.s f16, f14, f17
csrrs x19, fflags, x0
csrrwi x20, instret, 16
mulh x15, x18, x13
mulhsu x15, x19, x13
li x9, 2415919056
c.lw x15, 12(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x19, x16
fcvt.d.s f17, f15
csrrs x17, fflags, x0
c.srai x15, 12
fence.i
li x11, 2415919056
c.sd x13, 8(x11)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 6(x9)
fli.d f16, 0.75
csrrs x18, fflags, x0
fcvt.d.l f17, x17, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x18, x17, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 55
c.xor x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, rmm
csrrs x19, fflags, x0
fmsub.d f13, f13, f18, f19, rtz
csrrs x13, fflags, x0
li x8, 2415919048
lbu x14, 9(x8)
li x14, -1823883647821351104
csrrw x16, time, x14
fmax.s f17, f14, f14
csrrs x13, fflags, x0
li x11, 2415919034
flw f19, 5(x11)
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x13, dyn
csrrs x18, fflags, x0
fltq.s x19, f14, f17
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 13
li x8, 2415919044
lh x17, 15(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x20, x15, x16
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, rne
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x20, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x20, x20, x18
andi x16, x15, -1311
fence.i
fadd.d f19, f14, f18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.slli x18, 39
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access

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