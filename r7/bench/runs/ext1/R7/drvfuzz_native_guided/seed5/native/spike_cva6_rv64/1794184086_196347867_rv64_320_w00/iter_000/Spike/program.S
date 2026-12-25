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
li x13, 0x5982aaac0ff6b31
li x14, 0x761326122df1b4c5
li x15, 0xb25754bc58aa31f5
li x16, 0x53f697d833a424d7
li x17, 0x857e37f78e922174
li x18, 0x1100a9de2fc3c083
li x19, 0x943784d2533cfedb
li x20, 0xc1b96292761ebd5b
li x8, 0x20c6f440ec7cdd44
fmv.d.x f13, x8
li x8, 0xcdaa500352e18d50
fmv.d.x f14, x8
li x8, 0x2bdf80c45f8f919d
fmv.d.x f15, x8
li x8, 0x8b942bf46a771449
fmv.d.x f16, x8
li x8, 0xf403504bb7d565a5
fmv.d.x f17, x8
li x8, 0xdfe4f85a66e18052
fmv.d.x f18, x8
li x8, 0x2456572addd79828
fmv.d.x f19, x8
li x8, 0x39b92b3760c63807
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3475fc9c5213f800
sd x10, 0(x9)
li x10, 0xbe2bdf6ebeb406a8
sd x10, 8(x9)
li x10, 0x5b161599fe15b5e1
sd x10, 16(x9)
li x10, 0x10f279f0217bc60e
sd x10, 24(x9)
li x10, 0x196b9c22c708543c
sd x10, 32(x9)
li x10, 0x1a0c67b3c74bf757
sd x10, 40(x9)
li x10, 0x45a49b0b1c7b0ba9
sd x10, 48(x9)
li x10, 0xf0e0c85e96d8aea4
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
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
srli x14, x13, 29
li x12, 2415919054
flw f14, 8(x12)
csrrs x15, fflags, x0
fmin.d f13, f16, f16
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x13
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x14, -264661125492707652
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrw x19, dpc, x14
fmax.d f19, f19, f19
csrrs x16, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 7(x11)
c.slli x19, 32
fence.i
fsgnjx.s f18, f20, f19
csrrs x13, fflags, x0
fcvt.s.wu f17, x20, rdn
csrrs x14, fflags, x0
fcvtmod.w.d x14, f14, rtz
csrrs x20, fflags, x0
li x9, 2415919069
c.lw x15, 16(x9)
sraw x14, x14, x16
fcvt.d.lu f17, x19, rmm
csrrs x17, fflags, x0
fadd.d f13, f14, f18, rmm
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x18, 458
fence.i
fmin.s f16, f16, f14
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 4
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
c.srai x15, 13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f15, x20, rne
csrrs x13, fflags, x0
c.lui x20, 0xd
fminm.d f16, f14, f14
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x17, x15
fltq.d x18, f14, f15
csrrs x14, fflags, x0
rem x19, x17, x14
li x10, 2415919053
fsd f16, 12(x10)
csrrs x19, fflags, x0
fmaxm.s f20, f18, f20
csrrs x17, fflags, x0
mulhsu x18, x19, x15
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 14(x12)
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x17, x20
mulw x20, x17, x14
csrrwi x16, dpc, 20
lui x16, 942080
li x8, 2415919059
fld f18, 8(x8)
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x18, fflags, x0
csrrwi x17, instret, 27
fnmadd.d f15, f16, f18, f18, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, 5311554299601625791
csrrc x18, instret, x14
fltq.d x19, f18, f20
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.addiw x14, 4
mulw x16, x13, x17
c.xor x15, x14
addi x16, x20, -845
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 10(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srai x13, 16
fcvt.s.wu f18, x14, rtz
csrrs x14, fflags, x0
c.addi16sp sp, 16
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 3(x8)
fmv.x.w x13, f16
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -8014987795325265974 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.s f13, f15, rdn
csrrs x14, fflags, x0
fence.i
divu x17, x14, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x13
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -5
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x18
fence.i
csrrwi x15, mtval2, 19
srai x17, x18, 27
fsgnj.s f14, f20, f20
csrrs x17, fflags, x0
li x8, 2415919034
fsw f18, 13(x8)
csrrs x15, fflags, x0
fminm.s f19, f14, f14
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rtz
csrrs x14, fflags, x0
fltq.s x17, f15, f16
csrrs x16, fflags, x0
fmin.s f17, f17, f17
csrrs x19, fflags, x0
fence.i
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x18
fmul.s f19, f13, f14, rne
csrrs x20, fflags, x0
lui x17, 53248
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup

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