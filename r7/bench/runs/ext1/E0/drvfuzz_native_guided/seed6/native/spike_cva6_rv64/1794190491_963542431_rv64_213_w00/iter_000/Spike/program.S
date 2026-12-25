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
li x13, 0x70cc89382b69bfa9
li x14, 0x8aa9c5e6bd2ef871
li x15, 0x2a9da447da89962f
li x16, 0xc750e7a429abf9a
li x17, 0x44e0dee28dc8fbbc
li x18, 0x59e238e5ad16d1f9
li x19, 0x6e0a4daac798025f
li x20, 0xca9992fbca2faf0a
li x8, 0xa9cbd01e724c9103
fmv.d.x f13, x8
li x8, 0x56c1d0e62070e2a
fmv.d.x f14, x8
li x8, 0x9f71e605ca0e33ff
fmv.d.x f15, x8
li x8, 0x240c91633f19c99a
fmv.d.x f16, x8
li x8, 0xbe26278c6e3a8ce7
fmv.d.x f17, x8
li x8, 0x6761e886d2ef6f5f
fmv.d.x f18, x8
li x8, 0x575d25ac764d754a
fmv.d.x f19, x8
li x8, 0xe170403a97c055fa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8a58e12144415b1d
sd x10, 0(x9)
li x10, 0xd2b4033c0e3c3eac
sd x10, 8(x9)
li x10, 0x9ab7f2a8f7391c3e
sd x10, 16(x9)
li x10, 0x150a79816007d97c
sd x10, 24(x9)
li x10, 0xb15f30a304433457
sd x10, 32(x9)
li x10, 0xe1c9011548495db
sd x10, 40(x9)
li x10, 0x62860f59ed8f12c8
sd x10, 48(x9)
li x10, 0xd29355f9324abb2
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
fcvt.lu.s x20, f20, rmm
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919037
flw f19, 0(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x19, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sra x16, x18, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f17, f18, f16
csrrs x17, fflags, x0
fence.i
ori x15, x16, -1299
li x11, 2415919047
c.sw x15, 0(x11)
fence.i
mulhu x14, x13, x16
sra x16, x19, x16
fence.i
c.or x14, x14
fcvt.lu.d x19, f13, rtz
csrrs x18, fflags, x0
remu x13, x18, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
mul x14, x17, x13
c.and x13, x15
fnmadd.s f15, f14, f15, f15, rtz
csrrs x18, fflags, x0
fmax.s f16, f17, f14
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x17, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 56
li x15, 1 # SDModel boundary_value: integer boundary operand
and x16, x15, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x16, fflags, x0
csrrci x17, mtval, 7
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 13
xori x16, x13, -1836
fli.s f13, 1.5
csrrs x14, fflags, x0
fmsub.d f13, f20, f15, f16, rup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x14, f14, f19
csrrs x17, fflags, x0
feq.d x14, f20, f20
csrrs x15, fflags, x0
fsgnj.d f19, f20, f16
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x14, 0xffff7
fmaxm.s f16, f17, f14
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f20, f17, f14, f16, rtz
csrrs x16, fflags, x0
c.slli x20, 20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
mulhu x14, x16, x16
fence.i
fence.i
fence.i
fmul.d f15, f17, f14, rdn
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
fcvt.s.wu f19, x20, rtz
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f20, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x15
remu x17, x15, x17
fmul.s f16, f18, f15, rne
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2084214527777846705 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5500389273419024078 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
sltu x16, x16, x17
slti x15, x14, -2022
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 12(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x15
fence.i
addi x19, x16, -224
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fmul.s f18, f20, f18, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f20, f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919072
c.ld x14, 8(x12)
c.srli x15, 40
fmv.x.d x17, f18
csrrs x20, fflags, x0
fle.d x15, f19, f15
csrrs x16, fflags, x0
c.nop
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x20
fence.i
mulh x19, x18, x20
divuw x13, x15, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x16, x13, 24
c.xor x14, x15
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 10(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f14, f20, f20
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, rdn
csrrs x16, fflags, x0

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