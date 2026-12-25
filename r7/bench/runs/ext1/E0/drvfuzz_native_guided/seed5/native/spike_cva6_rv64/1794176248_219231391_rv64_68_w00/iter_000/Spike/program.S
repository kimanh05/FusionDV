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
li x13, 0xa1afa12433df366
li x14, 0x8752c26b43d3cd3d
li x15, 0x3392288a84893cf6
li x16, 0x99a443c46ae2955b
li x17, 0x8b4ee4e9124ec616
li x18, 0xe049a404614db506
li x19, 0xa336356f0dd18818
li x20, 0xde643744c63be7a9
li x8, 0x7a3d37b8af8990c3
fmv.d.x f13, x8
li x8, 0x4d5d857e88861782
fmv.d.x f14, x8
li x8, 0xac7866d385611d08
fmv.d.x f15, x8
li x8, 0x848a7a039899eb2e
fmv.d.x f16, x8
li x8, 0x4a38dc99082b18b2
fmv.d.x f17, x8
li x8, 0x342b0fd26a5de839
fmv.d.x f18, x8
li x8, 0xff9a7ff8b1629acd
fmv.d.x f19, x8
li x8, 0xde20c1f693c60c51
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15e55414549f8ef0
sd x10, 0(x9)
li x10, 0x2e2549b809de8b0e
sd x10, 8(x9)
li x10, 0xd3eca307dd617e2a
sd x10, 16(x9)
li x10, 0x16c80ae0ba9e56bf
sd x10, 24(x9)
li x10, 0xd5777e68c5e1778d
sd x10, 32(x9)
li x10, 0x2b0416a09d2e23a4
sd x10, 40(x9)
li x10, 0xa4a4c53947c2730f
sd x10, 48(x9)
li x10, 0xf58580ee12045ef3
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
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x18
fence.i
fcvt.lu.s x17, f14, dyn
csrrs x15, fflags, x0
fcvt.s.l f14, x16, rtz
csrrs x15, fflags, x0
fmin.s f20, f13, f20
csrrs x13, fflags, x0
fcvt.l.d x16, f13, rtz
csrrs x13, fflags, x0
c.addi16sp sp, 16
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rmm
csrrs x19, fflags, x0
sub x15, x17, x13
mulhu x20, x16, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rmm
csrrs x19, fflags, x0
li x16, -6880287147726068285
csrrs x18, cycle, x16
fsub.s f16, f17, f17, dyn
csrrs x16, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 13(x8)
and x20, x16, x18
feq.s x19, f20, f15
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 16(x11)
csrrs x13, fflags, x0
fcvt.wu.s x13, f17, dyn
csrrs x15, fflags, x0
fsgnjx.s f20, f20, f18
csrrs x16, fflags, x0
fsgnjn.s f17, f18, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f19, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.add x16, x17
fmin.s f19, f18, f20
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x19, x18
li x16, 25
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrw x17, fflags, x16
li x10, 2415919055
lb x15, 3(x10)
sub x18, x13, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rtz
csrrs x18, fflags, x0
fence.i
csrrwi x20, mtval, 14
fence.i
slt x15, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2334942638 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3705611984 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -5996052819032278077 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.s x16, f15
csrrs x19, fflags, x0
li x2, 2415919039
c.ldsp x16, 0(sp)
c.addw x13, x15
divuw x16, x16, x15
fround.s f17, f17, dyn
csrrs x20, fflags, x0
li x11, 2415919039
fld f17, 8(x11)
csrrs x15, fflags, x0
fsgnjx.d f18, f16, f18
csrrs x18, fflags, x0
fence.i
c.subw x13, x13
fmv.x.w x15, f13
csrrs x14, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x14, x13, 63
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x16, x15, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x14
fleq.s x14, f17, f19
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x14, x16
fsub.d f20, f20, f17, rtz
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x18, x14, 1740
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rtz
csrrs x13, fflags, x0
li x20, -6104602850344001268
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x17, mscratch, x20
c.add x14, x17
fcvt.s.w f17, x20, rtz
csrrs x13, fflags, x0
fcvt.d.w f15, x18
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x14, x20, -1377
c.li x15, 30
li x2, 2415919036
c.swsp x13, 8(sp)
li x11, 2415919047
fsw f14, 9(x11)
csrrs x13, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1631848163828317725 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4013078969091164144 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x14
remw x16, x20, x19
remw x17, x20, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 4
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x14
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 12(x8)
c.nop
li x9, 2415919038
ld x16, 4(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x20, x15, x13
li x9, 2415919063
sd x13, 11(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x15
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 7
csrrsi x18, time, 30
divu x15, x18, x13
fence.i
fltq.d x16, f19, f20
csrrs x19, fflags, x0
fcvt.d.w f19, x19
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x17, x19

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