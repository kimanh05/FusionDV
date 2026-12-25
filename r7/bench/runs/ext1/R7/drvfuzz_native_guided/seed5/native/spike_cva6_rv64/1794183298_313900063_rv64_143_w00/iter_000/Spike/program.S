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
li x13, 0xb7bc754f99544bce
li x14, 0x23f02c800cd7f4a9
li x15, 0xa70392549032fbbf
li x16, 0x3b6e76473e88dd13
li x17, 0xb5df4c54ba3f9074
li x18, 0x87f602ffbfd0ace7
li x19, 0x80270fa78c1c06e0
li x20, 0x5f890f9be3f16b81
li x8, 0x99107ddf17969f11
fmv.d.x f13, x8
li x8, 0x194ffab1b86d9714
fmv.d.x f14, x8
li x8, 0x6fcd974129b78ce9
fmv.d.x f15, x8
li x8, 0x4d11d5799de4358b
fmv.d.x f16, x8
li x8, 0x6251a31cda93ded5
fmv.d.x f17, x8
li x8, 0x64cfe7219411ca6b
fmv.d.x f18, x8
li x8, 0xf8ebda7df844b5e7
fmv.d.x f19, x8
li x8, 0x229f196de2d179c5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7c171342a9080117
sd x10, 0(x9)
li x10, 0x4464f3d761660b31
sd x10, 8(x9)
li x10, 0xe9fa5ddbbf107769
sd x10, 16(x9)
li x10, 0xaa01ea60d61ffa9e
sd x10, 24(x9)
li x10, 0xce7ae380c261a86c
sd x10, 32(x9)
li x10, 0x43bf4a2dc3ac9230
sd x10, 40(x9)
li x10, 0x58546476e67e7fd2
sd x10, 48(x9)
li x10, 0x74ef4302e181c6c2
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
fcvt.w.s x19, f19, rtz
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, dyn
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1793056763 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fle.d x20, f20, f14
csrrs x13, fflags, x0
li x9, 2415919060
lw x18, 14(x9)
fnmsub.s f20, f14, f18, f16, dyn
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x13
addiw x20, x13, -483
divw x15, x14, x19
sllw x14, x16, x20
sub x15, x16, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, dyn
csrrs x15, fflags, x0
fminm.s f13, f18, f14
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x15, f18, f14
csrrs x17, fflags, x0
c.nop
li x10, 2415919062
sh x13, 10(x10)
mulw x17, x15, x18
fcvt.wu.d x14, f13, rne
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3042372604 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4149139260 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.s f14, f18, f18, rne
csrrs x19, fflags, x0
fcvt.lu.s x14, f15, rtz
csrrs x16, fflags, x0
c.srai x15, 45
remu x15, x20, x20
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
fdiv.d f13, f19, f14, dyn
csrrs x20, fflags, x0
fence.i
li x9, 2415919036
fsd f14, 6(x9)
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x13, x17, 702
fclass.d x19, f18
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8955102518504920208 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -5566157175064395704 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x11, 2415919037
lbu x20, 5(x11)
fmsub.d f18, f16, f13, f17, dyn
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x18
c.mv x17, x16
fleq.d x18, f18, f16
csrrs x14, fflags, x0
fence.i
c.addi x16, 3
fence.i
fence.i
divuw x17, x19, x15
csrrwi x14, time, 30
fclass.s x18, f13
csrrs x19, fflags, x0
fadd.d f17, f20, f20, rdn
csrrs x13, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x14
c.li x13, -17
li x16, 0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x18, frm, x16
sltiu x15, x15, -1073
addw x13, x14, x13
csrrci x15, dscratch1, 22
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsub.s f17, f17, f17, rtz
csrrs x20, fflags, x0
li x19, -6249341434884092461
csrrc x16, mtval, x19
fsgnjx.d f15, f14, f18
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addw x14, x14, x16
li x8, 2415919049
lbu x19, 5(x8)
mulhsu x16, x19, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f19, f15, f15
csrrs x17, fflags, x0
fcvt.s.w f20, x18, dyn
csrrs x20, fflags, x0
c.lui x14, 0xffff2
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x20, fflags, x0
li x9, 2415919052
sh x14, 6(x9)
c.lui x19, 0x2
fnmsub.s f17, f17, f13, f16, dyn
csrrs x17, fflags, x0
mul x14, x13, x19
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x17, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x15, 0xfffe6
fmul.s f13, f13, f14, dyn
csrrs x17, fflags, x0
flt.d x20, f14, f14
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
fmv.x.d x14, f18
csrrs x20, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 2
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x17, x18
li x2, 2415919068
c.swsp x16, 4(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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