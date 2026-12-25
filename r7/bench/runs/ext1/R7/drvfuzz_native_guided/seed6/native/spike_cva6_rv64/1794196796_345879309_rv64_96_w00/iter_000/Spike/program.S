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
li x13, 0xed4afcd721839dea
li x14, 0xd863c5f3625c4d46
li x15, 0xe8a616d4c091e9a5
li x16, 0x5e8cf19f9872eb2f
li x17, 0x8b5597e3d9b20669
li x18, 0x8c407187151bb27a
li x19, 0x49952c126fc08c2c
li x20, 0x6357e3b8dfcf885e
li x8, 0xcfb050f5de54d846
fmv.d.x f13, x8
li x8, 0xbf3e5e65f0cd6e6
fmv.d.x f14, x8
li x8, 0x21900499667251ab
fmv.d.x f15, x8
li x8, 0xbc6b9c66b7a08f1
fmv.d.x f16, x8
li x8, 0x537b4165ca808076
fmv.d.x f17, x8
li x8, 0xc9ae263b28e85857
fmv.d.x f18, x8
li x8, 0xb1361d1e49e4f90b
fmv.d.x f19, x8
li x8, 0x2a8dbc4df98f57fd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2dcba0b997bf9e37
sd x10, 0(x9)
li x10, 0x6e92849a19ef60d8
sd x10, 8(x9)
li x10, 0x91e2adfbba2c21e9
sd x10, 16(x9)
li x10, 0x6383ce0be45ea844
sd x10, 24(x9)
li x10, 0x6bf419d924ae4ad5
sd x10, 32(x9)
li x10, 0x488db0b820ae0ad0
sd x10, 40(x9)
li x10, 0x38b34c37d881a695
sd x10, 48(x9)
li x10, 0xedcd9bdcd17f78fa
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f14, f18, f16, f19, rmm
csrrs x14, fflags, x0
fence.i
c.addiw x14, 14
sltiu x17, x16, 1032
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x20, x17, 664
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x20
andi x18, x14, -1196
fence.i
fence.i
c.li x19, 0
fence.i
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x15
fmaxm.s f15, f17, f20
csrrs x15, fflags, x0
fence.i
sraiw x17, x18, 1
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x13
li x16, 88
csrrs x19, fcsr, x16
mul x20, x13, x18
fence.i
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 1(x8)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x2, 2415919048
c.swsp x14, 4(sp)
c.mv x19, x17
fcvt.wu.s x17, f18, rne
csrrs x16, fflags, x0
li x12, 2415919037
lw x14, 3(x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x19
remw x18, x13, x16
fcvt.wu.s x16, f18, rdn
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x20, x17, x14
fmax.s f16, f17, f15
csrrs x16, fflags, x0
fcvt.d.wu f15, x15
csrrs x13, fflags, x0
slti x15, x19, 1059
li x11, 2415919061
c.sd x15, 0(x11)
fcvt.s.l f20, x13, rne
csrrs x16, fflags, x0
fcvt.d.s f17, f20
csrrs x20, fflags, x0
flt.d x14, f19, f15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f18, f20, f13
csrrs x15, fflags, x0
divu x17, x15, x14
flt.d x13, f20, f20
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x20, fflags, x0
andi x17, x19, -225
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
mulhu x19, x16, x14
fli.s f16, 4.0
csrrs x14, fflags, x0
div x14, x19, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
c.ebreak
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 6(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -31
fsgnjn.d f18, f13, f18
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x17, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 0(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
srl x14, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srliw x19, x17, 11
fmin.s f13, f14, f20
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rdn
csrrs x15, fflags, x0
c.li x14, 13
fnmsub.s f18, f19, f19, f13, dyn
csrrs x17, fflags, x0
fround.d f19, f14, rdn
csrrs x14, fflags, x0
c.slli x19, 2
fsub.d f14, f16, f15, rdn
csrrs x14, fflags, x0
sra x17, x19, x19
slti x20, x17, 166
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f13, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x19, fflags, x0
remw x14, x13, x17
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fcvt.d.l f16, x14, rne
csrrs x16, fflags, x0
slliw x13, x20, 22
ori x19, x14, -1756
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x13, -868
froundnx.s f19, f15, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3700087474 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 929480809 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f20, f16, dyn
csrrs x15, fflags, x0
li x12, 2415919043
sd x16, 2(x12)
fleq.s x16, f16, f19
csrrs x19, fflags, x0
fclass.d x19, f14
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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