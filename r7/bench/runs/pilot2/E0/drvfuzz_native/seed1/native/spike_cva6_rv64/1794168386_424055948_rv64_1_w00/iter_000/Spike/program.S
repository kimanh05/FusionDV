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
li x13, 0xc5bd8027e35a470b
li x14, 0x170b062e47f0bcd
li x15, 0xb82e8fbff7ad20eb
li x16, 0xd0a3651ee35a82c6
li x17, 0x5d13450a6ae159bf
li x18, 0x25b4ddaa099efc9c
li x19, 0x92444e52e34d2ea0
li x20, 0x55b2815ac5b7a07b
li x8, 0x8432539c5f9933d6
fmv.d.x f13, x8
li x8, 0xc2d787b3c066f70e
fmv.d.x f14, x8
li x8, 0x363fe413a0188970
fmv.d.x f15, x8
li x8, 0x7968c5a9454d060
fmv.d.x f16, x8
li x8, 0x186e584d1b6d8a92
fmv.d.x f17, x8
li x8, 0x3d5c12f8d5fa4431
fmv.d.x f18, x8
li x8, 0x12ca67ed9640ebe7
fmv.d.x f19, x8
li x8, 0x3f57d8a1281ed60c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa864c47ab8f2d912
sd x10, 0(x9)
li x10, 0xd6595077017ea1a
sd x10, 8(x9)
li x10, 0x333f1bd5dc0c0224
sd x10, 16(x9)
li x10, 0x281e1851ecf4b16f
sd x10, 24(x9)
li x10, 0xb6b3a734c5ba3dad
sd x10, 32(x9)
li x10, 0xc7a5c956064e7cfe
sd x10, 40(x9)
li x10, 0xe2bbe5e4a3dd99e9
sd x10, 48(x9)
li x10, 0x6cc8b68fb409ad2d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -4070980194063206833
csrrc x20, cycle, x13
fcvt.wu.s x15, f18, rne
csrrs x14, fflags, x0
mulh x14, x20, x14
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 4(x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, -1688325643679298683
csrrw x20, dscratch1, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f16, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.wu f17, x17
csrrs x13, fflags, x0
fmaxm.d f14, f15, f14
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fmv.x.d x13, f17
csrrs x16, fflags, x0
fcvt.l.d x20, f17, rup
csrrs x14, fflags, x0
li x12, 2415919071
lh x15, 12(x12)
fmadd.s f14, f17, f16, f16, rmm
csrrs x14, fflags, x0
mulhu x17, x13, x19
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 13(x11)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rtz
csrrs x19, fflags, x0
fence w, iorw
li x8, 2415919039
fsd f13, 6(x8)
csrrs x20, fflags, x0
fmaxm.s f18, f18, f20
csrrs x13, fflags, x0
fence.i
c.slli x16, 14
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x15, x14
ori x19, x20, -1579
sll x17, x18, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rmm
csrrs x17, fflags, x0
div x18, x16, x13
li x2, 2415919047
c.lwsp x16, 12(sp)
fmaxm.s f13, f14, f17
csrrs x17, fflags, x0
fcvt.s.wu f16, x16, rtz
csrrs x19, fflags, x0
mulhu x16, x16, x14
fcvt.s.l f19, x18, dyn
csrrs x15, fflags, x0
fcvt.w.d x18, f16, rmm
csrrs x19, fflags, x0
fnmadd.s f18, f18, f18, f14, rdn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, -28
li x2, 2415919034
c.sdsp x20, 0(sp)
fence.i
li x11, 2415919049
fsd f17, 9(x11)
csrrs x14, fflags, x0
divu x16, x17, x14
divuw x19, x15, x18
c.lui x14, 0xe
mulh x15, x13, x13
fcvt.d.l f15, x18, dyn
csrrs x14, fflags, x0
li x10, 2415919058
sh x20, 11(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x13
fence.i
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -1
sraw x17, x20, x13
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 16(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
add x18, x20, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x16, x20, 48
feq.d x16, f18, f18
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 4(x9)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f17, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 7(x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
sltiu x14, x16, 2041
fsqrt.s f17, f18, dyn
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x18, x20
srlw x16, x18, x20
fdiv.d f17, f19, f16, dyn
csrrs x20, fflags, x0
c.add x15, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919043
fld f18, 16(x8)
csrrs x16, fflags, x0
fmaxm.d f14, f18, f18
csrrs x13, fflags, x0
addi x20, x20, -493
fltq.s x17, f15, f20
csrrs x15, fflags, x0
fence.i
addi x15, x17, -633
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 6(x11)
csrrs x13, fflags, x0
divuw x18, x13, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x17
csrrsi x14, fcsr, 17
fdiv.s f15, f14, f20, rne
csrrs x17, fflags, x0
fmv.d.x f16, x15
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x14
froundnx.s f16, f13, rne
csrrs x14, fflags, x0
flt.s x20, f17, f17
csrrs x14, fflags, x0
li x11, 2415919045
ld x19, 13(x11)
csrrwi x13, dscratch0, 11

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