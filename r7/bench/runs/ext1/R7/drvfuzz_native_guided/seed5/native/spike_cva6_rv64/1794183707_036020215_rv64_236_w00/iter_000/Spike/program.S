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
li x13, 0x35409b73c4450b1a
li x14, 0x6a66b7f1b8c98dd1
li x15, 0x18e2c2fd362108cb
li x16, 0x9164219c94abbd5f
li x17, 0xa86524da5e2148a7
li x18, 0xbd3325050fcf6d37
li x19, 0xb5535e75f9e3136a
li x20, 0xc57209c35df3576a
li x8, 0xfd9e2d7babf161c5
fmv.d.x f13, x8
li x8, 0x8a0bc916f0a3b6a8
fmv.d.x f14, x8
li x8, 0x6394e686fabb954b
fmv.d.x f15, x8
li x8, 0x6a6e42b1fb75b91c
fmv.d.x f16, x8
li x8, 0x34b4a759f556619a
fmv.d.x f17, x8
li x8, 0x3c5eec464a3969bd
fmv.d.x f18, x8
li x8, 0x425f72dd629ff4d3
fmv.d.x f19, x8
li x8, 0xa6382952c151da1f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x355c0c3a81ca3af1
sd x10, 0(x9)
li x10, 0x1a39fd917ee01e4a
sd x10, 8(x9)
li x10, 0x7a93ac0be0a7d5b5
sd x10, 16(x9)
li x10, 0x34cd83ad3136fb1c
sd x10, 24(x9)
li x10, 0x495b43f7c2531f65
sd x10, 32(x9)
li x10, 0xb2b972df70047698
sd x10, 40(x9)
li x10, 0xfd3d269fdafd6fdd
sd x10, 48(x9)
li x10, 0x64de11942d8ef636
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
li x8, 2415919065
lhu x13, 0(x8)
fli.d f20, -1.0
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f19, f13, f20
csrrs x15, fflags, x0
fsub.d f19, f16, f15, rtz
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 216485266 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1808958476 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli x17, x13, 62
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x18, f15, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f13, f18, f14, f16, rdn
csrrs x20, fflags, x0
fmadd.d f18, f15, f15, f17, dyn
csrrs x19, fflags, x0
or x13, x14, x20
li x9, 2415919061
lhu x17, 1(x9)
slli x17, x18, 61
fence.i
li x2, 2415919042
c.swsp x13, 16(sp)
slliw x13, x18, 14
c.addi x19, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x15
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x17, x15
fcvt.d.wu f17, x15
csrrs x16, fflags, x0
fcvt.wu.d x19, f20, rne
csrrs x15, fflags, x0
fle.s x20, f18, f19
csrrs x13, fflags, x0
remuw x20, x15, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x17, x17
fsub.d f20, f17, f17, rup
csrrs x14, fflags, x0
c.lui x16, 0xfffe5
fence.i
fmin.s f18, f13, f18
csrrs x15, fflags, x0
mulhsu x15, x20, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x13, -5220688285194475730
csrrs x14, dscratch0, x13
c.addi x13, -9
lui x16, 593920
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x16
csrrwi x13, instret, 23
fleq.s x18, f19, f19
csrrs x20, fflags, x0
rem x17, x20, x17
fcvt.d.l f14, x14, dyn
csrrs x15, fflags, x0
c.and x13, x13
li x12, 2415919069
c.sw x15, 12(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x20, x16
fence.i
fdiv.s f14, f19, f20, dyn
csrrs x17, fflags, x0
fminm.s f20, f16, f16
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f18, f20, f17, dyn
csrrs x14, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 12(x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f19, x16
csrrs x19, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 6(x9)
csrrs x19, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x13
fence irw, io
c.li x15, 16
fmax.s f16, f13, f16
csrrs x13, fflags, x0
fence.i
divuw x17, x20, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 0(x10)
c.addw x14, x15
mulh x16, x17, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
feq.s x18, f17, f15
csrrs x16, fflags, x0
fmax.s f19, f18, f19
csrrs x20, fflags, x0
mulhsu x19, x13, x18
fcvt.lu.s x20, f14, rdn
csrrs x16, fflags, x0
li x18, 1124304832
csrrs x17, dcsr, x18
c.xor x15, x13
li x2, 2415919051
c.ldsp x16, 0(sp)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x13
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 11(x11)
c.addi x14, -2
c.li x16, 29
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fence.i
xor x20, x19, x20
fmsub.s f15, f17, f20, f20, rmm
csrrs x20, fflags, x0
fence.i
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0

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