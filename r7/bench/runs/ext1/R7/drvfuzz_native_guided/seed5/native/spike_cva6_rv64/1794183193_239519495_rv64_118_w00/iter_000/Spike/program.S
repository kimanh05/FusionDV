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
li x13, 0x366005f305b76fa5
li x14, 0x9c7631fb5cd32913
li x15, 0x68122b5ceff3ceb0
li x16, 0x1ca23d74b0d55ae2
li x17, 0x8b60d9965ba9118d
li x18, 0x49f58181cd0ac706
li x19, 0x5ec152ea56c44833
li x20, 0x749f7f0e255487f4
li x8, 0x317e257c4b724f3c
fmv.d.x f13, x8
li x8, 0x36cfe459e8c7f210
fmv.d.x f14, x8
li x8, 0xe0ff2ea5d31b15bf
fmv.d.x f15, x8
li x8, 0xcdd724085bb704e0
fmv.d.x f16, x8
li x8, 0x8657194e3298a272
fmv.d.x f17, x8
li x8, 0x848c5b82f101425f
fmv.d.x f18, x8
li x8, 0x38e83de4f0307aac
fmv.d.x f19, x8
li x8, 0xfb5340cfb46b0661
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfdac918d9cebeb76
sd x10, 0(x9)
li x10, 0x3fab77423f634666
sd x10, 8(x9)
li x10, 0x54027b772dc67c78
sd x10, 16(x9)
li x10, 0xd1dee39a8d31c0e
sd x10, 24(x9)
li x10, 0x15fc6e74a877b7f7
sd x10, 32(x9)
li x10, 0x88925ba976234d95
sd x10, 40(x9)
li x10, 0x24c2b8147d25833
sd x10, 48(x9)
li x10, 0xa36fe5607ab3843c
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
c.sub x14, x14
fence.i
sltiu x18, x16, -1302
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
sltu x14, x16, x14
feq.s x16, f19, f14
csrrs x14, fflags, x0
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 0(x9)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x18
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 6(x8)
fnmadd.d f18, f15, f14, f17, rne
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rdn
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x13
fcvt.s.d f20, f14, rne
csrrs x20, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, rne
csrrs x15, fflags, x0
mul x13, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 12
fminm.d f15, f16, f19
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.xor x14, x13
slliw x17, x16, 24
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 4(x9)
csrrs x20, fflags, x0
csrrci x14, frm, 29
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x20, x14, x13
fmv.d.x f19, x15
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x14, x19
mulhu x17, x20, x16
divuw x13, x14, x19
remuw x14, x19, x16
fround.d f13, f17, dyn
csrrs x18, fflags, x0
li x12, 2415919055
sh x13, 7(x12)
divuw x16, x20, x20
addw x14, x13, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x15
slt x19, x17, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x18, dyn
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, 219
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919056
c.ld x14, 8(x11)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fdiv.s f17, f19, f20, rmm
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x16
froundnx.d f20, f17, rmm
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.d x18, f15, dyn
csrrs x16, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
fnmsub.s f14, f18, f16, f15, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 8(sp)
li x2, 2415919053
c.sdsp x16, 16(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
and x14, x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -765011752006063064 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -3461074898201702145 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x13, x15
li x8, 2415919067
sh x13, 6(x8)
fli.d f14, 0x1.0p-7
csrrs x15, fflags, x0
fence.i
c.srli x15, 40
fnmsub.d f19, f20, f20, f13, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f17, 2.5
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x17, x17, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -5474300041089160382
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch0, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.s x18, f15, f17
csrrs x17, fflags, x0
divuw x15, x13, x20
fence.i
fsgnjx.d f20, f16, f14
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f18, f18, f13
csrrs x13, fflags, x0
fcvt.s.l f13, x14, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f19, x19
csrrs x20, fflags, x0
c.lui x19, 0xf
li x11, 2415919056
fld f18, 11(x11)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, rne # Post data-sensitive cleanup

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