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
li x13, 0x7d298e38a379a7ab
li x14, 0x9d3c6a5634df0485
li x15, 0x362c7716941b8887
li x16, 0xf4da66dc9f102704
li x17, 0x36dff103c0712f6
li x18, 0x208cc2b1a6998221
li x19, 0x55cf3dbd086d0b50
li x20, 0x7b5e507ca60926d9
li x8, 0x919a30ba4c0acc35
fmv.d.x f13, x8
li x8, 0x675fd7f206ed67f
fmv.d.x f14, x8
li x8, 0xa09a01cb5aa5491a
fmv.d.x f15, x8
li x8, 0x142ff617d3daa5a9
fmv.d.x f16, x8
li x8, 0x4952051519942ee7
fmv.d.x f17, x8
li x8, 0x10b755d0670bae85
fmv.d.x f18, x8
li x8, 0x175174094bd80869
fmv.d.x f19, x8
li x8, 0xaac9a55b137fc63d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc4a62f8b05be6c1f
sd x10, 0(x9)
li x10, 0x678aa9274628a616
sd x10, 8(x9)
li x10, 0x94fc06301dc75c8c
sd x10, 16(x9)
li x10, 0xee1509abc272ea7
sd x10, 24(x9)
li x10, 0x48ff1a40f4beffe8
sd x10, 32(x9)
li x10, 0xe6292eee96604538
sd x10, 40(x9)
li x10, 0xe848bfd5d30d9034
sd x10, 48(x9)
li x10, 0x5e6c316fbe826ac4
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
li x8, 2415919064
sd x16, 13(x8)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x18, x15
rem x20, x15, x20
fcvt.d.l f16, x19, rtz
csrrs x19, fflags, x0
fmsub.s f13, f18, f18, f20, rne
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x17
c.addi16sp sp, 16
li x2, 2415919053
c.swsp x20, 8(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x13
fnmsub.s f18, f17, f19, f17, dyn
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x17
fence.i
fence.i
c.li x13, 8
fcvt.w.s x19, f19, rne
csrrs x17, fflags, x0
sraiw x15, x17, 19
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi x16, -1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919072
sh x17, 3(x10)
froundnx.d f17, f17, rtz
csrrs x16, fflags, x0
froundnx.d f15, f20, rdn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x17, x19, x14
fnmsub.s f17, f17, f16, f16, rdn
csrrs x16, fflags, x0
fleq.d x18, f17, f14
csrrs x18, fflags, x0
divuw x17, x17, x15
li x2, 2415919056
c.ldsp x19, 8(sp)
fmv.x.w x17, f15
csrrs x16, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 1(x9)
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, -25
fcvt.w.s x18, f20, dyn
csrrs x18, fflags, x0
li x9, 2415919061
c.lw x15, 16(x9)
c.subw x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, rdn
csrrs x16, fflags, x0
divw x19, x15, x20
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4669208779806736492 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4545424411956252415 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f19, f17, f17, f17, rdn
csrrs x19, fflags, x0
fcvt.d.wu f15, x13
csrrs x20, fflags, x0
fence.tso
li x13, -2153763392058690180
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval, x13
fmadd.d f14, f13, f17, f19, rmm
csrrs x20, fflags, x0
and x18, x15, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x19, rtz
csrrs x19, fflags, x0
li x2, 2415919043
c.lwsp x17, 4(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x15, x16, x20
fence.i
fmaxm.s f17, f18, f15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f16, f16, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x17, x18, x16
sub x16, x15, x20
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x13
c.andi x14, -23
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 25
csrrwi x16, dscratch0, 10
fence.i
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 5(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 29
fminm.d f14, f13, f17
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addw x17, x20, x18
c.sub x14, x13
fence.i
fmaxm.d f16, f18, f14
csrrs x16, fflags, x0
fsqrt.d f18, f17, dyn
csrrs x20, fflags, x0
fence.i
fsgnj.s f16, f14, f19
csrrs x18, fflags, x0
sra x16, x20, x14
fence.i
c.addiw x17, -1
flt.d x16, f20, f20
csrrs x18, fflags, x0
and x18, x15, x16
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 6(x8)
fltq.d x20, f14, f20
csrrs x17, fflags, x0
fsgnjn.d f14, f19, f13
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 7(x11)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x17, fflags, x0
fleq.s x20, f19, f20
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x19, x20
c.srai x13, 20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x20, x15, x13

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