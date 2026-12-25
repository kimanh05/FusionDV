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
li x13, 0xd29b4d985bdb0f06
li x14, 0xf5d5418e87b01719
li x15, 0x60761525689b4b11
li x16, 0x71eef5c9f01f9e9d
li x17, 0xd5d1f490faa4e66e
li x18, 0x5d5c9b2542a138f
li x19, 0x987f3b198733ce28
li x20, 0xc028fadff6cbc0b3
li x8, 0x4171edb82997b695
fmv.d.x f13, x8
li x8, 0xb0fb9ebde46358a2
fmv.d.x f14, x8
li x8, 0xd7bbc8bffa82f5ae
fmv.d.x f15, x8
li x8, 0x465446affba2cf18
fmv.d.x f16, x8
li x8, 0x7123b8c65331e9a1
fmv.d.x f17, x8
li x8, 0xf6b0c3fbdb8fe788
fmv.d.x f18, x8
li x8, 0x70298e9a55f27d36
fmv.d.x f19, x8
li x8, 0xc0a66e42df6725f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8f7737c624b1748a
sd x10, 0(x9)
li x10, 0x348dc3e609799fb0
sd x10, 8(x9)
li x10, 0xe6fc72c532afaf2f
sd x10, 16(x9)
li x10, 0x5b7a7d95fb03c6c3
sd x10, 24(x9)
li x10, 0x647bb513ec78d7e9
sd x10, 32(x9)
li x10, 0xfe8752d30f3309d7
sd x10, 40(x9)
li x10, 0xbddf5a3b502a06c0
sd x10, 48(x9)
li x10, 0xcd10969976459f29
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
fsgnjn.d f17, f18, f17
csrrs x20, fflags, x0
fence.i
li x19, 1140896072
csrrc x19, dcsr, x19
c.srli x13, 54
fence.i
fsqrt.d f13, f17, rmm
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
or x19, x15, x15
c.ebreak
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
fcvt.lu.d x14, f16, rtz
csrrs x16, fflags, x0
fence.i
remu x18, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.s x13, f14, dyn
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x14, 933
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919043
lhu x13, 15(x10)
li x20, 6553856260515947172
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x16, fflags, x0
fsgnjx.s f14, f17, f17
csrrs x17, fflags, x0
csrrci x15, fcsr, 27
fence.i
fmin.d f17, f20, f13
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x17, 190
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x16
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 13(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f18, f13, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 755709837 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3706922335 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2415919059
lwu x13, 4(x8)
mulh x13, x16, x18
fminm.d f19, f15, f14
csrrs x18, fflags, x0
fmaxm.s f13, f20, f13
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x18, 1960
mulh x20, x13, x16
fmul.s f15, f20, f13, rtz
csrrs x16, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x15, fflags, x0
mul x20, x17, x16
remuw x17, x20, x19
sll x20, x19, x13
fsgnj.s f18, f13, f20
csrrs x18, fflags, x0
fltq.d x20, f13, f13
csrrs x14, fflags, x0
li x8, 2415919053
lh x14, 16(x8)
fcvt.lu.s x14, f17, dyn
csrrs x19, fflags, x0
mulhu x13, x14, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x20, fflags, x0
c.addi x14, -4
li x12, 2415919066
c.sd x15, 16(x12)
srlw x19, x16, x14
fsgnjn.s f13, f19, f15
csrrs x14, fflags, x0
sltu x15, x20, x14
c.subw x15, x13
fence.i
slti x20, x16, -729
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x20, f14, f19
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x15, x15, x15
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x18, x15
feq.s x18, f19, f20
csrrs x17, fflags, x0
fence.i
li x18, 16
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrc x19, mcause, x18
fence.i
fcvt.s.wu f20, x18, rne
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f19, min
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 4(x12)
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 22
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fsub.d f20, f16, f16, dyn
csrrs x16, fflags, x0
li x14, 3013334955837208132
csrrw x20, mtval2, x14
fmaxm.d f20, f19, f15
csrrs x15, fflags, x0
li x8, 2415919068
sb x17, 13(x8)
li x2, 2415919046
c.sdsp x20, 0(sp)
li x2, 2415919048
c.ldsp x20, 8(sp)
fmadd.d f13, f15, f15, f15, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f17, f13, f18
csrrs x19, fflags, x0
fnmadd.d f19, f20, f19, f16, rmm
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 8(x8)
fence.i
fmaxm.d f19, f19, f19
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x19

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