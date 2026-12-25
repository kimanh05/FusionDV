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
li x13, 0x6899dd33ef0af28
li x14, 0xaf392563191623ed
li x15, 0x2ad6761baf6d2fbe
li x16, 0x43ee9112eb591bdf
li x17, 0x9dec9005c4d9eef7
li x18, 0x30f2b668df374946
li x19, 0xe4af2badf418a616
li x20, 0x412d222b59b8ccc6
li x8, 0xc0e0c0bde78b24d
fmv.d.x f13, x8
li x8, 0xc542dee0b43f82c8
fmv.d.x f14, x8
li x8, 0x5bc15de10dd15130
fmv.d.x f15, x8
li x8, 0x30d081ef2ab60233
fmv.d.x f16, x8
li x8, 0x25e92d2281651878
fmv.d.x f17, x8
li x8, 0xc26edcf7e287a350
fmv.d.x f18, x8
li x8, 0x104d7c3f2ce18b37
fmv.d.x f19, x8
li x8, 0xe4dfac00b0ab4302
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1b0992ebee567e3c
sd x10, 0(x9)
li x10, 0x31ebe59b6b81c550
sd x10, 8(x9)
li x10, 0x6460d816a63a30f0
sd x10, 16(x9)
li x10, 0x38b93bd4b7995c98
sd x10, 24(x9)
li x10, 0xe95ef92ad3415909
sd x10, 32(x9)
li x10, 0xcd575b8b3e99720f
sd x10, 40(x9)
li x10, 0xe0d119a4b90ce0f1
sd x10, 48(x9)
li x10, 0xe4df7ab904a3401f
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
fsgnjx.s f18, f20, f15
csrrs x14, fflags, x0
remuw x18, x20, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x14, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 26
fleq.d x15, f14, f16
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x14, x18
fence.i
li x2, 2415919042
c.ldsp x20, 16(sp)
fleq.s x18, f13, f20
csrrs x15, fflags, x0
sllw x19, x15, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x17, x19
fsqrt.s f20, f16, rne
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x17, fflags, x0
li x8, 2415919072
c.sd x15, 8(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sll x16, x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f20, f14, f17
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rne
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -3960663446901066390 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -1415504691588762239 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f14, f17, f16, f19, dyn
csrrs x15, fflags, x0
c.sub x14, x13
li x16, -2614298029868653470
csrrs x16, dscratch0, x16
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x13, -12
div x16, x18, x17
mul x17, x16, x14
fmadd.s f15, f15, f15, f19, rtz
csrrs x20, fflags, x0
fmv.w.x f15, x14
csrrs x13, fflags, x0
li x12, 2415919050
fld f15, 0(x12)
csrrs x14, fflags, x0
fmul.s f14, f13, f15, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.d x18, f15, rdn
csrrs x19, fflags, x0
li x9, 2415919035
fld f13, 5(x9)
csrrs x16, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 5(x9)
csrrs x14, fflags, x0
fmsub.d f15, f15, f15, f18, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraw x13, x19, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rdn
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, 23
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rtz
csrrs x16, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x15, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, dyn
csrrs x15, fflags, x0
li x2, 2415919046
c.ldsp x16, 16(sp)
flt.s x16, f20, f19
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, -32
fmax.s f20, f18, f15
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x16
li x12, 2415919056
sd x19, 12(x12)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.wu f19, x13
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -25
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x16
fleq.d x13, f16, f19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
rem x15, x13, x14
li x17, 3299441171204429805
csrrw x18, mtval2, x17
c.or x13, x14
li x11, 2415919063
c.lw x15, 8(x11)
fdiv.d f14, f16, f19, rne
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 5(x12)
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x15
srl x20, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f17, f15, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
slt x13, x13, x17
fence.i
fcvt.s.d f17, f14, rtz
csrrs x16, fflags, x0
fminm.s f20, f18, f20
csrrs x15, fflags, x0
c.addiw x15, -25
fmv.x.d x14, f16
csrrs x14, fflags, x0
divuw x20, x13, x20
srl x19, x17, x17
sllw x20, x19, x13
mul x14, x19, x16
fence.i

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