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
li x13, 0x9ee238d4bd6b4b6a
li x14, 0xe3510cbe4f41731
li x15, 0x516239987e6c1788
li x16, 0xc940a6306bc98376
li x17, 0xe3fe0a8ac8834c09
li x18, 0xdacd07160b8b8678
li x19, 0x580ea160b091eb19
li x20, 0x551b0b184c5afe06
li x8, 0x43b725549c07c80b
fmv.d.x f13, x8
li x8, 0x8faf831c3a28f88
fmv.d.x f14, x8
li x8, 0x402f7fca00ae76f4
fmv.d.x f15, x8
li x8, 0x8e0f5699f01f66c6
fmv.d.x f16, x8
li x8, 0x899489faf8ed65e
fmv.d.x f17, x8
li x8, 0x19f7731e08b79547
fmv.d.x f18, x8
li x8, 0xf58d39c57d376c4e
fmv.d.x f19, x8
li x8, 0x9b7d0e491b48b686
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd89797d56a2bac12
sd x10, 0(x9)
li x10, 0xfa0cbd97953d27da
sd x10, 8(x9)
li x10, 0x7bcb8acbc848c33
sd x10, 16(x9)
li x10, 0x780d3de67191a1dc
sd x10, 24(x9)
li x10, 0x603095adca7c3055
sd x10, 32(x9)
li x10, 0xdc20e3923b9261ea
sd x10, 40(x9)
li x10, 0x44cc6b896382abd1
sd x10, 48(x9)
li x10, 0xc1044f440959377a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.s x20, f18, f19
csrrs x20, fflags, x0
fsub.d f13, f15, f17, rdn
csrrs x15, fflags, x0
sraiw x16, x14, 26
fcvt.w.s x19, f18, rne
csrrs x13, fflags, x0
li x11, 2415919066
c.lw x14, 12(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x16, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x16, x13, x15
c.addw x15, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x15
fcvtmod.w.d x18, f16, rtz
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 6(x10)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 334321038 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 772174117 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sub x20, x18, x15
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 16(x12)
csrrs x16, fflags, x0
li x18, 8
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x17, mcause, x18
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x14, x14
fence.i
divw x17, x17, x19
froundnx.d f19, f16, rup
csrrs x13, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 6(x11)
csrrs x13, fflags, x0
fsgnj.d f17, f18, f20
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x19, x18, 1654
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x2, 2415919035
c.lwsp x18, 16(sp)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 11(x8)
csrrs x14, fflags, x0
fence.i
c.li x15, 26
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fcvt.s.d f17, f17, dyn
csrrs x18, fflags, x0
andi x15, x15, 569
li x11, 2415919072
fsw f20, 8(x11)
csrrs x17, fflags, x0
fence.i
addi x16, x17, 66
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x14, x14
subw x15, x16, x17
fcvt.d.l f19, x18, rdn
csrrs x18, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 1(x10)
fence.i
fence.i
fence.i
li x12, 2415919033
c.lw x15, 4(x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x14
li x2, 2415919032
c.swsp x14, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fdiv.s f19, f14, f18, rmm
csrrs x20, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, rne
csrrs x18, fflags, x0
fround.d f19, f14, rdn
csrrs x15, fflags, x0
fence.i
fmaxm.d f17, f16, f16
csrrs x16, fflags, x0
fsqrt.s f14, f15, rne
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x14, x19, -639
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 669872644 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 448604095 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919036
fld f19, 10(x12)
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x16, x13, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x19
divuw x18, x18, x13
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, dyn
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x15, -2040
fcvt.lu.s x17, f17, dyn
csrrs x14, fflags, x0
c.slli x15, 37
li x15, -1 # SDModel boundary_value: integer boundary operand
or x20, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f14, f20 # Post data-sensitive cleanup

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