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
li x13, 0xe07af212dcd8f838
li x14, 0xcb40015f6b6726a9
li x15, 0x29ce804bdd1d090e
li x16, 0x80c58e3ed81f1037
li x17, 0xeb6f63e308089c67
li x18, 0x6e0179df2fd2cb01
li x19, 0xe9a13b978d8bb340
li x20, 0xb55f15b9d254d839
li x8, 0x7623aa2a84afab16
fmv.d.x f13, x8
li x8, 0x562f7a8053a6691b
fmv.d.x f14, x8
li x8, 0xa8065fe8889dbf02
fmv.d.x f15, x8
li x8, 0xfa8e525a53084c28
fmv.d.x f16, x8
li x8, 0x2209615983fdaab6
fmv.d.x f17, x8
li x8, 0xa5b85b29c987576e
fmv.d.x f18, x8
li x8, 0x758f4e02981f0bbe
fmv.d.x f19, x8
li x8, 0xbdc49013e5596e7d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2b996e4d53632757
sd x10, 0(x9)
li x10, 0x4467d5834e26ecac
sd x10, 8(x9)
li x10, 0x61d94e45c09b30ca
sd x10, 16(x9)
li x10, 0x645e933a5abd679f
sd x10, 24(x9)
li x10, 0xe781ade0a4092464
sd x10, 32(x9)
li x10, 0xe0d2d29ab9d87e7b
sd x10, 40(x9)
li x10, 0x7a7898ee96ace4f0
sd x10, 48(x9)
li x10, 0x2feb3ac80c429bc8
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
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x11, 2415919055
c.sd x14, 8(x11)
fence i, iw
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 10(x10)
csrrs x19, fflags, x0
fence.i
li x2, 2415919072
c.lwsp x19, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x18, f18, f14
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x15
srlw x18, x15, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x19, x20
li x12, 2415919048
c.sw x13, 8(x12)
fli.s f20, -1.0
csrrs x17, fflags, x0
c.nop
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x19
fle.d x14, f16, f13
csrrs x13, fflags, x0
fcvt.w.d x18, f17, rtz
csrrs x19, fflags, x0
fmin.d f18, f19, f13
csrrs x20, fflags, x0
fence.i
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -6218514975203898959
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x14, time, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x19
slliw x13, x20, 9
c.subw x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.s f19, f18, rmm
csrrs x15, fflags, x0
li x11, 2415919046
fsw f17, 9(x11)
csrrs x13, fflags, x0
fence.i
add x19, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919039
lhu x14, 9(x10)
fence.i
fmsub.d f16, f18, f17, f14, rne
csrrs x19, fflags, x0
fence.i
xor x17, x14, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x16
fmaxm.s f17, f14, f18
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f18, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x16, x15
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x19, rtz
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x15, x17, -1571
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
div x19, x15, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x20, -1760
li x10, 2415919045
c.ld x14, 0(x10)
remw x15, x14, x15
lui x19, 237568
li x9, 2415919058
fld f18, 6(x9)
csrrs x17, fflags, x0
fence.i
fmaxm.d f16, f17, f16
csrrs x15, fflags, x0
divu x17, x14, x19
fminm.s f16, f16, f13
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, dyn
csrrs x19, fflags, x0
li x2, 2415919038
c.swsp x20, 8(sp)
addw x14, x18, x17
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
slti x14, x17, -1201
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -2
fcvt.wu.d x20, f15, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f18, f14, f17, f20, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sllw x14, x20, x13
fleq.s x19, f18, f20
csrrs x13, fflags, x0
froundnx.s f13, f17, dyn
csrrs x19, fflags, x0
fround.d f16, f15, rtz
csrrs x18, fflags, x0
fcvt.lu.s x14, f16, rtz
csrrs x14, fflags, x0
fnmadd.s f18, f20, f13, f20, rup
csrrs x20, fflags, x0
divw x16, x15, x16
c.addi16sp sp, 16
fcvt.wu.d x17, f17, rdn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 2(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x17, -16
fence.i
li x18, -4528997526583908150
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x13, mscratch, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x17, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7167591607707390996 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8613890298044396913 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x15, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x14
fence.i
fcvt.l.s x19, f20, dyn
csrrs x17, fflags, x0
c.subw x15, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x15, x15
mul x15, x17, x15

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