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
li x13, 0x2c2ff4b12747380b
li x14, 0x9834a07854034c65
li x15, 0x5c5305480205e7dc
li x16, 0x47f6f7768cb77daa
li x17, 0x10835869c50f3ad6
li x18, 0x3f9c103164d2ddfa
li x19, 0x14d6c66d41da4dda
li x20, 0x461ac96e32ca0549
li x8, 0xc14d9fa082970081
fmv.d.x f13, x8
li x8, 0x125ccd01131376d2
fmv.d.x f14, x8
li x8, 0xacef06a729bbf35f
fmv.d.x f15, x8
li x8, 0x8db7b1b0df494aaa
fmv.d.x f16, x8
li x8, 0x9c91366d3ae1eb86
fmv.d.x f17, x8
li x8, 0xa877dfdc0b424b4c
fmv.d.x f18, x8
li x8, 0xcc2cb2f7bba710da
fmv.d.x f19, x8
li x8, 0x78622b6e0474c36c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x954745e520f55a12
sd x10, 0(x9)
li x10, 0xabc68af6136ce303
sd x10, 8(x9)
li x10, 0x4a2e8437fc472dcd
sd x10, 16(x9)
li x10, 0x427dc32a3ec05a86
sd x10, 24(x9)
li x10, 0x49418bf6e83a721c
sd x10, 32(x9)
li x10, 0x75e47c52f9bb17db
sd x10, 40(x9)
li x10, 0xbd3d96e23db22f18
sd x10, 48(x9)
li x10, 0x9fa5864f4110cf48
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
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 13(x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f19, x16
csrrs x20, fflags, x0
fence.i
fnmadd.s f19, f18, f17, f17, rdn
csrrs x15, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 10(x8)
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
fleq.d x19, f18, f19
csrrs x15, fflags, x0
fence.tso
li x15, 1 # SDModel boundary_value: integer boundary operand
subw x13, x15, x15
remw x13, x14, x17
fcvt.s.l f20, x13, rmm
csrrs x20, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x16, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x16, x14, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x14, x13, x16
fcvt.l.d x19, f15, dyn
csrrs x18, fflags, x0
fminm.s f20, f14, f15
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f19, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 0(x9)
csrrs x13, fflags, x0
fmv.x.w x20, f16
csrrs x17, fflags, x0
fence.i
fence.i
sub x16, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulhsu x18, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x16, x20, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
slti x18, x16, -938
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x17, 54
csrrwi x14, mcause, 12
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f18, f13, f16, rdn
csrrs x15, fflags, x0
c.andi x15, -13
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x14, x14
fsgnjx.d f17, f17, f18
csrrs x13, fflags, x0
li x10, 2415919043
flw f18, 14(x10)
csrrs x16, fflags, x0
andi x19, x16, -733
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, dyn
csrrs x20, fflags, x0
fadd.s f18, f18, f14, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x12)
fmul.s f13, f16, f15, rtz
csrrs x19, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 2(x10)
fltq.d x13, f20, f18
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x15
fle.d x20, f18, f18
csrrs x18, fflags, x0
mulh x20, x15, x14
mulh x16, x18, x15
li x11, 2415919056
sh x16, 13(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7745242988807436687 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6901363517162436532 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulw x13, x16, x18
mul x13, x17, x16
slli x18, x14, 6
li x9, 2415919047
sw x13, 10(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x18, x13
c.li x15, -16
c.nop
fence.i
c.subw x13, x15
c.ebreak
c.li x15, -6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x15, x15
c.mv x16, x16
li x12, 2415919061
fld f17, 9(x12)
csrrs x16, fflags, x0
li x16, -1072063482804783670
csrrw x14, instret, x16
fcvt.w.s x16, f13, rmm
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
andi x19, x14, -805
lui x20, 757760
fdiv.s f17, f15, f20, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x13, 60
li x10, 2415919051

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