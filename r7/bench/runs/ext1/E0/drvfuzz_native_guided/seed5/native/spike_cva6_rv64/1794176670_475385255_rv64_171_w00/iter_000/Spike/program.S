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
li x13, 0x7fe6860ff3fb67b4
li x14, 0xc44fa5f4c12fadef
li x15, 0xba20d729ca9e9cac
li x16, 0x4fd51f17bd303993
li x17, 0x2068e1395e525332
li x18, 0x1031253952952972
li x19, 0xd95cc46604433b51
li x20, 0x45c88da106ea320c
li x8, 0x80e8e9627bf075cc
fmv.d.x f13, x8
li x8, 0x552b1d04b73e4636
fmv.d.x f14, x8
li x8, 0x3a7130f0c7e8918a
fmv.d.x f15, x8
li x8, 0x5f106a971232a246
fmv.d.x f16, x8
li x8, 0xbaa2c2c6a7d4342e
fmv.d.x f17, x8
li x8, 0x67e35a7108395d79
fmv.d.x f18, x8
li x8, 0x88279f1b3c0d9a1d
fmv.d.x f19, x8
li x8, 0xdb2f10512fa73f60
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x865a807641f344ed
sd x10, 0(x9)
li x10, 0xf574f0e972f2a6fa
sd x10, 8(x9)
li x10, 0x961daa5e68b9e8ab
sd x10, 16(x9)
li x10, 0xd139f47869f83f97
sd x10, 24(x9)
li x10, 0x4a8d7a2597bf3126
sd x10, 32(x9)
li x10, 0x46cc713c4c036842
sd x10, 40(x9)
li x10, 0x27c18f11e3b00447
sd x10, 48(x9)
li x10, 0x45d006475a646f53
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
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 4(x9)
csrrs x14, fflags, x0
c.slli x15, 53
fsgnj.d f19, f20, f13
csrrs x18, fflags, x0
li x9, 2415919056
fld f20, 8(x9)
csrrs x16, fflags, x0
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x15, x20, x14
lui x19, 806912
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x17, x18, x14
csrrsi x14, instret, 12
li x2, 2415919039
c.lwsp x17, 16(sp)
mulw x16, x14, x19
fence.i
xor x20, x14, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x16, x17, x19
slt x18, x13, x16
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x10)
csrrwi x17, time, 10
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x17, x16
li x12, 2415919070
c.ld x13, 16(x12)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x17, x13
fence iorw, iorw
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rmm
csrrs x19, fflags, x0
fcvt.d.s f17, f18
csrrs x13, fflags, x0
fcvt.lu.s x13, f15, rtz
csrrs x17, fflags, x0
fle.d x14, f15, f15
csrrs x16, fflags, x0
fmin.d f13, f16, f14
csrrs x17, fflags, x0
fence.i
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x20
li x2, 2415919053
c.ldsp x19, 16(sp)
fadd.s f20, f20, f20, dyn
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x13, -166
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f20, f17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x16, -213
fmin.s f19, f15, f17
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f15, f15, f13, rdn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x18, f13, dyn
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
c.lui x17, 0x8
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 43
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rdn
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x16, x13
fence.i
rem x19, x15, x15
rem x14, x20, x16
li x2, 2415919060
c.lwsp x20, 0(sp)
c.add x14, x18
c.nop
fmv.x.w x13, f17
csrrs x18, fflags, x0
fsgnjx.s f16, f16, f19
csrrs x15, fflags, x0
froundnx.s f14, f13, rdn
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x15
fcvt.d.lu f17, x17, dyn
csrrs x18, fflags, x0
fsqrt.s f13, f15, dyn
csrrs x15, fflags, x0
li x8, 2415919046
fsd f16, 15(x8)
csrrs x17, fflags, x0
sub x15, x18, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x17, x13, 19
xor x13, x14, x17
csrrci x18, time, 18
fnmsub.s f20, f19, f13, f19, rtz
csrrs x20, fflags, x0
fcvt.s.lu f15, x18, dyn
csrrs x17, fflags, x0
li x9, 2415919044
lhu x18, 10(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.s x14, f19, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x18, f16, f18
csrrs x18, fflags, x0
fence.i
fcvt.l.d x16, f18, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f16, f17, f19
csrrs x14, fflags, x0
csrrci x14, dscratch1, 17
li x8, 2415919061
fsd f13, 12(x8)
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x18, x13
c.addiw x13, -4
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x20, x19
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 10
mulw x15, x20, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
c.srai x14, 55
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x18, x15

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