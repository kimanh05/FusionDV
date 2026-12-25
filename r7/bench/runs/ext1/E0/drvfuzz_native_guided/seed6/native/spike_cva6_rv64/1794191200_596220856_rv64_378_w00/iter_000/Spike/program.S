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
li x13, 0xce7c89daae07e302
li x14, 0x9af8d0f2c6df6d98
li x15, 0xd7d57a6f78811e72
li x16, 0xabb85663541a985
li x17, 0xc855d3d6a4e3dcb4
li x18, 0xe3179c5a62216042
li x19, 0xcba0c136b159c637
li x20, 0x38a3692e89e93095
li x8, 0x82eb6c46d49f154
fmv.d.x f13, x8
li x8, 0xd8e3f327e8acc882
fmv.d.x f14, x8
li x8, 0x58e0b067c6392335
fmv.d.x f15, x8
li x8, 0xa8f6d6d8b6aa162c
fmv.d.x f16, x8
li x8, 0x6cbfdb3986168e4a
fmv.d.x f17, x8
li x8, 0xbdd2171d2dd914f5
fmv.d.x f18, x8
li x8, 0x348c5b1f29576259
fmv.d.x f19, x8
li x8, 0x1020f9a50520ac16
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4d6fa2a3827b8172
sd x10, 0(x9)
li x10, 0x4961540779a23127
sd x10, 8(x9)
li x10, 0x8369e754edd62f9e
sd x10, 16(x9)
li x10, 0x26b30e8262a24956
sd x10, 24(x9)
li x10, 0xbfa3a82c3530e15c
sd x10, 32(x9)
li x10, 0x7f2496f00b53a399
sd x10, 40(x9)
li x10, 0xa20f8ada071c9385
sd x10, 48(x9)
li x10, 0xc7cf447e39dee302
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
fence.i
li x8, 2415919051
c.lw x13, 12(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x15, 2905251190126686584
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x15, dpc, x15
lui x19, 770048
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x20, x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x18, x15, x19
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x14
fleq.s x13, f18, f18
csrrs x13, fflags, x0
fsgnjx.s f17, f16, f20
csrrs x15, fflags, x0
fcvt.wu.d x18, f15, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.d x20, f19, f15
csrrs x18, fflags, x0
srli x15, x19, 39
fcvt.lu.d x19, f13, rmm
csrrs x17, fflags, x0
fnmsub.s f14, f15, f18, f18, rtz
csrrs x19, fflags, x0
fence o, iw
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x20
fence.i
slti x13, x16, -1061
li x14, 1 # SDModel boundary_value: integer boundary operand
andi x16, x14, -1320
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -17
fmul.d f15, f16, f14, rup
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x14
fence.i
c.mv x13, x18
slti x20, x15, 422
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8555754031840849651 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 5231714735059421079 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x13
fadd.d f13, f17, f13, dyn
csrrs x17, fflags, x0
fence.i
fcvt.s.wu f13, x18, dyn
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x13, dyn
csrrs x13, fflags, x0
li x17, 121
csrrc x20, fcsr, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x15, x18, 1918
fnmsub.d f18, f16, f16, f15, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x15, x18, x16
c.or x13, x15
li x8, 2415919041
lwu x15, 7(x8)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.add x19, x17
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x15
sub x14, x17, x14
fnmadd.s f18, f14, f20, f18, rup
csrrs x20, fflags, x0
c.srai x14, 20
li x12, 2415919068
c.lw x13, 16(x12)
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fmv.x.d x18, f16
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f20, f13, f15, f17, dyn
csrrs x15, fflags, x0
fnmsub.d f16, f16, f15, f19, rdn
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x14, x14
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x20, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x14, fflags, x0
fence.tso
mulhsu x18, x15, x13
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.d x19, f15, f15
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rup
csrrs x20, fflags, x0
fmsub.s f18, f13, f16, f15, rtz
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fclass.s x16, f16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x13, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -17
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x18
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
mul x19, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x14
fmadd.d f16, f20, f19, f19, rmm
csrrs x14, fflags, x0
csrrci x13, mtval, 19
fence.i
fcvt.wu.d x15, f14, dyn
csrrs x13, fflags, x0
fli.s f14, 128.0
csrrs x17, fflags, x0
sra x15, x18, x19
li x20, -2721193416395965293
csrrw x16, dscratch0, x20
srli x13, x18, 28
fcvt.d.lu f19, x19, dyn
csrrs x14, fflags, x0
c.sub x15, x13
fence.i
li x17, 1140922948
csrrc x17, dcsr, x17
fli.s f14, 2.0
csrrs x14, fflags, x0
fcvt.w.d x13, f18, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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