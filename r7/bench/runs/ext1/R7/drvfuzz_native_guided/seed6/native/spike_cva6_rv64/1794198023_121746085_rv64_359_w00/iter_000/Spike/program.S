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
li x13, 0x7c9efe063153dc8
li x14, 0xca7bb8922fb33f72
li x15, 0x7917fc9793d33a14
li x16, 0xeb3316d7dafba651
li x17, 0x2b3a44cfce8438de
li x18, 0xca89889661075aa5
li x19, 0x6da2ab01959374d1
li x20, 0x6b460935503a87d5
li x8, 0x30cf486ed043d62a
fmv.d.x f13, x8
li x8, 0xac5c8a2a12d04ae3
fmv.d.x f14, x8
li x8, 0x7cfd81dddee29650
fmv.d.x f15, x8
li x8, 0xfec2fe3a2601e201
fmv.d.x f16, x8
li x8, 0xa4edb01ef7c4e28e
fmv.d.x f17, x8
li x8, 0xff366374fda38cc
fmv.d.x f18, x8
li x8, 0x5ad0619eaf6a1171
fmv.d.x f19, x8
li x8, 0xbb0242482d4a7b43
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7b414ab3e79ca5f6
sd x10, 0(x9)
li x10, 0x3c4903e7cd1ab624
sd x10, 8(x9)
li x10, 0x6955fee3165627cb
sd x10, 16(x9)
li x10, 0x58388050e644369b
sd x10, 24(x9)
li x10, 0x253d77ba6932444a
sd x10, 32(x9)
li x10, 0x709327be891f8300
sd x10, 40(x9)
li x10, 0xf4a47e17088c1924
sd x10, 48(x9)
li x10, 0xcc923e1a5e8a32ec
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
fli.s f16, 0.25
csrrs x14, fflags, x0
feq.d x16, f20, f20
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 24
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x2, 2415919037
c.lwsp x16, 16(sp)
divw x14, x18, x17
fsgnj.d f13, f15, f14
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slliw x18, x14, 19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 19
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 1923
c.add x18, x15
fround.s f16, f17, rne
csrrs x18, fflags, x0
c.xor x13, x13
csrrsi x15, fflags, 6
fmax.s f16, f19, f15
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x20, x19
c.addi x15, -30
fence.i
fsub.s f20, f13, f20, rtz
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x15
fence.i
fleq.s x14, f14, f20
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x14, x14
fminm.d f20, f17, f16
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x17, 5
c.sub x14, x14
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 3(x10)
fence.i
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 11(x10)
csrrs x20, fflags, x0
c.srli x13, 47
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x14, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x20, x16
fnmadd.s f18, f20, f16, f14, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4265865074530272883 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 768051124274850786 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x18
fcvt.wu.s x18, f16, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addi x17, x20, 2045
fence.i
mulhsu x19, x15, x17
fclass.d x19, f17
csrrs x13, fflags, x0
divw x18, x19, x16
srai x14, x20, 21
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x16, x13, 722
fadd.s f17, f14, f17, dyn
csrrs x20, fflags, x0
fleq.s x13, f18, f19
csrrs x19, fflags, x0
fmv.d.x f16, x17
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2162500652 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1610703456 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x13, f18, f20
csrrs x16, fflags, x0
slliw x17, x16, 27
mulhu x20, x15, x13
remw x16, x17, x20
fnmadd.s f16, f13, f18, f17, rup
csrrs x20, fflags, x0
fmv.x.d x15, f16
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x14
flt.s x17, f18, f18
csrrs x16, fflags, x0
csrrci x14, mscratch, 29
c.andi x15, 10
fcvt.l.d x17, f18, dyn
csrrs x19, fflags, x0
fcvt.d.lu f18, x16, rtz
csrrs x13, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
c.sub x15, x13
fence.i
li x2, 2415919044
c.ldsp x19, 0(sp)
mulh x17, x13, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 20
fcvt.w.d x16, f20, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x19
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x16, f15, rtz
csrrs x15, fflags, x0
li x10, 2415919042
lhu x13, 3(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f16, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addw x14, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x18, 1453
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x13, x16, x20
feq.s x19, f18, f17
csrrs x16, fflags, x0
fcvt.d.w f20, x20
csrrs x16, fflags, x0
fmv.d.x f14, x15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f15, f17, f19
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x14, x20, 16
c.subw x14, x13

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