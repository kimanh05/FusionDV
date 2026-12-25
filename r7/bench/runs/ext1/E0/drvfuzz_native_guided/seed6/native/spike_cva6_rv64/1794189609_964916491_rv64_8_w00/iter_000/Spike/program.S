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
li x13, 0x68ef94d181b8e5de
li x14, 0xe6243fcd69698b1f
li x15, 0x3a473030d81e6983
li x16, 0x57ca45504ec0dbc1
li x17, 0xf868d47312cee601
li x18, 0x67c04a7e91ed040
li x19, 0x48735b7a794b41b
li x20, 0xa9c962f5e965bd7d
li x8, 0x7225ac6b8a6c4e80
fmv.d.x f13, x8
li x8, 0xbdc78af9b7cca1d4
fmv.d.x f14, x8
li x8, 0xdc52a35ad9d8d301
fmv.d.x f15, x8
li x8, 0x6fa31f83a8342958
fmv.d.x f16, x8
li x8, 0x8d68562565de31c2
fmv.d.x f17, x8
li x8, 0x44987f950bfc4b28
fmv.d.x f18, x8
li x8, 0xbc8d73238dfcb89f
fmv.d.x f19, x8
li x8, 0x2934fbca1642b444
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x46f122cebee94be2
sd x10, 0(x9)
li x10, 0x44e1c4b3e164d0ba
sd x10, 8(x9)
li x10, 0x110442e8691ac59a
sd x10, 16(x9)
li x10, 0xa31a415c20b03451
sd x10, 24(x9)
li x10, 0x673e312601b9ff98
sd x10, 32(x9)
li x10, 0x5497e92c299df86
sd x10, 40(x9)
li x10, 0x9b854d05d01b1a1c
sd x10, 48(x9)
li x10, 0xe2bfd2b0042183e2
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
mul x18, x20, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x17
fcvt.d.wu f15, x16
csrrs x19, fflags, x0
fence.i
fmaxm.s f14, f17, f15
csrrs x17, fflags, x0
fence.i
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rup
csrrs x15, fflags, x0
fcvt.d.l f15, x13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 855528766 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1479642769 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f14, x17
csrrs x18, fflags, x0
c.xor x14, x15
c.slli x20, 2
li x17, 15
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, fcsr, x17
sllw x13, x16, x19
fcvt.s.l f19, x15, dyn
csrrs x17, fflags, x0
fle.s x17, f15, f15
csrrs x19, fflags, x0
fcvt.d.l f19, x14, dyn
csrrs x16, fflags, x0
li x8, 2415919051
lh x18, 8(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x11, 2415919043
sw x19, 3(x11)
fcvt.s.l f16, x14, rne
csrrs x13, fflags, x0
li x19, 1073818328
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, dcsr, x19
fmax.d f20, f15, f16
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 11
c.add x13, x13
remuw x19, x19, x16
c.li x19, 4
fence.i
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x20, x20
sltiu x17, x17, 1378
fdiv.d f17, f14, f13, rdn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f16, f15, f15
csrrs x14, fflags, x0
li x15, 143
csrrs x13, fcsr, x15
fmsub.d f16, f14, f18, f17, rtz
csrrs x20, fflags, x0
mul x17, x14, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x14, 713
addiw x20, x19, -1313
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x20
divw x13, x15, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 58
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 1
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, rup
csrrs x14, fflags, x0
mulhsu x15, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x20, x18, 44
li x13, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.d f13, f20, f18
csrrs x20, fflags, x0
mulh x17, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x13, f17, f18
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x13, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x18, x14, x14
fence.i
c.li x13, 19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x20
xori x15, x13, 390
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, dyn
csrrs x16, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 4(x9)
remu x20, x16, x15
fmaxm.s f17, f19, f15
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 5(x10)
csrrs x16, fflags, x0
fcvt.w.d x18, f17, rup
csrrs x17, fflags, x0
c.xor x14, x13
li x2, 2415919054
c.swsp x14, 16(sp)
fnmadd.d f19, f17, f16, f20, rdn
csrrs x15, fflags, x0
fence.i
csrrwi x15, cycle, 13
li x9, 2415919033
ld x18, 6(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x18, x15
fence.i
fmv.x.w x14, f18
csrrs x13, fflags, x0
andi x13, x16, 498
fleq.s x17, f18, f16
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x19
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x19, 1528
fli.d f16, 2.5
csrrs x19, fflags, x0
csrrsi x18, cycle, 12
addw x17, x18, x17
fence.i
fence.i
c.li x17, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1090520212
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x20, dcsr, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup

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