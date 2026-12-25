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
li x13, 0xf92f0aee92df69e
li x14, 0xec0bd8e500221f74
li x15, 0x4bb4237a5585937a
li x16, 0x179f726cbf7ee012
li x17, 0xeb6728547c03c023
li x18, 0xdfe39b72f4eb8e96
li x19, 0xac3b47c293285abe
li x20, 0x1b7becce9170558c
li x8, 0xd17f0d58127f40c0
fmv.d.x f13, x8
li x8, 0x48bdf3cbb0be94bb
fmv.d.x f14, x8
li x8, 0xdd89ea357b3a9222
fmv.d.x f15, x8
li x8, 0x126e763b53284501
fmv.d.x f16, x8
li x8, 0xad2bda575524117d
fmv.d.x f17, x8
li x8, 0xe822fdad4d8b7832
fmv.d.x f18, x8
li x8, 0xdb2f3706d3ea3707
fmv.d.x f19, x8
li x8, 0x186e715cab54b44
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcdf3afd3284d8b4
sd x10, 0(x9)
li x10, 0xb4098896832ecc6a
sd x10, 8(x9)
li x10, 0x85ccc726c58e0da7
sd x10, 16(x9)
li x10, 0x8155e21f5a427aff
sd x10, 24(x9)
li x10, 0x2f72cff323fcc63b
sd x10, 32(x9)
li x10, 0xf18ab4f92df8c9c9
sd x10, 40(x9)
li x10, 0x2cd405a44546fbaf
sd x10, 48(x9)
li x10, 0x9527c3cbd926fe45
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
srliw x17, x16, 16
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x16, x14
fcvt.d.wu f18, x16
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, dyn
csrrs x18, fflags, x0
fcvt.d.w f15, x19
csrrs x19, fflags, x0
fmsub.s f16, f18, f14, f17, dyn
csrrs x14, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
li x11, 2415919032
c.sw x14, 12(x11)
lui x17, 188416
fminm.d f20, f13, f14
csrrs x17, fflags, x0
rem x15, x17, x16
li x2, 2415919037
c.lwsp x19, 4(sp)
fence.i
remu x14, x14, x19
fence.i
li x9, 2415919070
ld x16, 1(x9)
li x12, 2415919069
lb x18, 16(x12)
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltiu x15, x17, 1695
fleq.s x13, f16, f17
csrrs x13, fflags, x0
li x10, 2415919047
c.lw x14, 12(x10)
c.lui x17, 0xfffe9
c.or x13, x15
c.add x13, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x9)
fence.i
fleq.d x16, f14, f13
csrrs x17, fflags, x0
fcvt.s.l f16, x16, rmm
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x18
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x14, 2013
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x16, x20, 22
fence.i
mulh x13, x19, x17
csrrci x17, mcause, 2
div x17, x13, x20
fcvtmod.w.d x14, f19, rtz
csrrs x20, fflags, x0
fcvt.s.d f15, f20, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
add x18, x18, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
fcvt.d.lu f15, x16, rup
csrrs x13, fflags, x0
c.nop
li x15, 7587346935366962029
csrrw x19, mtval, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrci x15, mscratch, 14
c.add x16, x19
fsub.d f13, f14, f19, rmm
csrrs x13, fflags, x0
divw x14, x13, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x16, x17
fleq.s x15, f15, f20
csrrs x14, fflags, x0
c.addi x13, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x14, 413696
li x12, 2415919039
lbu x20, 6(x12)
li x2, 2415919071
c.ldsp x16, 16(sp)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x20, x13, x17
fcvt.s.wu f19, x13, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
mulhu x19, x13, x14
fli.s f13, 32768.0
csrrs x16, fflags, x0
fsqrt.s f19, f14, dyn
csrrs x18, fflags, x0
fleq.d x14, f14, f13
csrrs x19, fflags, x0
fence.i
fcvt.l.s x15, f15, rtz
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 4(x8)
c.or x14, x14
fsgnjn.s f17, f13, f18
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f14, f17, f16
csrrs x14, fflags, x0
fle.s x16, f17, f14
csrrs x15, fflags, x0
li x14, -6323223416989383589
csrrc x14, mscratch, x14
fleq.s x15, f14, f16
csrrs x16, fflags, x0
fence.i
li x12, 2415919033
fsd f17, 4(x12)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
ori x14, x17, 1415
addiw x13, x18, -96
divuw x19, x14, x18
c.srai x15, 61
fround.d f17, f14, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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