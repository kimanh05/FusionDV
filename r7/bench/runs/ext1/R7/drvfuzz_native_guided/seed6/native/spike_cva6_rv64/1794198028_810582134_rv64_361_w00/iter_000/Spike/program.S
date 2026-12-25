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
li x13, 0x7e1715c7524f9cdc
li x14, 0x14a4ea2bc2d2c21
li x15, 0xfb45b1cf3d56f040
li x16, 0xbe358e54430a506d
li x17, 0x21d8f913cc66d902
li x18, 0x8b5b0aa8350cde6e
li x19, 0x5f2a37553e06af31
li x20, 0xf454e9ffbcdb817a
li x8, 0xab18652f2c2464d0
fmv.d.x f13, x8
li x8, 0x9a7cf92ad11e65e3
fmv.d.x f14, x8
li x8, 0x695259c52c2b14e1
fmv.d.x f15, x8
li x8, 0xfd8d436313370585
fmv.d.x f16, x8
li x8, 0xadf6505e6ccdff37
fmv.d.x f17, x8
li x8, 0x9b939730551b7523
fmv.d.x f18, x8
li x8, 0x8a135202bbc3fc64
fmv.d.x f19, x8
li x8, 0x92136760938b3e60
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3f5f2e12cbb34b8c
sd x10, 0(x9)
li x10, 0x100f5134793f81ca
sd x10, 8(x9)
li x10, 0x948fb12619ee37b5
sd x10, 16(x9)
li x10, 0xef74d2f957af531a
sd x10, 24(x9)
li x10, 0x77641efc730012a3
sd x10, 32(x9)
li x10, 0x7963bf249c211496
sd x10, 40(x9)
li x10, 0xd63f18269668a90
sd x10, 48(x9)
li x10, 0x406ae3d3f4df4026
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
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 1(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f15, 0.625
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f19, f15, f13, dyn
csrrs x16, fflags, x0
mulhu x17, x15, x20
li x8, 2415919064
lw x13, 12(x8)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 4(x11)
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x17, x20, x16
li x2, 2415919064
c.swsp x18, 4(sp)
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x14, fflags, x0
fround.s f19, f15, rmm
csrrs x16, fflags, x0
c.ebreak
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f14, f19, f17, f17, rtz
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
fcvt.d.s f14, f17
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 1804
sraiw x17, x17, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
slt x18, x17, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x14
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 12(x11)
fence.i
mulh x13, x15, x18
c.ebreak
c.addi16sp sp, 16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
fnmadd.s f15, f18, f19, f15, rmm
csrrs x19, fflags, x0
li x15, 5435340528963210060
csrrw x20, mtval2, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x13, fflags, x0
fmsub.d f14, f18, f13, f13, rup
csrrs x19, fflags, x0
c.srli x13, 13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
sub x13, x15, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x17
li x9, 2415919042
sb x18, 16(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x18
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 14(x11)
csrrs x20, fflags, x0
lui x14, 815104
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x15, x13
mulh x13, x19, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x13, x13
fsgnjn.s f16, f17, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fcvt.s.l f16, x20, rne
csrrs x15, fflags, x0
sllw x13, x19, x18
li x13, 97
csrrs x20, fcsr, x13
feq.d x16, f20, f19
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919072
c.sw x15, 4(x12)
fnmsub.s f20, f18, f13, f14, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, dyn
csrrs x13, fflags, x0
fsgnjn.s f20, f20, f15
csrrs x14, fflags, x0
fsgnjx.s f13, f17, f13
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 31
rem x13, x17, x18
fcvt.d.s f13, f20
csrrs x19, fflags, x0
fence.i
fmaxm.d f16, f20, f19
csrrs x16, fflags, x0
feq.s x13, f18, f14
csrrs x20, fflags, x0
c.addi x14, -18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x14, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919071
c.sw x13, 16(x10)
li x2, 2415919054
c.lwsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x15
li x11, 2415919036
lwu x18, 4(x11)
csrrwi x14, dscratch0, 14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rne
csrrs x17, fflags, x0
li x2, 2415919061
c.sdsp x16, 0(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x18
li x2, 2415919064
c.ldsp x16, 8(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rtz
csrrs x17, fflags, x0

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