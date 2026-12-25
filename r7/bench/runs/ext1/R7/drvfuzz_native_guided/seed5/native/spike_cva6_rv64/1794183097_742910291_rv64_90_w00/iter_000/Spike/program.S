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
li x13, 0xbac296c301be8f78
li x14, 0x7d64bf0af4e392e
li x15, 0x317d88f71e935a92
li x16, 0x57f2d31fdc4bf1c0
li x17, 0x845aead792d3e186
li x18, 0x906599fb4d480d1d
li x19, 0xb702a4915dec8e82
li x20, 0xc86755f7997b060f
li x8, 0x19f47b742ed970ce
fmv.d.x f13, x8
li x8, 0xe675db7b6021c099
fmv.d.x f14, x8
li x8, 0x52543de5d3085677
fmv.d.x f15, x8
li x8, 0xcaadc1578aab2eec
fmv.d.x f16, x8
li x8, 0x8364f3895f86eb4
fmv.d.x f17, x8
li x8, 0xa5813bfc59895b5a
fmv.d.x f18, x8
li x8, 0xaaec711fb88a8586
fmv.d.x f19, x8
li x8, 0x9e452653f59d6392
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xefe5feb05275543a
sd x10, 0(x9)
li x10, 0xefbb70960efe81d5
sd x10, 8(x9)
li x10, 0xda8d0ab23f10fdaa
sd x10, 16(x9)
li x10, 0x40e6cc4a75078ff1
sd x10, 24(x9)
li x10, 0xfc4bd5188b00bcc
sd x10, 32(x9)
li x10, 0xef1dd32e6264dcfa
sd x10, 40(x9)
li x10, 0xafb766c8fcea1846
sd x10, 48(x9)
li x10, 0x73fd3f9fbf184a26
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
c.subw x14, x14
srli x13, x17, 28
c.addi x20, -24
mul x16, x14, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
rem x13, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x12, 2415919037
lw x18, 11(x12)
fcvt.l.s x20, f19, dyn
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f16, f13, f14
csrrs x17, fflags, x0
fcvt.s.l f14, x16, dyn
csrrs x17, fflags, x0
c.lui x18, 0x2
li x15, 8756296057998365001
csrrc x19, instret, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x17
addi x18, x16, -1488
fsub.d f18, f15, f16, rtz
csrrs x20, fflags, x0
fence.i
csrrwi x17, dscratch1, 29
li x9, 2415919034
sw x13, 0(x9)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 1(x12)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x13
c.and x15, x15
fence.i
fence.i
fsgnj.s f19, f18, f17
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x14, x13
c.sub x15, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f13, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x15, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f16, f15, rtz
csrrs x14, fflags, x0
csrrwi x13, mscratch, 9
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, dyn
csrrs x18, fflags, x0
sub x14, x17, x16
li x15, 3
csrrc x16, frm, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x14, x14
fsub.d f17, f18, f14, rtz
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, dyn
csrrs x15, fflags, x0
fence.i
remw x16, x15, x19
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x14
c.li x18, -8
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f17, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x14, x19, x20
fmv.x.w x20, f16
csrrs x20, fflags, x0
c.lui x16, 0xffff8
srai x20, x18, 35
c.or x13, x15
c.addiw x16, 1
c.srai x15, 35
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, rmm
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x15, fflags, x0
fltq.s x16, f19, f20
csrrs x13, fflags, x0
fleq.d x19, f17, f16
csrrs x15, fflags, x0
fsgnj.s f15, f13, f13
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 12(x11)
fcvt.wu.d x14, f18, dyn
csrrs x16, fflags, x0
csrrsi x16, dcsr, 29
fmv.x.w x16, f18
csrrs x20, fflags, x0
fence.i
mul x15, x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2762902328491749820 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4097172022739356896 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f13, x16, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 12(x8)
c.add x20, x15
srl x13, x18, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.s f14, f17, f18, f14, rdn
csrrs x20, fflags, x0
fence.i
subw x20, x13, x16
divu x20, x18, x17
fcvt.s.w f13, x17, rtz
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x14, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x17, f18, f13
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner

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