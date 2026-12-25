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
li x13, 0xe7697cd7b59b1df3
li x14, 0x95bbacaf83c22e71
li x15, 0x9795a81d698bb562
li x16, 0xc761062cd854d3d6
li x17, 0x6d2a52f04d6b0c01
li x18, 0x5b8f1e99f89258ac
li x19, 0xec2ecba1cdf335ea
li x20, 0x90f81e9b7472ea35
li x8, 0x6c26f01de1703529
fmv.d.x f13, x8
li x8, 0xb6e5567f6802f06
fmv.d.x f14, x8
li x8, 0x35b88011005668b9
fmv.d.x f15, x8
li x8, 0xcc9433a8077b4c5e
fmv.d.x f16, x8
li x8, 0x30a54a12bcd2bad1
fmv.d.x f17, x8
li x8, 0xfce35c7e048de79d
fmv.d.x f18, x8
li x8, 0xda39d472afd1b3d4
fmv.d.x f19, x8
li x8, 0xcb5b910701948b5d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4329212e6ce73147
sd x10, 0(x9)
li x10, 0x8c8be7c3ba4b189a
sd x10, 8(x9)
li x10, 0xbe029bb0302f34dd
sd x10, 16(x9)
li x10, 0x6597dff8a0ef2319
sd x10, 24(x9)
li x10, 0x6ca4b526b565aec0
sd x10, 32(x9)
li x10, 0x1ba93301e876da5d
sd x10, 40(x9)
li x10, 0xecc54f8a79be3f1c
sd x10, 48(x9)
li x10, 0x21ae06a495496ec3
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
slti x20, x19, -1135
c.srai x15, 25
mulh x13, x19, x20
fnmsub.s f19, f14, f17, f19, dyn
csrrs x19, fflags, x0
fadd.s f16, f15, f13, rdn
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x14
li x10, 2415919053
lhu x17, 15(x10)
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f20, f13, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f20, f16, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmax.d f16, f18, f18
csrrs x18, fflags, x0
fltq.s x18, f20, f15
csrrs x16, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f17, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x16, f15, f17
csrrs x17, fflags, x0
fcvt.s.d f16, f19, dyn
csrrs x20, fflags, x0
li x8, 2415919066
lwu x17, 2(x8)
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 11(x12)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.srai x15, 42
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
fsgnjn.s f20, f16, f14
csrrs x19, fflags, x0
remw x20, x14, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x19, x18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1479071429 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 28
c.addi x13, 11
li x8, 2415919051
lb x17, 11(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
mul x14, x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 58
csrrci x20, mtval, 26
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 63
fence.i
c.xor x15, x14
remuw x20, x17, x18
c.addi x18, 29
fcvt.l.s x18, f17, rdn
csrrs x16, fflags, x0
remuw x14, x17, x15
li x18, 7193668833212306992
csrrw x17, mtval, x18
fcvt.s.wu f14, x15, dyn
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x18
li x11, 2415919057
sb x16, 7(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f19, x14, dyn
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x19
subw x18, x18, x19
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f15, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x13, fflags, x0
fsgnj.d f20, f19, f18
csrrs x18, fflags, x0
fminm.s f16, f19, f13
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x16, x14, 716
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fclass.d x20, f13
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x16
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x17, -582
fcvt.l.d x14, f15, rmm
csrrs x18, fflags, x0
csrrwi x15, dcsr, 15
sraiw x14, x18, 1
fsgnjn.d f14, f20, f20
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x17, x13, x16
li x13, 5791509525778561894
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x14, time, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f17, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rne
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x19
srliw x14, x20, 14
fence.i
c.add x18, x14
fcvt.lu.s x16, f15, rne
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x14, x13
froundnx.s f20, f14, rup
csrrs x14, fflags, x0
fli.d f19, 256.0
csrrs x19, fflags, x0
li x12, 2415919041
ld x13, 2(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 15
fsgnj.d f17, f13, f19
csrrs x19, fflags, x0
li x10, 2415919039
fsd f18, 1(x10)
csrrs x17, fflags, x0
fminm.d f19, f13, f17
csrrs x18, fflags, x0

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