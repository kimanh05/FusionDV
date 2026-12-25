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
li x13, 0x51a5bcbb48dc76d
li x14, 0xfff2ed14d4dc8c60
li x15, 0xed7b260b390348b9
li x16, 0xedf2f71df63f0faa
li x17, 0xc0bf366f2e220d
li x18, 0x596c781c20aa1c88
li x19, 0x468a7dd5f1c9920c
li x20, 0x52e265e1bcf3799
li x8, 0xcc7e45af237ded70
fmv.d.x f13, x8
li x8, 0x47e37b37d23a05d0
fmv.d.x f14, x8
li x8, 0xf044c2e7212bd296
fmv.d.x f15, x8
li x8, 0x1e4604789d0d59ef
fmv.d.x f16, x8
li x8, 0xfc23ff5b08ebd869
fmv.d.x f17, x8
li x8, 0xd773683abaf713ea
fmv.d.x f18, x8
li x8, 0xc233e8447dbc3660
fmv.d.x f19, x8
li x8, 0x4727d408b7c41cb0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6765e6e5e3010754
sd x10, 0(x9)
li x10, 0x146705f7a17cd550
sd x10, 8(x9)
li x10, 0xdf88ee9a9a38001c
sd x10, 16(x9)
li x10, 0x4fa6ba65eff58df8
sd x10, 24(x9)
li x10, 0xe3b25d59b9ec466c
sd x10, 32(x9)
li x10, 0x5e26523a55614e46
sd x10, 40(x9)
li x10, 0x13d9cf874d2e7e20
sd x10, 48(x9)
li x10, 0xc4b643fce0105233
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
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 4(x11)
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x17
fcvt.d.w f14, x19
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
xori x13, x15, -253
fence.i
fltq.s x19, f16, f13
csrrs x18, fflags, x0
li x2, 2415919051
c.lwsp x13, 12(sp)
fence.i
fsgnj.s f19, f15, f16
csrrs x16, fflags, x0
fence.i
fclass.s x18, f15
csrrs x17, fflags, x0
c.addi x18, -17
csrrsi x16, frm, 26
fence.i
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
remw x16, x20, x17
fcvt.s.lu f15, x16, dyn
csrrs x20, fflags, x0
li x16, 7240716813589248043
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, mscratch, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.s f20, f19, rdn
csrrs x13, fflags, x0
c.addiw x14, -31
fcvt.s.w f20, x14, dyn
csrrs x17, fflags, x0
li x10, 2415919057
lwu x17, 1(x10)
mul x18, x17, x13
fence.i
c.mv x19, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x13, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x20, 13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x15, -30
fcvt.d.w f20, x14
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2785119764184113451 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -3260822840572327378 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
feq.s x14, f15, f19
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x16
fmin.s f17, f19, f17
csrrs x19, fflags, x0
sra x17, x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 50
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x16, fflags, x0
fnmadd.s f20, f20, f18, f19, dyn
csrrs x13, fflags, x0
c.addi16sp sp, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x14, -397
andi x16, x17, -1044
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x13, 978944
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x17
fltq.s x14, f20, f16
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x18
c.add x17, x18
srlw x16, x13, x13
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x19, x19
li x10, 2415919071
sb x14, 1(x10)
fli.s f16, 2.5
csrrs x14, fflags, x0
li x9, 2415919038
fld f18, 15(x9)
csrrs x15, fflags, x0
mul x19, x13, x20
fmaxm.s f13, f19, f18
csrrs x15, fflags, x0
li x2, 2415919042
c.sdsp x20, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f15, f13, f14, f17, dyn
csrrs x18, fflags, x0
mulhsu x20, x13, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x15
fcvt.lu.s x18, f13, dyn
csrrs x15, fflags, x0
li x17, 4650759574129409327
csrrs x20, mtval, x17
srli x20, x13, 2
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f18, f17, f17
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x9)
c.li x18, -9
fmaxm.d f13, f18, f15
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x19, x14
fmadd.d f15, f14, f18, f19, rne
csrrs x19, fflags, x0
remw x13, x14, x13
froundnx.d f14, f20, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x20, 63
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919049
fld f16, 8(x8)
csrrs x13, fflags, x0
c.lui x19, 0x7
li x15, -1 # SDModel boundary_value: integer boundary operand
and x20, x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
div x17, x20, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2685271695 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1197691799 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup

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