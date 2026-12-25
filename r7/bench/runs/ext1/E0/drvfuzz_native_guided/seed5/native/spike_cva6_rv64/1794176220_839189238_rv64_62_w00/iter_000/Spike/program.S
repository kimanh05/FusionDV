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
li x13, 0xc603046f0d4ac516
li x14, 0xb536aaa2a860057c
li x15, 0x5656282411ac8e66
li x16, 0x9db1867877ef1435
li x17, 0x15c902c07f2a0a08
li x18, 0x4caca047cafd6448
li x19, 0x746106a53a0156d
li x20, 0x115623d76e7f2381
li x8, 0xab1f5ebc343e9770
fmv.d.x f13, x8
li x8, 0x8fde593ce243c570
fmv.d.x f14, x8
li x8, 0x4108bda0786b2741
fmv.d.x f15, x8
li x8, 0x4c6d4e1b3f163355
fmv.d.x f16, x8
li x8, 0x64bce189312bc727
fmv.d.x f17, x8
li x8, 0x6e8f1735cec2109f
fmv.d.x f18, x8
li x8, 0xc77ba78fd49ac0ab
fmv.d.x f19, x8
li x8, 0xb7438fe406965ad9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4bad9ce4df79f93e
sd x10, 0(x9)
li x10, 0xc55ad99ab3c83da8
sd x10, 8(x9)
li x10, 0x6efd66dc45573f9f
sd x10, 16(x9)
li x10, 0x456a69a89857f822
sd x10, 24(x9)
li x10, 0x4e2e26b835a377f9
sd x10, 32(x9)
li x10, 0x274217cfba5ddec7
sd x10, 40(x9)
li x10, 0x2db43ce030519eae
sd x10, 48(x9)
li x10, 0x25c584c99722bfce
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
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x14, fflags, x0
fmax.s f15, f19, f18
csrrs x13, fflags, x0
mulhsu x14, x20, x13
mul x15, x14, x17
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x19, x15, 2
remw x19, x16, x20
fcvt.s.d f14, f17, rdn
csrrs x19, fflags, x0
fsgnj.d f20, f13, f13
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x17, x17
fence.i
mulw x20, x18, x16
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x15, x18
fence i, ir
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, 9
c.srli x15, 41
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x20, x17
fltq.s x18, f16, f13
csrrs x15, fflags, x0
fmv.x.w x20, f16
csrrs x13, fflags, x0
fclass.d x15, f16
csrrs x15, fflags, x0
fcvt.s.lu f18, x14, rup
csrrs x13, fflags, x0
fsqrt.s f17, f16, rne
csrrs x14, fflags, x0
c.xor x14, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x17, 27
mul x20, x18, x16
lui x17, 122880
fnmsub.d f17, f14, f15, f15, rne
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4224665472 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1309000189 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 9(x8)
li x8, 2415919044
fsd f15, 1(x8)
csrrs x20, fflags, x0
fcvt.lu.s x15, f19, dyn
csrrs x15, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x14, x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919062
lhu x20, 2(x11)
c.addi x17, -14
divuw x18, x15, x13
c.lui x19, 0x1c
sraiw x18, x19, 28
fmv.w.x f20, x20
csrrs x19, fflags, x0
fcvt.s.wu f17, x17, rne
csrrs x17, fflags, x0
remu x18, x16, x13
fence.i
fsgnj.d f17, f17, f14
csrrs x20, fflags, x0
fcvt.d.w f19, x15
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x20
fcvt.d.l f20, x15, dyn
csrrs x15, fflags, x0
divu x16, x16, x13
li x2, 2415919049
c.sdsp x18, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f15, 4.0
csrrs x14, fflags, x0
csrrci x18, fcsr, 28
c.li x20, 26
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x15
fmadd.d f13, f19, f19, f18, dyn
csrrs x16, fflags, x0
fmul.s f19, f19, f19, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f16, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x14, x13
li x17, 15
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x14, fflags, x17
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f13, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
xori x13, x17, 159
csrrwi x19, mscratch, 17
mulh x18, x16, x20
fltq.d x14, f18, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919056
c.lw x15, 16(x8)
froundnx.s f20, f19, rtz
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 51
fence.i
or x14, x14, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x14, x18
fmv.w.x f17, x17
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
fence.i
fence.i
fleq.s x20, f16, f15
csrrs x14, fflags, x0
fadd.s f19, f15, f18, rne
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x13
fcvt.d.lu f20, x14, rdn
csrrs x16, fflags, x0
li x12, 2415919048
lwu x16, 9(x12)
fence.i
fmin.d f20, f19, f13
csrrs x17, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919067
sb x13, 12(x11)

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