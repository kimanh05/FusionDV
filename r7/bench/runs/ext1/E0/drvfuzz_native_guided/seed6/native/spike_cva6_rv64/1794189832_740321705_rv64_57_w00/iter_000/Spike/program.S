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
li x13, 0x3855b49970506b21
li x14, 0xa6497ec6d1309a2a
li x15, 0xf14720ca43cd0404
li x16, 0x305d88044f966e17
li x17, 0xac269d7e7508c03d
li x18, 0x8ead7ef19432b55c
li x19, 0x17a914dee4cf2e59
li x20, 0x9391b27f99f72760
li x8, 0x5a2b970131ea504d
fmv.d.x f13, x8
li x8, 0x5299eb271e1cacdf
fmv.d.x f14, x8
li x8, 0x5eda0ad183477430
fmv.d.x f15, x8
li x8, 0x2543ec85cf0db6d6
fmv.d.x f16, x8
li x8, 0xcb07aca45b53aa25
fmv.d.x f17, x8
li x8, 0x7d8d18aafb384391
fmv.d.x f18, x8
li x8, 0x8174d88dbcfd6143
fmv.d.x f19, x8
li x8, 0x3fd6caaba36dd72d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xda0547200e451ba0
sd x10, 0(x9)
li x10, 0x4848aeccbef97da
sd x10, 8(x9)
li x10, 0xb0344cbe27aa141d
sd x10, 16(x9)
li x10, 0x37fe296f8d05c61e
sd x10, 24(x9)
li x10, 0xfa0ecb74efc3c81e
sd x10, 32(x9)
li x10, 0xaf210d1f7a7d0e0a
sd x10, 40(x9)
li x10, 0x6044de8efde33fc4
sd x10, 48(x9)
li x10, 0x9c826c5466ca25cb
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
remuw x19, x15, x16
li x2, 2415919060
c.ldsp x19, 16(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x19, x17
li x12, 2415919035
sb x14, 1(x12)
c.sub x15, x14
slliw x13, x13, 30
sllw x17, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x20, f14, f17
csrrs x17, fflags, x0
add x15, x13, x15
divu x19, x15, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x20
fmv.d.x f20, x16
csrrs x13, fflags, x0
fli.d f19, 1.0
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x16, x18
divu x16, x14, x17
li x10, 2415919071
fsw f20, 14(x10)
csrrs x16, fflags, x0
fence.i
li x8, 2415919058
sd x16, 1(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x20
li x9, 2415919064
flw f20, 15(x9)
csrrs x19, fflags, x0
fmadd.s f18, f18, f18, f20, dyn
csrrs x13, fflags, x0
feq.s x19, f20, f14
csrrs x20, fflags, x0
sraw x15, x17, x18
mul x19, x16, x15
li x9, 2415919033
c.sd x15, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f15, f14, rmm
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add x17, x17, x13
fli.s f19, 1.25
csrrs x19, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 5(x12)
csrrs x13, fflags, x0
fclass.d x18, f15
csrrs x13, fflags, x0
fence.i
fcvt.s.lu f18, x15, rmm
csrrs x17, fflags, x0
csrrwi x20, dcsr, 1
fdiv.d f18, f16, f20, rmm
csrrs x16, fflags, x0
fmsub.d f20, f17, f16, f14, rup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x16, x15, 1403
c.andi x15, 30
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x20
or x15, x17, x16
fence.i
fminm.s f15, f19, f18
csrrs x14, fflags, x0
li x2, 2415919037
c.lwsp x17, 0(sp)
fence.i
fleq.s x18, f15, f13
csrrs x19, fflags, x0
fdiv.d f14, f18, f15, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f19, f19, f16
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x15, x13, x19
fsgnjx.d f20, f13, f18
csrrs x16, fflags, x0
fence.i
fsqrt.d f17, f15, rdn
csrrs x20, fflags, x0
fmv.w.x f18, x15
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add x17, x18, x20
li x10, 2415919034
c.lw x15, 8(x10)
c.addi x16, -21
c.add x17, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x16, x16, 38
c.addi16sp sp, 16
csrrsi x16, frm, 31
slti x16, x19, 1069
slliw x14, x18, 5
lui x14, 536576
li x2, 2415919048
c.swsp x18, 12(sp)
fli.d f19, 0.4375
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1935031890 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1641950061 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f13, f13, f19, rdn
csrrs x20, fflags, x0
li x2, 2415919037
c.ldsp x14, 16(sp)
mulw x15, x19, x16
fence.i
fmsub.d f16, f17, f16, f15, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f16, f13, f18, f15, dyn
csrrs x18, fflags, x0
fence.i
fmul.d f19, f14, f15, rdn
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x19, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x19
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 4
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f20, f15, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.d x18, f20, dyn
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, dyn
csrrs x15, fflags, x0
remu x13, x19, x18
fence.i
mulw x19, x20, x20
fmv.x.w x16, f19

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