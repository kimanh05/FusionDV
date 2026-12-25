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
li x13, 0xd925b4058ad23187
li x14, 0xcd36e9752571646a
li x15, 0xd21e56ed1cd13529
li x16, 0x9c80e574ab17afb1
li x17, 0x5f73a42fd151e42
li x18, 0xbed4610731e8f1bc
li x19, 0xed73cf2ce200941a
li x20, 0x744a2e6239223226
li x8, 0x89a7f85347aef27c
fmv.d.x f13, x8
li x8, 0x3e0b19ff727070b0
fmv.d.x f14, x8
li x8, 0x411a441799bc2530
fmv.d.x f15, x8
li x8, 0x2ba1615f3ad0b3c2
fmv.d.x f16, x8
li x8, 0x55722f192199b4e4
fmv.d.x f17, x8
li x8, 0xa6ac43bc75881810
fmv.d.x f18, x8
li x8, 0x1f56ed9139d2b27e
fmv.d.x f19, x8
li x8, 0x392cd0e4b61b59df
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x370242857a4ea1b5
sd x10, 0(x9)
li x10, 0xfaf5c422141668ed
sd x10, 8(x9)
li x10, 0xc30814809b1df2ac
sd x10, 16(x9)
li x10, 0x99b6e45f3dc6d9cf
sd x10, 24(x9)
li x10, 0xcbc88f0619b8d306
sd x10, 32(x9)
li x10, 0x5c0e20f6ed58bbd0
sd x10, 40(x9)
li x10, 0xda6036b194768d31
sd x10, 48(x9)
li x10, 0xe6544cd21426de86
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919046
c.sd x15, 0(x12)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 37
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919039
c.sdsp x16, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x16, x15, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x15, x14
c.addi x15, -1
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x17, x13, 2036
fmv.d.x f20, x16
csrrs x17, fflags, x0
sltiu x16, x17, -27
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 3(x9)
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.d x19, f14, f20
csrrs x20, fflags, x0
mulhu x13, x14, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x14
fsqrt.d f17, f15, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f17, f13, rup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x16, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 781083171 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4171192198 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x16, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f18, f17, f14, rup
csrrs x20, fflags, x0
c.and x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
sltu x14, x16, x20
fcvt.lu.d x13, f19, rup
csrrs x13, fflags, x0
fli.s f16, 0x1.0p-4
csrrs x19, fflags, x0
fmaxm.s f13, f14, f19
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6765387666581494393 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
c.li x15, 23
froundnx.d f18, f15, dyn
csrrs x20, fflags, x0
rem x19, x16, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x14, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
c.ebreak
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x18
fcvt.s.lu f18, x14, rup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f18, f14, f20, f14, rup
csrrs x18, fflags, x0
or x15, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x20, x15
fclass.d x14, f13
csrrs x16, fflags, x0
fleq.s x18, f14, f15
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x20, x15, -1018
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 59
remu x18, x19, x20
csrrsi x14, mcause, 23
fmin.s f15, f16, f16
csrrs x20, fflags, x0
fmaxm.s f14, f20, f13
csrrs x16, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 19
fsgnjx.d f13, f13, f16
csrrs x15, fflags, x0
fmul.d f17, f20, f14, rmm
csrrs x15, fflags, x0
c.lui x15, 0x10
fmul.s f17, f15, f19, rup
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x14, -1435
subw x17, x16, x14
fadd.s f17, f16, f14, rdn
csrrs x13, fflags, x0
csrrwi x16, cycle, 3
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x16, 1569
fence.i
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 7(x10)
fcvtmod.w.d x15, f13, rtz
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fclass.d x16, f17
csrrs x20, fflags, x0
mulhsu x17, x18, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fcvt.d.lu f17, x19, dyn
csrrs x15, fflags, x0
csrrsi x15, frm, 2
fli.s f14, 0x1.0p-15
csrrs x20, fflags, x0
slt x13, x15, x19
fclass.s x16, f16
csrrs x15, fflags, x0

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