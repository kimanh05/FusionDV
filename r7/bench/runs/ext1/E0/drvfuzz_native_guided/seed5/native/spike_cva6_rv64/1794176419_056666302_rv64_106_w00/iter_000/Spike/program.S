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
li x13, 0x1d1b5d5c3524cab2
li x14, 0xfff2012eaf42e96e
li x15, 0x6cfee08415ca821d
li x16, 0x600c526f44afe8df
li x17, 0xfcb0dcf63a4af2b8
li x18, 0xca34cd29677f0082
li x19, 0x4414a07698ef0e3c
li x20, 0x581a832c291d81b7
li x8, 0xf91198623ebc91c2
fmv.d.x f13, x8
li x8, 0xc6aca4df92300fdd
fmv.d.x f14, x8
li x8, 0x675a143a09256e9
fmv.d.x f15, x8
li x8, 0x22b07c90c8ba88e8
fmv.d.x f16, x8
li x8, 0xe3432dc8b94117c8
fmv.d.x f17, x8
li x8, 0x2de452342c55f6c7
fmv.d.x f18, x8
li x8, 0xde9b4c7b3d44108f
fmv.d.x f19, x8
li x8, 0x6f8182a45135469b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb3033afa97b6138b
sd x10, 0(x9)
li x10, 0x7b3c7846a51ed002
sd x10, 8(x9)
li x10, 0x54e1ed0380a1a53e
sd x10, 16(x9)
li x10, 0x4845bdae6cf12f69
sd x10, 24(x9)
li x10, 0x57254c623483dff2
sd x10, 32(x9)
li x10, 0x75d981142ad78f2
sd x10, 40(x9)
li x10, 0x4982dc5b37e9d5a4
sd x10, 48(x9)
li x10, 0xb34bd112d28ef5e8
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
srlw x20, x17, x20
fence.i
li x9, 2415919064
ld x13, 10(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3651550794 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4111926801 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvtmod.w.d x18, f17, rtz
csrrs x13, fflags, x0
csrrci x15, mscratch, 1
li x2, 2415919070
c.sdsp x17, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x14, x13, x13
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
fcvtmod.w.d x18, f20, rtz
csrrs x16, fflags, x0
li x20, 5235958132901303424
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval2, x20
sraiw x13, x16, 20
fmv.d.x f14, x13
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3600923315 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x17
c.nop
li x9, 2415919067
fld f17, 1(x9)
csrrs x15, fflags, x0
li x15, 528377141983552981
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x15
li x11, 2415919053
fld f14, 16(x11)
csrrs x18, fflags, x0
fcvt.s.l f18, x14, rne
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x15, f20, rup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, -29
mulhu x19, x17, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x20, x14, x15
li x2, 2415919071
c.sdsp x18, 0(sp)
fnmsub.d f18, f14, f20, f13, rne
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x14, 22
fcvt.d.wu f16, x14
csrrs x17, fflags, x0
fminm.s f20, f16, f20
csrrs x18, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, 25
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 15(x10)
fsqrt.s f14, f13, rup
csrrs x13, fflags, x0
c.and x15, x15
c.addi x13, 29
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x16
csrrs x14, fflags, x0
fltq.d x20, f18, f14
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x16, x15, -544
c.lui x20, 0xffff0
fnmsub.d f18, f13, f15, f20, dyn
csrrs x17, fflags, x0
sraw x16, x13, x18
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f17, f17
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x17, x15, x16
fnmadd.s f19, f16, f14, f18, rup
csrrs x17, fflags, x0
c.sub x14, x14
fmv.d.x f15, x17
csrrs x16, fflags, x0
divw x13, x16, x14
fence.i
fcvt.lu.d x15, f20, rmm
csrrs x20, fflags, x0
fmaxm.d f17, f13, f17
csrrs x18, fflags, x0
mul x14, x13, x16
fleq.d x18, f18, f18
csrrs x13, fflags, x0
c.lui x14, 0xfffeb
fence.i
fcvt.s.wu f17, x18, rup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
add x13, x15, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x18, x20
fleq.s x19, f13, f18
csrrs x13, fflags, x0
c.lui x18, 0x2
fence.i
fltq.s x20, f20, f15
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rtz
csrrs x19, fflags, x0
li x9, 2415919061
sh x20, 11(x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x16, x18, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x13
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 6(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x14, x14
fcvt.w.s x16, f14, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f18, f17, f16
csrrs x14, fflags, x0
mulhu x17, x20, x16
csrrci x14, dscratch1, 29
divw x13, x14, x20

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