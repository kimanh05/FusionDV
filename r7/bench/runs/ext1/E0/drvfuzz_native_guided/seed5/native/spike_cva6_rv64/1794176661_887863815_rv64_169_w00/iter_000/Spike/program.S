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
li x13, 0xc54dd9b2495750a6
li x14, 0x2f3397215988507e
li x15, 0x9f71e3a85a58e90c
li x16, 0x6080d95d4ea48d8d
li x17, 0xe080e2a770f25325
li x18, 0x848558bc22a41c4c
li x19, 0x4e713585363c4fe5
li x20, 0x12b1226f7deb5bf3
li x8, 0x9110d1a3a41961e8
fmv.d.x f13, x8
li x8, 0xb0aa56f18941b5a8
fmv.d.x f14, x8
li x8, 0x974aa2e37c5ae0ae
fmv.d.x f15, x8
li x8, 0xa4deecaf2628bc36
fmv.d.x f16, x8
li x8, 0xf99b65ea9c2075
fmv.d.x f17, x8
li x8, 0x175e61b1ee470c15
fmv.d.x f18, x8
li x8, 0x1b9936f187517a4
fmv.d.x f19, x8
li x8, 0x3c01485b4880fb32
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4d33c4e0f7b500bd
sd x10, 0(x9)
li x10, 0xf11cf35e01a6444c
sd x10, 8(x9)
li x10, 0x3c8bd9dc3d1d4da4
sd x10, 16(x9)
li x10, 0xcbb9345e2adcb5b9
sd x10, 24(x9)
li x10, 0x482972480a49951b
sd x10, 32(x9)
li x10, 0x832beb84a4abe55a
sd x10, 40(x9)
li x10, 0x3ee110e774acb46c
sd x10, 48(x9)
li x10, 0x8114dde051b62479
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
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x16, x16, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x15, x13, 1966
fence.i
li x8, 2415919070
fsd f18, 2(x8)
csrrs x17, fflags, x0
fence iow, or
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x13
c.add x20, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 18
fleq.d x20, f14, f16
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x18, fflags, x0
c.lui x16, 0xc
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 25
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x16, -1693
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 9
c.sub x15, x14
c.srli x14, 37
fence.i
li x11, 2415919035
fsw f14, 11(x11)
csrrs x13, fflags, x0
srli x20, x14, 47
fence.i
c.xor x14, x14
li x11, 2415919037
flw f16, 6(x11)
csrrs x14, fflags, x0
mulhu x20, x15, x19
fmul.s f15, f19, f19, rne
csrrs x20, fflags, x0
sltu x19, x18, x15
remw x14, x20, x20
sra x16, x14, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x10)
fence.i
fence.i
fminm.d f18, f18, f19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x14, x14
sltiu x20, x14, 597
mulhsu x20, x20, x18
li x8, 2415919069
sh x19, 5(x8)
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x15, 9
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x15
li x8, 2415919057
flw f16, 0(x8)
csrrs x16, fflags, x0
fcvt.d.l f13, x14, rne
csrrs x13, fflags, x0
subw x13, x13, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f13, f16, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x19, f15, f17
csrrs x16, fflags, x0
fmul.s f19, f15, f16, rdn
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 38
csrrwi x14, cycle, 25
fmv.d.x f19, x13
csrrs x13, fflags, x0
mulh x18, x13, x13
xori x13, x18, 1589
fminm.d f16, f14, f16
csrrs x16, fflags, x0
sltiu x20, x13, 537
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x15, x14
fence.i
fsqrt.s f17, f20, dyn
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, dyn
csrrs x16, fflags, x0
fnmsub.s f20, f13, f17, f17, rup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x15
mulh x13, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.xor x15, x14
c.addi x13, -5
c.slli x18, 55
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x16, rmm
csrrs x18, fflags, x0
fmv.x.d x18, f17
csrrs x20, fflags, x0
fsub.s f19, f19, f19, rup
csrrs x14, fflags, x0
fsgnjx.d f18, f14, f16
csrrs x13, fflags, x0
fcvt.d.lu f20, x14, rdn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f14, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.s f15, f17, f13
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x8)
li x12, 2415919067
lhu x13, 5(x12)
fmadd.s f18, f13, f15, f19, rup
csrrs x15, fflags, x0
remuw x18, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0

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