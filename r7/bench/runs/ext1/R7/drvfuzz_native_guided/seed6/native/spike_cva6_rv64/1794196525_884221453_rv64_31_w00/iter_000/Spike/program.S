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
li x13, 0xcc5587cd0e0976ff
li x14, 0x2c2cc05ca1f79fe7
li x15, 0x422246f621cdeda7
li x16, 0x4a76550b4375866a
li x17, 0x746550478bf08e1b
li x18, 0x430f6a7c720b86d2
li x19, 0x98b065271ac283f2
li x20, 0x6079cceb3833cea1
li x8, 0x7de6dcb20660d477
fmv.d.x f13, x8
li x8, 0x3177a191e188fada
fmv.d.x f14, x8
li x8, 0x20f1076c5f68585f
fmv.d.x f15, x8
li x8, 0x29cba6d705db3444
fmv.d.x f16, x8
li x8, 0x56e86098b975a5ae
fmv.d.x f17, x8
li x8, 0x852f6dd115f79c9c
fmv.d.x f18, x8
li x8, 0xe4858e0113998608
fmv.d.x f19, x8
li x8, 0xeee53b2f7d22ba64
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc3f75484bcfe2d0d
sd x10, 0(x9)
li x10, 0xa48978da3f1a00d2
sd x10, 8(x9)
li x10, 0xed506ab1df59c3a0
sd x10, 16(x9)
li x10, 0xb8b090e255745d72
sd x10, 24(x9)
li x10, 0xaa8028ba3e05ab3a
sd x10, 32(x9)
li x10, 0x5f3cd4a02a922980
sd x10, 40(x9)
li x10, 0x3938a5ced1b7a8bd
sd x10, 48(x9)
li x10, 0x82a872cf9b3d6614
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
divu x17, x16, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x20, fflags, x0
li x11, 2415919070
c.lw x14, 4(x11)
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x20, x19, x20
fleq.s x13, f15, f20
csrrs x18, fflags, x0
fmv.d.x f14, x18
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, rmm
csrrs x14, fflags, x0
c.srai x14, 40
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f14, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x17, f13, f17
csrrs x15, fflags, x0
fli.d f16, 0.75
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x15, x17
feq.s x15, f17, f18
csrrs x20, fflags, x0
ori x13, x19, 870
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fclass.s x20, f16
csrrs x20, fflags, x0
fnmadd.d f17, f16, f13, f15, dyn
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x15, x14, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, 6
li x9, 2415919047
lb x15, 6(x9)
fmaxm.s f14, f18, f19
csrrs x14, fflags, x0
fence.i
sltiu x20, x16, 1218
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f19, f17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.w.x f18, x15
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 16(x8)
csrrs x19, fflags, x0
fence.i
li x2, 2415919038
c.ldsp x16, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x18, x15, 16
fadd.d f15, f19, f13, rne
csrrs x20, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x19
fmaxm.s f20, f14, f17
csrrs x17, fflags, x0
addw x20, x18, x15
li x20, 8845846638167665144
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x14, mtval2, x20
fmul.d f17, f14, f20, rmm
csrrs x16, fflags, x0
mulh x20, x19, x15
fmadd.s f15, f19, f19, f14, dyn
csrrs x14, fflags, x0
fcvt.d.w f18, x19
csrrs x18, fflags, x0
mulh x18, x16, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032
c.sdsp x16, 16(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x16, fflags, x0
fence.i
li x14, 1141410652
csrrw x14, dcsr, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remu x19, x17, x14
fmax.d f18, f14, f13
csrrs x16, fflags, x0
fle.d x13, f17, f16
csrrs x14, fflags, x0
c.sub x15, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x15, x18, x17
fsub.d f18, f19, f16, rdn
csrrs x20, fflags, x0
c.or x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x14, x17
c.lui x13, 0xffffb
fsub.s f14, f19, f18, rmm
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x15
slt x19, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f14, f15, f13
csrrs x15, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 0(x12)
remu x14, x19, x16
fclass.s x14, f18
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x14, 48
li x2, 2415919041
c.swsp x20, 12(sp)
divuw x16, x16, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fsgnjx.s f18, f13, f13
csrrs x20, fflags, x0
fence.i
fence.i
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)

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