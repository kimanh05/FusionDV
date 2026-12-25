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
li x13, 0x991bfa1c594e7d3e
li x14, 0x952b314ae2a74fe3
li x15, 0xc7bb3fa542bed037
li x16, 0x9bca78841c168d2e
li x17, 0x5ad27ba3d637ef31
li x18, 0x45f7a683ab715c91
li x19, 0xc375f15d11d31bb9
li x20, 0x31b7d8ba0904a8fb
li x8, 0x6138c1f250cd105b
fmv.d.x f13, x8
li x8, 0xa311609c1a197643
fmv.d.x f14, x8
li x8, 0x6029c707b03bba3c
fmv.d.x f15, x8
li x8, 0x7556cb64cca9e718
fmv.d.x f16, x8
li x8, 0x26b6e605edf9955a
fmv.d.x f17, x8
li x8, 0xd892036a2beca6db
fmv.d.x f18, x8
li x8, 0xd70aa9d5118d1037
fmv.d.x f19, x8
li x8, 0x900f48bb93c7c7ef
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe063ae85b3a81e9d
sd x10, 0(x9)
li x10, 0x2cb224f0682769af
sd x10, 8(x9)
li x10, 0x662062c3f9d9a49e
sd x10, 16(x9)
li x10, 0x78c3096bae5c6ed7
sd x10, 24(x9)
li x10, 0xb42f13f5ce9507e0
sd x10, 32(x9)
li x10, 0x8096fb2706b004b2
sd x10, 40(x9)
li x10, 0xb34bef3eaaa2c770
sd x10, 48(x9)
li x10, 0xc3fee73095c95299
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
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919036
fld f14, 4(x12)
csrrs x14, fflags, x0
c.addiw x16, -8
fmv.d.x f16, x17
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x19, x16, x18
fleq.s x15, f15, f17
csrrs x18, fflags, x0
c.ebreak
divu x17, x20, x16
c.srai x15, 56
c.andi x14, 30
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f15, 4.0
csrrs x14, fflags, x0
fence orw, o
li x8, 2415919034
sd x20, 7(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f14, f13, f14
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x17, x20
fcvtmod.w.d x15, f20, rtz
csrrs x20, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 13(x8)
c.and x13, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x18, x16
c.li x13, -22
fcvt.d.lu f18, x19, dyn
csrrs x16, fflags, x0
li x12, 2415919037
fsd f14, 1(x12)
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
or x13, x14, x17
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x8)
li x9, 2415919042
c.lw x13, 8(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
mulh x16, x14, x15
fmul.s f16, f20, f17, dyn
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
li x16, 1
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrs x16, frm, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1772515343 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2823215095 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f20, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x16, 33
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x15, x17
mulh x14, x14, x15
lui x19, 409600
c.nop
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x14, dyn
csrrs x14, fflags, x0
fcvt.s.w f20, x20, rmm
csrrs x18, fflags, x0
li x19, -4406504463604607384
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, dpc, x19
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 9(x8)
csrrs x20, fflags, x0
fence.i
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 13(x12)
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x17, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2187481716747152792 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 902647406920747321 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence ir, orw
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
c.slli x20, 2
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 0(x10)
fmaxm.s f19, f20, f15
csrrs x14, fflags, x0
fmv.w.x f18, x18
csrrs x15, fflags, x0
fence.i
fminm.s f14, f17, f15
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, dyn
csrrs x17, fflags, x0
li x11, 2415919036
lhu x16, 12(x11)
fli.d f13, 16.0
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x17
divuw x19, x20, x19
fsgnjn.d f19, f13, f17
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fmsub.d f17, f15, f18, f16, rdn
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x16, x18, -1004
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 25
c.addiw x19, -8
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x14, x16
fmsub.s f15, f16, f14, f14, dyn
csrrs x14, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 6(x9)
csrrs x17, fflags, x0
fcvt.d.l f19, x19, rtz
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
fnmsub.s f16, f13, f13, f14, rdn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f13, f13, f14, f18, rdn
csrrs x13, fflags, x0
c.lui x13, 0x15
div x14, x15, x15
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 15(x9)
fence.i
sraw x17, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.lu f16, x14, dyn
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand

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