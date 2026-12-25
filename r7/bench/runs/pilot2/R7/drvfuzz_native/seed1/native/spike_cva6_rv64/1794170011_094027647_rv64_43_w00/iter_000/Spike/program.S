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
li x13, 0xd9690cda7f239b3e
li x14, 0x840666fe28308c6e
li x15, 0x92a2a6f86cdaea76
li x16, 0x65d6702f9587b6a5
li x17, 0x5af7d974950ad6fa
li x18, 0x82e879fa3d7b60d9
li x19, 0xd84869a7a7cbb76d
li x20, 0x3b198f9169446135
li x8, 0x313c134c00f6aa9f
fmv.d.x f13, x8
li x8, 0x1c165028f33f43bc
fmv.d.x f14, x8
li x8, 0x7096093b4afb6158
fmv.d.x f15, x8
li x8, 0x6bff49997a17c214
fmv.d.x f16, x8
li x8, 0xe56afc963276520f
fmv.d.x f17, x8
li x8, 0x8ce0842dc6003b48
fmv.d.x f18, x8
li x8, 0xaaf0d888533ccd47
fmv.d.x f19, x8
li x8, 0x58747f4aae79dbe2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x61c3af60f83de30b
sd x10, 0(x9)
li x10, 0xd5490c94c47a7aee
sd x10, 8(x9)
li x10, 0x4405160e3c072465
sd x10, 16(x9)
li x10, 0xafe2bd4c9b010479
sd x10, 24(x9)
li x10, 0x93976b40a12510ee
sd x10, 32(x9)
li x10, 0xe75dd8e425f3a611
sd x10, 40(x9)
li x10, 0x5c6a107dcad0a747
sd x10, 48(x9)
li x10, 0x7750045daa1e294a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x17, x13, 21
li x11, 2415919067
sh x19, 16(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x20, x14
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
slt x13, x17, x16
fence.i
fnmsub.d f15, f20, f16, f16, dyn
csrrs x18, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fdiv.s f19, f17, f14, dyn
csrrs x14, fflags, x0
li x18, -1720098810798853199
csrrw x13, dscratch0, x18
fence.i
fcvt.d.w f14, x19
csrrs x14, fflags, x0
froundnx.d f18, f18, rdn
csrrs x13, fflags, x0
c.addi x18, -24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f16, 0x1.0p-3
csrrs x20, fflags, x0
mul x18, x17, x19
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 13(x10)
li x8, 2415919032
lbu x18, 13(x8)
fence.i
subw x17, x15, x18
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x13
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x18, x19
slliw x19, x18, 16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x19, x16
fnmsub.s f16, f15, f17, f17, dyn
csrrs x18, fflags, x0
li x14, 857535847301416262
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, cycle, x14
fence.i
fcvt.w.d x20, f17, dyn
csrrs x20, fflags, x0
sll x14, x14, x18
fmsub.s f17, f14, f14, f15, dyn
csrrs x18, fflags, x0
remuw x18, x13, x20
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x14
fle.s x15, f14, f19
csrrs x13, fflags, x0
fence orw, io
divu x16, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -7637194375164588523 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x19, x16, x15
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
fmaxm.d f15, f14, f18
csrrs x13, fflags, x0
c.sub x15, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rup
csrrs x20, fflags, x0
fence.i
fcvt.wu.d x14, f18, rdn
csrrs x16, fflags, x0
fmv.x.w x20, f20
csrrs x17, fflags, x0
c.subw x15, x15
li x12, 2415919043
fsw f20, 4(x12)
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x15
fmaxm.d f13, f20, f17
csrrs x17, fflags, x0
fmin.s f19, f17, f19
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x19, fflags, x0
fcvt.lu.s x19, f17, dyn
csrrs x13, fflags, x0
c.lui x16, 0xfffee
fsqrt.d f19, f15, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 5983872261692596007 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.s f20, f20
csrrs x16, fflags, x0
slti x13, x20, 1828
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 10(x11)
csrrs x17, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
subw x16, x17, x20
fmv.d.x f15, x17
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 16(x10)
csrrs x18, fflags, x0
fround.s f18, f14, rtz
csrrs x15, fflags, x0
li x2, 2415919041
c.sdsp x19, 16(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fmax.s f13, f13, f13
csrrs x19, fflags, x0
fmsub.d f13, f17, f16, f16, rdn
csrrs x14, fflags, x0
fcvt.l.s x14, f15, dyn
csrrs x20, fflags, x0
fcvt.w.s x16, f16, rdn
csrrs x19, fflags, x0
mulw x15, x20, x20
li x2, 2415919048
c.ldsp x17, 16(sp)
rem x16, x18, x16
fence.i
and x19, x17, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x13
srli x16, x15, 11
c.nop
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rmm
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x13, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.d f16, f16, f14
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x14, x18
c.xor x15, x13
mulw x14, x18, x19
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 2(x9)
li x14, -9223372036854775804
csrrs x15, mcause, x14
fsqrt.s f16, f13, rup
csrrs x16, fflags, x0
sltu x17, x13, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fnmadd.s f13, f15, f13, f14, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0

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