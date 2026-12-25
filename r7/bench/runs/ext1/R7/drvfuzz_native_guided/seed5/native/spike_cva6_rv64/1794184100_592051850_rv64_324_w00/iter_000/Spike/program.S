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
li x13, 0x44cab6e972cdbaeb
li x14, 0xb7fa0c3b24b0a386
li x15, 0x31d84393cc92deeb
li x16, 0xa5c31584cf20e560
li x17, 0x146f3170a27d1f14
li x18, 0x1ead8b711a90aa46
li x19, 0x95b25ebf0d28c5f0
li x20, 0xa2c116dbccdaaa6f
li x8, 0x344dc0b03422fa4
fmv.d.x f13, x8
li x8, 0x4f8692af52a2d28c
fmv.d.x f14, x8
li x8, 0x2cf847f1742276de
fmv.d.x f15, x8
li x8, 0x7fb28c9f9bc02a62
fmv.d.x f16, x8
li x8, 0x2e6f41aabfbc35e9
fmv.d.x f17, x8
li x8, 0x4e0d3b88e08f413
fmv.d.x f18, x8
li x8, 0x92d466ecf23842e5
fmv.d.x f19, x8
li x8, 0x3515181bf1f76e01
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4148387b910c6d84
sd x10, 0(x9)
li x10, 0x68544d18f30e10ec
sd x10, 8(x9)
li x10, 0xdf763d65532d63f1
sd x10, 16(x9)
li x10, 0xe406bdd8281e8d2e
sd x10, 24(x9)
li x10, 0xc9ae4061fd636730
sd x10, 32(x9)
li x10, 0xbd54835bb42d6dc5
sd x10, 40(x9)
li x10, 0xb79c45cc4f5884c0
sd x10, 48(x9)
li x10, 0xe531b62e1e82daa7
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
li x11, 2415919059
sb x19, 4(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fence r, iorw
li x8, 2415919068
sd x14, 13(x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x13
c.andi x13, 15
li x9, 2415919072
flw f14, 8(x9)
csrrs x20, fflags, x0
fence.i
fcvt.s.d f14, f19, dyn
csrrs x14, fflags, x0
fmsub.s f17, f20, f20, f14, dyn
csrrs x19, fflags, x0
fence.i
feq.d x19, f19, f16
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 23
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
add x15, x20, x18
fence.i
srl x16, x17, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x13
li x18, -6567720972634035146
csrrw x19, instret, x18
fence.i
fnmsub.s f19, f15, f13, f17, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x16, x17, 74
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x12)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x14, x15, x16
fcvt.w.d x19, f13, dyn
csrrs x17, fflags, x0
rem x19, x20, x14
sltu x20, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x19
slt x20, x13, x14
or x13, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srai x13, 46
fcvt.lu.d x13, f17, rdn
csrrs x14, fflags, x0
fli.s f18, 2.5
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f15, x18
csrrs x14, fflags, x0
c.lui x16, 0x2
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fcvt.s.wu f19, x16, rtz
csrrs x20, fflags, x0
froundnx.s f15, f14, dyn
csrrs x16, fflags, x0
fmsub.s f19, f16, f16, f20, rmm
csrrs x16, fflags, x0
c.lui x20, 0x15
subw x13, x14, x20
fcvtmod.w.d x19, f19, rtz
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3108915036 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3290473111 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x13, -169
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 6(x12)
fcvt.s.l f16, x16, dyn
csrrs x14, fflags, x0
flt.d x19, f20, f20
csrrs x18, fflags, x0
divuw x16, x20, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x16, x13
fence.i
c.srai x14, 61
c.nop
fcvt.d.s f16, f18
csrrs x14, fflags, x0
fsub.d f13, f19, f18, rmm
csrrs x15, fflags, x0
slliw x14, x14, 17
c.xor x14, x14
fli.s f19, min
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x14, -15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x19
divw x17, x14, x16
li x2, 2415919063
c.swsp x17, 8(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x17, dyn
csrrs x15, fflags, x0
froundnx.d f13, f14, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f20, f19, f20, rne
csrrs x16, fflags, x0
fence.i
csrrci x16, mscratch, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divuw x19, x18, x15
fmin.s f13, f19, f19
csrrs x17, fflags, x0
fmax.d f19, f20, f18
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 0(x11)
froundnx.s f16, f20, dyn
csrrs x16, fflags, x0
fltq.s x14, f16, f18
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand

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