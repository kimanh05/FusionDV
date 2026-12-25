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
li x13, 0xe6800664eb21cb3d
li x14, 0x91554d5d7faac0be
li x15, 0x9b7fa67487c153e
li x16, 0x5c8da441d9f3b957
li x17, 0xa415aa9fea2fe883
li x18, 0x63e17092a07767f8
li x19, 0xa30d745d8db1fb16
li x20, 0xd083178e79e2e654
li x8, 0x7d2e11a415c7b60f
fmv.d.x f13, x8
li x8, 0x841bd7c4339db1ce
fmv.d.x f14, x8
li x8, 0x5ef84fce6635085
fmv.d.x f15, x8
li x8, 0x152cf90a9a0ecffd
fmv.d.x f16, x8
li x8, 0x766ae4ec62c69a94
fmv.d.x f17, x8
li x8, 0x9279a952741e3fe0
fmv.d.x f18, x8
li x8, 0x4768b22462287fe4
fmv.d.x f19, x8
li x8, 0x17b6cffbc69cd4d9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbc7fe7e87a4933b7
sd x10, 0(x9)
li x10, 0xd4e116abe23e1abf
sd x10, 8(x9)
li x10, 0xd446683abfddaf6b
sd x10, 16(x9)
li x10, 0x8129c97b5927458a
sd x10, 24(x9)
li x10, 0x52aaed9868f259da
sd x10, 32(x9)
li x10, 0xb5e733232e8b1d05
sd x10, 40(x9)
li x10, 0xffcc50ccbe0d2631
sd x10, 48(x9)
li x10, 0x5ed0794d350c0e7f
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
fround.d f18, f14, dyn
csrrs x15, fflags, x0
sra x16, x16, x13
fmaxm.s f14, f14, f13
csrrs x20, fflags, x0
li x2, 2415919055
c.ldsp x14, 8(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, rne
csrrs x14, fflags, x0
fence.i
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 4(x9)
fcvt.d.l f18, x13, rne
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f15, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 14(x8)
fleq.s x16, f17, f14
csrrs x16, fflags, x0
fle.d x13, f14, f14
csrrs x19, fflags, x0
fence.i
fence.i
fence.i
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x15, x18, x20
csrrsi x13, fcsr, 29
fence.i
li x12, 2415919040
c.ld x15, 16(x12)
addi x15, x19, -409
fminm.s f14, f13, f13
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7239679307288731568 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4246177550869003544 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
addi x16, x19, 990
fnmadd.s f16, f13, f14, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919055
c.sdsp x13, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x14, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x13
c.ebreak
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x10, 2415919071
lhu x20, 5(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x17, 30
fence.i
fsgnj.s f14, f17, f17
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x15, x13, 30
fmv.x.d x17, f19
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
andi x17, x20, 1943
fcvt.w.s x14, f18, rdn
csrrs x16, fflags, x0
fsgnjn.s f14, f16, f16
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x17, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
csrrci x17, mcause, 16
li x18, 40
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x13, fcsr, x18
divw x14, x15, x18
mulhu x20, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 0(sp)
li x11, 2415919061
lw x16, 3(x11)
fcvt.lu.d x20, f15, rdn
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
fmv.d.x f19, x18
csrrs x17, fflags, x0
fence.i
fnmadd.s f18, f20, f14, f19, rdn
csrrs x15, fflags, x0
fmadd.d f18, f20, f18, f20, dyn
csrrs x17, fflags, x0
fmadd.s f18, f14, f16, f15, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
mulw x14, x19, x19
divw x19, x13, x15
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 9(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rne
csrrs x14, fflags, x0
feq.s x16, f16, f16
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x16, -19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.sub x13, x15
rem x16, x19, x15
remu x14, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 10(x11)
li x8, 2415919043
c.sw x14, 12(x8)
fdiv.d f14, f16, f14, rdn
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f17, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f14, f19, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 974688712 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 769219751 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 4(sp)
ori x20, x14, -1838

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