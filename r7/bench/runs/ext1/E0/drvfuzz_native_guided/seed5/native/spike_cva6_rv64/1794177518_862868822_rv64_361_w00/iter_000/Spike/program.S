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
li x13, 0xd204a13b78485ea1
li x14, 0xe5dc3480db97202a
li x15, 0xe750ac991fd03f71
li x16, 0x6982cd53f18075fa
li x17, 0x6f55222025ef8c5
li x18, 0xef38e18ef6c4f5ab
li x19, 0xdf795cf903bc7c41
li x20, 0x156fc3ca2180e11d
li x8, 0x710c999ff01b986c
fmv.d.x f13, x8
li x8, 0x7ec2201838a69da9
fmv.d.x f14, x8
li x8, 0x2a3f364ab2256b2a
fmv.d.x f15, x8
li x8, 0x17288b2089561be8
fmv.d.x f16, x8
li x8, 0x78e7aaccc7ee6a7f
fmv.d.x f17, x8
li x8, 0x3d19ebb6873aaa0f
fmv.d.x f18, x8
li x8, 0xc9d9b81d2e199459
fmv.d.x f19, x8
li x8, 0xa11bcf3f714316d2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb92061ee168816ea
sd x10, 0(x9)
li x10, 0x64d273f8ed02c074
sd x10, 8(x9)
li x10, 0xc91243d3960d1d76
sd x10, 16(x9)
li x10, 0xfefa9879c022b0cf
sd x10, 24(x9)
li x10, 0xd053f087de14d7d4
sd x10, 32(x9)
li x10, 0x205a39125283c757
sd x10, 40(x9)
li x10, 0x3e52a3d4d9b1d5fd
sd x10, 48(x9)
li x10, 0xf5423e35c1982be8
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
fsgnjx.s f20, f16, f14
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, dyn
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x14
li x11, 2415919057
c.sw x13, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addiw x15, x13, 1153
li x2, 2415919056
c.ldsp x20, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.add x13, x15
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x15
and x14, x18, x18
fcvt.s.lu f20, x18, dyn
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 14(x8)
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x8)
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f20, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919045
c.ldsp x16, 8(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x16
mulw x20, x13, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, -28
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x8)
li x9, 2415919046
flw f16, 0(x9)
csrrs x13, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fleq.d x15, f20, f19
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 21
mul x15, x13, x17
remuw x15, x17, x20
fmin.s f18, f17, f14
csrrs x18, fflags, x0
mul x17, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.s.wu f19, x15, dyn
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
addi x13, x17, 77
fmaxm.d f16, f14, f13
csrrs x19, fflags, x0
fsub.d f16, f15, f18, dyn
csrrs x18, fflags, x0
divu x13, x14, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rmm
csrrs x15, fflags, x0
fmv.x.d x16, f13
csrrs x18, fflags, x0
fence.i
fclass.d x16, f18
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 45
c.addi x17, 6
fsqrt.d f14, f20, rtz
csrrs x14, fflags, x0
fli.s f15, 0x1.0p-16
csrrs x16, fflags, x0
fcvt.lu.d x13, f15, rmm
csrrs x13, fflags, x0
remu x14, x15, x18
fclass.d x16, f15
csrrs x20, fflags, x0
li x19, 1074275412
csrrw x20, dcsr, x19
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 1(x9)
fcvt.d.s f16, f18
csrrs x18, fflags, x0
fmax.s f15, f15, f20
csrrs x19, fflags, x0
fdiv.s f14, f15, f13, rup
csrrs x13, fflags, x0
li x12, 2415919034
fld f18, 9(x12)
csrrs x17, fflags, x0
fadd.d f16, f19, f17, rne
csrrs x14, fflags, x0
fmaxm.s f19, f13, f15
csrrs x14, fflags, x0
c.mv x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x18, fflags, x0
c.subw x15, x13
fence.i
fround.s f18, f16, dyn
csrrs x18, fflags, x0
li x2, 2415919055
c.lwsp x20, 0(sp)
rem x15, x18, x16
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x16, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x13, -824
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 14(x11)
froundnx.s f15, f15, rmm
csrrs x17, fflags, x0
li x9, 2415919032
sd x19, 2(x9)
fence.i
c.addiw x20, -8
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rtz
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x20, x16
mulh x17, x16, x16
fcvt.d.l f16, x14, rtz
csrrs x16, fflags, x0
fnmadd.d f15, f15, f13, f14, dyn
csrrs x14, fflags, x0
mulh x15, x17, x15
li x17, -8984803670801539926
csrrs x20, mtval, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x15, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x13, x20, x20
remw x14, x16, x14
c.xor x15, x13
fclass.s x13, f18
csrrs x18, fflags, x0
fmv.x.d x14, f20
csrrs x16, fflags, x0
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