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
li x13, 0x2900026ea85bd526
li x14, 0x730c0f88563440f1
li x15, 0x9c028f74f60a02d9
li x16, 0x97babcbca3e347de
li x17, 0xd364a4b594e1a5cf
li x18, 0x9a45987b129f23a7
li x19, 0x636a95b2c4aaff9b
li x20, 0x66f47525d9492e88
li x8, 0x2b423c3c8ce08391
fmv.d.x f13, x8
li x8, 0xa24c3b0fca5408ed
fmv.d.x f14, x8
li x8, 0x13546ca5c957942f
fmv.d.x f15, x8
li x8, 0xd6d1f2c68e4f87bc
fmv.d.x f16, x8
li x8, 0xaca6621e8e40d7d6
fmv.d.x f17, x8
li x8, 0x6385798153984d04
fmv.d.x f18, x8
li x8, 0xcd6275c54b4ae2f7
fmv.d.x f19, x8
li x8, 0x7a8d4e3cdb5a831c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeca02f30df32b6c6
sd x10, 0(x9)
li x10, 0x7eda2e2c9df122d0
sd x10, 8(x9)
li x10, 0xb721991e62238c0e
sd x10, 16(x9)
li x10, 0x9b58c4c1947b7c34
sd x10, 24(x9)
li x10, 0x4502c4b7d6abc473
sd x10, 32(x9)
li x10, 0xcd908db093c5b262
sd x10, 40(x9)
li x10, 0xb74396dfe46f035a
sd x10, 48(x9)
li x10, 0x34c5b3aa4c89c5c9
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
fence.tso
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x20, f15, f16
csrrs x15, fflags, x0
fcvt.lu.d x19, f14, dyn
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x8)
fmax.s f16, f15, f18
csrrs x18, fflags, x0
fdiv.d f14, f15, f13, rmm
csrrs x13, fflags, x0
fence.i
fsgnjx.s f18, f19, f19
csrrs x17, fflags, x0
fmv.x.w x15, f13
csrrs x14, fflags, x0
fminm.s f16, f13, f20
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x20, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fmul.s f16, f13, f17, rdn
csrrs x15, fflags, x0
fminm.s f15, f18, f20
csrrs x13, fflags, x0
li x20, -4170235228193885530
csrrw x20, cycle, x20
fdiv.d f15, f14, f20, rup
csrrs x17, fflags, x0
c.nop
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f17, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x15, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 6
li x18, 133
csrrc x14, fcsr, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, 21
c.addiw x14, -4
mul x14, x15, x13
srli x16, x18, 45
csrrsi x18, mscratch, 9
divw x17, x15, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x17, x17
froundnx.s f15, f15, rmm
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x14, x14
fli.s f16, 8.0
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 7632029131636058525 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3095315573120291021 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f15, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 980667478155004974
csrrs x15, cycle, x15
fsgnj.s f20, f15, f14
csrrs x19, fflags, x0
fcvt.wu.d x18, f19, dyn
csrrs x18, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 3(x10)
fcvt.d.w f20, x15
csrrs x19, fflags, x0
fnmsub.d f14, f17, f20, f14, dyn
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
or x13, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 3
li x14, 2414824949113863417
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x15, 21
li x12, 2415919059
fld f17, 0(x12)
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rup
csrrs x18, fflags, x0
fle.s x14, f13, f15
csrrs x15, fflags, x0
fence.i
fmsub.s f14, f19, f18, f13, rne
csrrs x14, fflags, x0
fmaxm.s f17, f13, f18
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x15, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 775851580322476861 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sll x19, x20, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x18, x16, 1920
fleq.d x14, f16, f13
csrrs x18, fflags, x0
fence.i
div x14, x14, x19
fence.i
div x15, x13, x17
fcvt.w.s x14, f18, rmm
csrrs x15, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x18, x13, -165
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x14, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
addiw x19, x16, -1281
froundnx.s f15, f16, rne
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x19, x16
c.andi x15, 12
slliw x20, x18, 27
divuw x18, x17, x14
fence.i
c.li x16, 17
fence.i
mulw x15, x14, x20
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x16
fence.i
csrrsi x13, dpc, 3
froundnx.s f17, f18, dyn
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x13, x20
fmin.s f20, f15, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f20, f18, rup # Post data-sensitive cleanup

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