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
li x13, 0x6686485a402f4e2c
li x14, 0x923ea2d33f24d782
li x15, 0xb40c6dca448494c5
li x16, 0x12fdfa8037445f09
li x17, 0x56857dff2167f19b
li x18, 0xa7c37c74a22c6b90
li x19, 0xcc62ac1abc646d93
li x20, 0x7210e1e4f21a65f4
li x8, 0x2055f69508064915
fmv.d.x f13, x8
li x8, 0x44b27fe0a07ff4f7
fmv.d.x f14, x8
li x8, 0x16b716e61c64294d
fmv.d.x f15, x8
li x8, 0xcffa71bac07d9a6
fmv.d.x f16, x8
li x8, 0x5226af472bee9997
fmv.d.x f17, x8
li x8, 0x242235dcdf62dc67
fmv.d.x f18, x8
li x8, 0x958f28a9b1fc0c21
fmv.d.x f19, x8
li x8, 0x575c63f1a4a31453
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbf772b7cdd06c236
sd x10, 0(x9)
li x10, 0xe9512ffb644f8cf4
sd x10, 8(x9)
li x10, 0x61f881ee12c18413
sd x10, 16(x9)
li x10, 0xa5cdf2063185d462
sd x10, 24(x9)
li x10, 0x250d904ee289d600
sd x10, 32(x9)
li x10, 0xac762fad918053b7
sd x10, 40(x9)
li x10, 0xf6f0a7730c438719
sd x10, 48(x9)
li x10, 0x4a0b7a29b67827b5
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
fminm.s f19, f16, f14
csrrs x20, fflags, x0
fminm.d f16, f20, f13
csrrs x16, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 1(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x14, x18, 5
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, 13
fence o, iorw
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x16, x20
remu x14, x14, x20
fmv.x.d x13, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x18, 59
fadd.d f14, f18, f18, rdn
csrrs x15, fflags, x0
fence.i
fleq.s x20, f18, f15
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x14, x19
flt.d x13, f20, f14
csrrs x13, fflags, x0
c.lui x19, 0xffff5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.d x18, f13
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
fcvt.lu.s x20, f13, rtz
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x18, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.s.l f20, x17, rdn
csrrs x19, fflags, x0
c.sub x13, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x17
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1646879276811374292 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6660192314664914647 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f15, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 16(x12)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 8(x9)
lui x15, 462848
fmv.x.d x13, f18
csrrs x20, fflags, x0
c.li x20, -11
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f20, f16, f14
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, -27
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 7
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
csrrci x18, mcause, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x18, x14, x16
divw x16, x17, x20
fence.i
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -766734882161000213
csrrs x17, dscratch1, x19
fmv.d.x f18, x17
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi x19, -23
mul x18, x13, x18
li x9, 2415919049
c.ld x14, 0(x9)
fmadd.s f19, f19, f17, f20, dyn
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f13, f20, f20, dyn
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rmm
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x11, 2415919069
lhu x18, 2(x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fence.i
fnmadd.s f17, f19, f19, f13, dyn
csrrs x19, fflags, x0
fround.s f15, f20, dyn
csrrs x14, fflags, x0
fround.d f19, f16, rne
csrrs x14, fflags, x0
fminm.d f14, f16, f13
csrrs x13, fflags, x0
fence.i
fence.i
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 15(x9)
csrrs x18, fflags, x0
csrrwi x13, dscratch1, 28
c.sub x14, x14
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 3(x9)
fmv.x.d x17, f15
csrrs x16, fflags, x0
fsub.d f13, f14, f15, rup
csrrs x19, fflags, x0
fmv.x.w x18, f16
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x17
fmsub.s f18, f17, f16, f18, rtz
csrrs x15, fflags, x0
fence.i
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 6(x8)
srli x16, x16, 47
csrrci x18, mcause, 19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x19, x13, x17
fcvt.d.s f17, f20
csrrs x14, fflags, x0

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