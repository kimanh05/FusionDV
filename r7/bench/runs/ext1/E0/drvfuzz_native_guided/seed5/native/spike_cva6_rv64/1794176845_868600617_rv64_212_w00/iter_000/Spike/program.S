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
li x13, 0xa471bafc16646dbc
li x14, 0x6ee7c0ac824c830d
li x15, 0x82170f33fc6b6f46
li x16, 0xac356bb6fc7203d5
li x17, 0xbb081fc61c5ae997
li x18, 0x67ed927cce257a30
li x19, 0x3b839ac0705b86e5
li x20, 0xef81e2193f6a81d2
li x8, 0xdd97c11c67fe47a7
fmv.d.x f13, x8
li x8, 0x5a39bacf3c6e26bd
fmv.d.x f14, x8
li x8, 0xf5a518571f3caed5
fmv.d.x f15, x8
li x8, 0x2451480f1b27925c
fmv.d.x f16, x8
li x8, 0x7f6348b2e9ca7f4
fmv.d.x f17, x8
li x8, 0xa2a09cf04338417
fmv.d.x f18, x8
li x8, 0xf8cbf0bc9d21cd7
fmv.d.x f19, x8
li x8, 0xfa25cfe7aa956d48
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1ae0049977d33531
sd x10, 0(x9)
li x10, 0x8aac169e11b2f182
sd x10, 8(x9)
li x10, 0x7e99da3730df66f
sd x10, 16(x9)
li x10, 0x27bd15d6a763c44e
sd x10, 24(x9)
li x10, 0xc438dabc5844f090
sd x10, 32(x9)
li x10, 0x76d35505bdd457d5
sd x10, 40(x9)
li x10, 0x95cbf73ad641b145
sd x10, 48(x9)
li x10, 0xf4b49ca2d6af08ac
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
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x13, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x16, x20
c.slli x20, 2
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rup
csrrs x16, fflags, x0
csrrsi x18, frm, 0
fcvt.s.w f19, x15, rne
csrrs x13, fflags, x0
froundnx.d f18, f15, rmm
csrrs x15, fflags, x0
sll x16, x13, x20
c.andi x14, -28
fence.i
fadd.d f19, f18, f15, dyn
csrrs x18, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x17, 7
fminm.s f18, f19, f16
csrrs x18, fflags, x0
fnmadd.s f13, f17, f17, f15, rup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x15, 634
srl x16, x14, x14
add x14, x19, x17
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fminm.d f14, f17, f19
csrrs x20, fflags, x0
fence.i
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x18, x13
fmsub.d f13, f16, f20, f19, rne
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x15, x20
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x17, x18
li x11, 2415919044
lb x13, 4(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fsgnjn.s f13, f20, f20
csrrs x17, fflags, x0
fcvt.s.lu f17, x17, dyn
csrrs x20, fflags, x0
fence.i
mul x17, x17, x17
fmaxm.d f14, f16, f20
csrrs x13, fflags, x0
fsgnjx.d f19, f15, f20
csrrs x15, fflags, x0
slt x20, x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f18, f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f13, f15, f17, f13, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x19, x14, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x14
csrrsi x19, instret, 23
mul x20, x20, x14
c.addw x14, x14
c.sub x14, x15
csrrsi x13, fcsr, 26
rem x18, x13, x20
fence.i
c.addiw x14, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x17, f17, rdn
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
fmv.x.d x17, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x16
fmadd.s f18, f20, f20, f17, rmm
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
andi x20, x13, 155
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rmm
csrrs x20, fflags, x0
fcvt.d.l f17, x19, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x19, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 19
slti x16, x19, 176
fcvt.d.wu f18, x15
csrrs x14, fflags, x0
flt.s x17, f19, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, -19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x11, 2415919060
flw f17, 6(x11)
csrrs x18, fflags, x0
fence.i
flt.s x20, f15, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x19
fence.i
li x13, 7576735657299091082
csrrc x20, time, x13
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x13, x13
li x9, 2415919064
lb x14, 14(x9)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x14
fli.d f13, 256.0
csrrs x16, fflags, x0
fli.d f18, 8.0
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