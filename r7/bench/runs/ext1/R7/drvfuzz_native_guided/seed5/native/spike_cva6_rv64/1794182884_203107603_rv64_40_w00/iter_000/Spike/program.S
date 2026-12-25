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
li x13, 0x75f833b86f372344
li x14, 0x88c42fdd6f6b2fbb
li x15, 0x74d6c0ccf9f5ccd6
li x16, 0x63528508c17261d8
li x17, 0x15228c696676c3f7
li x18, 0xd99a17f6b3f038ea
li x19, 0x9089c064d5f197b0
li x20, 0x3c416d1113bf1825
li x8, 0x16f478b8dacd9180
fmv.d.x f13, x8
li x8, 0xe802374daf53bf22
fmv.d.x f14, x8
li x8, 0x54aa77f4356c41c8
fmv.d.x f15, x8
li x8, 0x1188c31a34b23da2
fmv.d.x f16, x8
li x8, 0x5ec4e7bee6ba52b1
fmv.d.x f17, x8
li x8, 0xa9e903b2c1a20153
fmv.d.x f18, x8
li x8, 0x7286382e31f126ef
fmv.d.x f19, x8
li x8, 0xc7a87d2532010019
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x23d530d1d805b167
sd x10, 0(x9)
li x10, 0x3b5542878d345086
sd x10, 8(x9)
li x10, 0x5ee3cd73fa18bc4c
sd x10, 16(x9)
li x10, 0xda446a1190a50dfc
sd x10, 24(x9)
li x10, 0x5aeab7861ae339b4
sd x10, 32(x9)
li x10, 0x80a6578a7d652f38
sd x10, 40(x9)
li x10, 0x7f3f2b49904097de
sd x10, 48(x9)
li x10, 0xa175d2fce58ac267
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
c.srli x14, 7
fltq.s x17, f14, f20
csrrs x15, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f19, f14, f19
csrrs x20, fflags, x0
fmaxm.d f13, f15, f15
csrrs x16, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x17, 51
li x10, 2415919041
c.sw x13, 16(x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, rmm
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f13, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x16, f19, f15
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x15, x13
fleq.s x16, f15, f16
csrrs x20, fflags, x0
divu x16, x19, x13
mulw x16, x14, x18
remu x13, x18, x14
li x9, 2415919042
c.lw x14, 12(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.d x16, f17, rne
csrrs x17, fflags, x0
fcvt.w.s x13, f15, rne
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
fcvt.s.wu f17, x13, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1450925120 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 50508876 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x20, 61
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x15, x13
srl x15, x19, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x17
csrrci x15, dscratch0, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x14
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x13, x15
fleq.d x16, f19, f14
csrrs x14, fflags, x0
fcvt.wu.d x14, f13, rup
csrrs x19, fflags, x0
fence.i
slliw x18, x16, 28
fence.i
srl x14, x14, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x16, x16, 17
froundnx.s f20, f18, rne
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x14
fnmsub.s f14, f20, f13, f18, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f13, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f14, x14, rtz
csrrs x18, fflags, x0
li x11, 2415919057
lbu x17, 14(x11)
fence.i
li x11, 2415919061
lb x18, 6(x11)
fnmsub.d f15, f17, f18, f15, rtz
csrrs x20, fflags, x0
flt.s x13, f20, f13
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x13, x14
mulh x17, x14, x20
csrrsi x17, dscratch1, 29
fcvt.s.l f15, x15, rmm
csrrs x19, fflags, x0
rem x16, x15, x20
li x9, 2415919054
lbu x17, 8(x9)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
c.li x18, -29
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 8
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, mcause, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvtmod.w.d x14, f19, rtz
csrrs x18, fflags, x0
li x17, -981900040418939757
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch0, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919051
c.swsp x16, 12(sp)
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x19, fflags, x0
add x13, x14, x15
li x12, 2415919061
ld x19, 3(x12)
c.addiw x20, -28
froundnx.s f17, f14, rdn
csrrs x16, fflags, x0
fdiv.s f13, f17, f14, dyn
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x17
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup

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