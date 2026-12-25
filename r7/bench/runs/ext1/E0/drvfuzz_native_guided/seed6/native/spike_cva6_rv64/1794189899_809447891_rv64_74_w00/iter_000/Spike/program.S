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
li x13, 0x9512056552598cfa
li x14, 0x452e8281c084b793
li x15, 0xad0001fac5a8dc2f
li x16, 0x9372769734433c39
li x17, 0x652049b335d775d3
li x18, 0x230aa8bfc453a2ed
li x19, 0xc3093b7c8fcc733
li x20, 0x2d030373edea9952
li x8, 0x444d899ca3090f29
fmv.d.x f13, x8
li x8, 0x2d0bb4be49e0b5b5
fmv.d.x f14, x8
li x8, 0xc367f9a5ed226aa7
fmv.d.x f15, x8
li x8, 0xff64d8e37d22e46
fmv.d.x f16, x8
li x8, 0xb919c5ad8cdab787
fmv.d.x f17, x8
li x8, 0x27e14a5f9afa97f7
fmv.d.x f18, x8
li x8, 0x6dbe1653a007302e
fmv.d.x f19, x8
li x8, 0xbd5d7a0b3e50f014
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x17d23f698dc2c375
sd x10, 0(x9)
li x10, 0xd727033e220cd811
sd x10, 8(x9)
li x10, 0xb028f2e1ea828d2d
sd x10, 16(x9)
li x10, 0x3f64dfe2de7f83ca
sd x10, 24(x9)
li x10, 0x57e8da4c78ba7842
sd x10, 32(x9)
li x10, 0x17969bc4e1c0f5b0
sd x10, 40(x9)
li x10, 0xe071edcb61162baf
sd x10, 48(x9)
li x10, 0xa0949fcfb4fdae20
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
fence.i
fleq.s x17, f16, f14
csrrs x15, fflags, x0
srai x18, x13, 25
remu x17, x20, x19
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919037
c.lw x13, 12(x8)
remu x17, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x13, x13, 1227
c.addi x17, 11
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2032019729 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2024169387 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x18, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x15, x16, x19
fltq.s x17, f15, f16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
fence.i
sll x14, x19, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 27
slt x19, x20, x18
mulhu x17, x19, x16
mulhsu x13, x20, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x17, x18, 1318
fmaxm.s f13, f18, f20
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slli x16, x13, 45
mulh x15, x16, x14
fmv.d.x f20, x17
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x15, x13
c.sub x13, x14
fcvt.s.d f16, f13, rne
csrrs x17, fflags, x0
flt.s x20, f18, f20
csrrs x13, fflags, x0
sltiu x16, x17, -1213
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x19, 42
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f18, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032
c.lwsp x19, 0(sp)
sraw x13, x13, x17
fcvt.l.d x15, f16, rtz
csrrs x14, fflags, x0
c.addw x15, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x15, f18
csrrs x17, fflags, x0
fli.s f18, 65536.0
csrrs x14, fflags, x0
fminm.d f16, f17, f20
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x9, 2415919041
lw x19, 12(x9)
fli.s f17, 65536.0
csrrs x16, fflags, x0
slli x15, x14, 48
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x17, x19
fmin.s f19, f18, f15
csrrs x18, fflags, x0
remu x19, x16, x18
csrrsi x19, fflags, 10
fcvt.d.l f17, x15, dyn
csrrs x17, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fnmadd.d f13, f16, f13, f17, rup
csrrs x13, fflags, x0
remu x13, x13, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fcvt.s.l f19, x14, dyn
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x16, x15
li x10, 2415919052
flw f17, 10(x10)
csrrs x20, fflags, x0
divw x14, x19, x13
li x2, 2415919051
c.ldsp x20, 16(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x20, x13, x19
c.andi x15, -23
fence.i
fleq.s x19, f20, f15
csrrs x14, fflags, x0
fence.i
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fminm.d f15, f17, f16
csrrs x20, fflags, x0
fmadd.d f16, f20, f19, f17, rtz
csrrs x19, fflags, x0
flt.s x19, f16, f15
csrrs x18, fflags, x0
fmv.x.w x17, f20
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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