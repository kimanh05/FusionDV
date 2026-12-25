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
li x13, 0x504d338f45876a90
li x14, 0x83c0a44556d667d9
li x15, 0xf5e99fa4bf6035d3
li x16, 0x806e2a9c5a935ac9
li x17, 0x33e5a5980dff3b2e
li x18, 0x626fe3b41e2d0f4e
li x19, 0x2f4b064a7bb719dc
li x20, 0xe9c5047121d881aa
li x8, 0x85343ba917d18c9f
fmv.d.x f13, x8
li x8, 0x7e3c23ac5bb4ba93
fmv.d.x f14, x8
li x8, 0x92a7e89ec67472c3
fmv.d.x f15, x8
li x8, 0xde1a12164aea352c
fmv.d.x f16, x8
li x8, 0xc44f623ecc21983e
fmv.d.x f17, x8
li x8, 0x77bb4b9c21c1636e
fmv.d.x f18, x8
li x8, 0xbb5c088580292611
fmv.d.x f19, x8
li x8, 0xb6a782d94cb841c6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf93ff549be1a44d9
sd x10, 0(x9)
li x10, 0x89886844f9846042
sd x10, 8(x9)
li x10, 0x9fada0ec5fc3c1f5
sd x10, 16(x9)
li x10, 0x562abb88a4e32aaa
sd x10, 24(x9)
li x10, 0x5f32a404e71627dd
sd x10, 32(x9)
li x10, 0x8c29e3f09a582071
sd x10, 40(x9)
li x10, 0xcb5667e29b733e1b
sd x10, 48(x9)
li x10, 0x1a2752e98bdb2e25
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
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2241024720 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4266276828 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f16, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f19, f14, f16
csrrs x16, fflags, x0
fence.i
c.slli x18, 33
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x15
c.nop
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x19, fflags, x0
feq.s x16, f16, f14
csrrs x15, fflags, x0
mulhsu x13, x16, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919038
c.ld x13, 8(x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x14, x19
fltq.d x14, f17, f15
csrrs x15, fflags, x0
fsub.d f13, f16, f15, rtz
csrrs x13, fflags, x0
ori x18, x19, 931
fsqrt.d f16, f13, rmm
csrrs x15, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
andi x17, x14, -762
mulhsu x14, x16, x13
fmv.d.x f13, x18
csrrs x20, fflags, x0
fsgnj.s f16, f14, f14
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x14, x13
froundnx.d f17, f17, rdn
csrrs x13, fflags, x0
mulw x18, x13, x20
fsgnjx.s f18, f16, f16
csrrs x19, fflags, x0
fnmadd.d f19, f14, f17, f19, dyn
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, dyn
csrrs x17, fflags, x0
li x12, 2415919043
ld x17, 9(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x16, x13, x16
addi x14, x14, 1721
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x20, x14, x16
fmsub.s f17, f16, f20, f20, rup
csrrs x19, fflags, x0
fence.i
fcvt.s.wu f17, x15, rne
csrrs x15, fflags, x0
fmul.s f20, f20, f20, rup
csrrs x17, fflags, x0
li x8, 2415919069
sh x14, 0(x8)
li x2, 2415919065
c.sdsp x17, 0(sp)
c.add x16, x19
fcvt.s.wu f18, x16, rtz
csrrs x17, fflags, x0
li x2, 2415919066
c.lwsp x20, 16(sp)
fence.i
c.srai x14, 13
c.nop
rem x13, x14, x20
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x13, 885
fence.i
li x11, 2415919061
fsw f14, 5(x11)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f18, f16, f20
csrrs x18, fflags, x0
fminm.s f20, f15, f19
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x15, x13
fcvt.l.d x16, f18, rne
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x18, x17, -1174
fmul.d f19, f13, f13, rdn
csrrs x18, fflags, x0
sraiw x15, x18, 18
c.addi x18, 15
fcvt.s.w f18, x19, rtz
csrrs x19, fflags, x0
fcvt.d.s f15, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x19, -5342868677494947150
csrrc x18, cycle, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x15, x16
fence ior, ow
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x20, x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, 23
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x19, x19
fcvt.d.w f16, x20
csrrs x16, fflags, x0
li x17, 4
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x15, mcause, x17
xori x17, x18, -1612
fsgnj.d f17, f20, f20
csrrs x19, fflags, x0
li x10, 2415919062
fsw f19, 12(x10)
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x16, x15
csrrci x14, instret, 26
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x14, x15, x13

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