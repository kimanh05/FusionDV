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
li x13, 0xd1b516ed4a019a72
li x14, 0x7ab89f9742572fa0
li x15, 0x9bc775de65769f11
li x16, 0x41a16fb9bf307c8e
li x17, 0xd6fa04bb476fa679
li x18, 0x7004d51c166837f6
li x19, 0x6d3877688e60b67e
li x20, 0xc7fcc98ace5a4f75
li x8, 0x3caf41e8ac14b792
fmv.d.x f13, x8
li x8, 0x338c43ce942c194a
fmv.d.x f14, x8
li x8, 0x54186354431f1fca
fmv.d.x f15, x8
li x8, 0x1fd1057989e78076
fmv.d.x f16, x8
li x8, 0x99033ae2c1cba17c
fmv.d.x f17, x8
li x8, 0xa977aaaa94c6392e
fmv.d.x f18, x8
li x8, 0x9906ae62048918ec
fmv.d.x f19, x8
li x8, 0xc187c03dccca79b3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9f26e4b855a95b2b
sd x10, 0(x9)
li x10, 0x8fdce07fb57b30f9
sd x10, 8(x9)
li x10, 0x3b217ae675152aa2
sd x10, 16(x9)
li x10, 0x3a902e6e42302f46
sd x10, 24(x9)
li x10, 0x4070fd5d44440b1b
sd x10, 32(x9)
li x10, 0x1dca2d723366145a
sd x10, 40(x9)
li x10, 0x5e42d6003e606ce6
sd x10, 48(x9)
li x10, 0x68d4a26908104b1e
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
sllw x17, x15, x15
fmin.s f19, f15, f15
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f20, f15, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x13, x16, x17
remu x13, x16, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rdn
csrrs x17, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
lui x15, 921600
fcvt.s.l f17, x14, rmm
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x16
fence.i
c.sub x14, x13
li x11, 2415919053
c.sw x14, 8(x11)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 8(x8)
fnmadd.s f20, f18, f14, f15, dyn
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x16
fcvt.lu.s x13, f20, rmm
csrrs x18, fflags, x0
fli.s f15, 32768.0
csrrs x15, fflags, x0
c.addi16sp sp, 16
c.nop
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
mul x13, x16, x20
fle.d x14, f16, f15
csrrs x14, fflags, x0
li x17, 1417917757322958031
csrrw x16, mtval2, x17
csrrwi x18, mscratch, 18
li x13, 7136635012402956646
csrrs x17, dscratch1, x13
fminm.d f16, f19, f18
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x16
flt.d x17, f18, f19
csrrs x19, fflags, x0
fminm.d f14, f14, f20
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x17, x14, x20
mulhsu x19, x16, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x19, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x20, 5
li x13, -1 # SDModel boundary_value: integer boundary operand
sra x18, x13, x16
fmaxm.s f20, f15, f14
csrrs x15, fflags, x0
mulhu x19, x17, x15
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x20, 38
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f13, f15, f15
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f14, f20, f20
csrrs x13, fflags, x0
fcvt.d.wu f15, x14
csrrs x18, fflags, x0
csrrci x19, frm, 9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f18, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f17, f15, f14
csrrs x20, fflags, x0
sltu x17, x19, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 634724772 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1359282704 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.wu f15, x17
csrrs x17, fflags, x0
fence.i
fcvt.s.lu f17, x20, rdn
csrrs x15, fflags, x0
li x2, 2415919071
c.sdsp x17, 0(sp)
c.nop
c.lui x20, 0x5
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
li x2, 2415919065
c.sdsp x18, 8(sp)
fence.i
fmsub.s f20, f17, f15, f18, rne
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x13, x18, x14
fsub.d f18, f14, f14, rtz
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
fence.i
fsgnjx.s f14, f15, f13
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x20
fmaxm.d f19, f15, f13
csrrs x20, fflags, x0
c.srli x13, 21
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x19, 1586
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 13(x11)
li x10, 2415919055
ld x17, 15(x10)
fcvt.d.lu f14, x15, rmm
csrrs x16, fflags, x0
flt.d x20, f13, f15
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 15(x12)
csrrs x14, fflags, x0
fdiv.d f16, f15, f19, rup
csrrs x19, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 10(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x19
fadd.d f14, f18, f14, rne
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup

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