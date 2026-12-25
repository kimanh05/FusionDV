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
li x13, 0xdff5502845106ff3
li x14, 0xd9cc7014a8b31eeb
li x15, 0x50a374ef807f2940
li x16, 0x19ebcdcb2e39d63
li x17, 0x7f28122bb009ae4f
li x18, 0x5223cd742a4b861d
li x19, 0xfd5f6766cf24558a
li x20, 0xb8cf7c5d4f26d032
li x8, 0x43f9d9cbce8ae540
fmv.d.x f13, x8
li x8, 0x507cab7de451f2fc
fmv.d.x f14, x8
li x8, 0x88985546261ddce2
fmv.d.x f15, x8
li x8, 0x9c30e0a6431c1c6d
fmv.d.x f16, x8
li x8, 0x532d349ae395f272
fmv.d.x f17, x8
li x8, 0x36e169c4ae9abd9b
fmv.d.x f18, x8
li x8, 0x74bf0a9a167c8875
fmv.d.x f19, x8
li x8, 0x609f65e7505f1f13
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x13f2c084635d0ddc
sd x10, 0(x9)
li x10, 0xe1d304678f8d3042
sd x10, 8(x9)
li x10, 0x2528df3628148df6
sd x10, 16(x9)
li x10, 0xaf5065cdd3f4aa25
sd x10, 24(x9)
li x10, 0x33035e462789b984
sd x10, 32(x9)
li x10, 0x22f8a20da38da1ca
sd x10, 40(x9)
li x10, 0x84163ba4a6e3d789
sd x10, 48(x9)
li x10, 0x4051496c57e38439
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
fcvt.w.d x15, f14, rne
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
c.srai x14, 30
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x18, fflags, x0
fcvt.s.d f19, f18, rtz
csrrs x20, fflags, x0
mulw x17, x18, x19
fcvt.s.l f15, x16, rne
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919064
sw x19, 8(x8)
li x9, 2415919064
c.sd x14, 8(x9)
c.or x13, x15
fence.tso
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x16
li x11, 2415919053
sh x13, 3(x11)
fence.i
sllw x18, x14, x13
fle.s x16, f16, f17
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, rdn
csrrs x17, fflags, x0
li x13, -9223372036854775787
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x13, mcause, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f17, f17, f16
csrrs x20, fflags, x0
fence.i
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
add x17, x18, x18
li x11, 2415919054
fld f19, 13(x11)
csrrs x16, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 14(x9)
csrrs x18, fflags, x0
fsgnjx.d f13, f19, f15
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f19, f18, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
fence.i
add x20, x19, x19
li x11, 2415919068
c.sd x15, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x14, 14
slli x15, x15, 5
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x17, x14
csrrwi x18, time, 24
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 1(x8)
csrrs x15, fflags, x0
li x8, 2415919057
c.sw x15, 8(x8)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x14, x14
addi x14, x18, -1527
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x11)
fcvt.d.l f20, x19, rne
csrrs x18, fflags, x0
sra x20, x18, x15
c.ebreak
remuw x20, x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8552403895122160898 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8447424566416832959 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x18, x14, x16
fence.i
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x14, fflags, x0
li x2, 2415919053
c.sdsp x18, 8(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x16, f17, f16
csrrs x20, fflags, x0
fsgnjx.s f19, f14, f14
csrrs x14, fflags, x0
fsgnjn.s f14, f20, f17
csrrs x18, fflags, x0
fence.i
slli x13, x16, 17
sub x15, x20, x18
csrrci x15, mcause, 4
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x17, x19
fence.i
fcvt.s.lu f14, x17, rtz
csrrs x14, fflags, x0
remuw x16, x20, x17
fcvt.s.w f18, x19, dyn
csrrs x19, fflags, x0
fmaxm.d f20, f15, f17
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 56
fmaxm.d f18, f14, f14
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 4
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f17, f18, f15
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x18, x20, x15
fleq.s x15, f15, f13
csrrs x15, fflags, x0
c.and x15, x13
fence.i
li x10, 2415919051
c.sd x15, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 0(x9)
csrrs x14, fflags, x0
froundnx.d f17, f13, rne
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x19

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