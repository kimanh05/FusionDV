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
li x13, 0x3c3fd4e08c564781
li x14, 0x3bfa67516edee5bc
li x15, 0x4e2528ea81b25c1f
li x16, 0x6fee2ba3ebdfa8e7
li x17, 0x34b3a4b7efc11de6
li x18, 0xac0b424ce0b2ddf1
li x19, 0x6d892143369741e0
li x20, 0x1f8eaee2bb802b54
li x8, 0x7b05edbcde027822
fmv.d.x f13, x8
li x8, 0xffe58564cefa9eb8
fmv.d.x f14, x8
li x8, 0x5341816bcce19a84
fmv.d.x f15, x8
li x8, 0x8054395b4a5ce885
fmv.d.x f16, x8
li x8, 0xcc10c21407e9cc0f
fmv.d.x f17, x8
li x8, 0xc4e04f3bb425abda
fmv.d.x f18, x8
li x8, 0xda19b0ecfa363ee2
fmv.d.x f19, x8
li x8, 0xb956a45b6d59ac18
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6f674e40af6e0d0c
sd x10, 0(x9)
li x10, 0x61e85ddcb55e1ecd
sd x10, 8(x9)
li x10, 0x87b5f6f8a22ecbd8
sd x10, 16(x9)
li x10, 0x327fbc076b2409f5
sd x10, 24(x9)
li x10, 0x39271ef338c32407
sd x10, 32(x9)
li x10, 0x13d00773a3b0943a
sd x10, 40(x9)
li x10, 0x61c284991019f8e3
sd x10, 48(x9)
li x10, 0x460d95bb1c350f5e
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.s x20, f20, f20
csrrs x15, fflags, x0
csrrci x20, mscratch, 26
addiw x20, x14, 383
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 9
fcvt.s.wu f19, x16, rdn
csrrs x19, fflags, x0
fleq.d x18, f16, f13
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x20
fence.i
froundnx.d f18, f14, rdn
csrrs x17, fflags, x0
fence.i
fcvt.wu.s x15, f16, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvtmod.w.d x13, f15, rtz
csrrs x16, fflags, x0
fli.d f19, 0.875
csrrs x16, fflags, x0
fle.s x14, f16, f17
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 42
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x14, x16
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, -72
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 14(x11)
csrrs x18, fflags, x0
fence.i
feq.s x17, f20, f13
csrrs x18, fflags, x0
fmin.s f18, f16, f20
csrrs x15, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 13(x12)
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x18, 14
li x2, 2415919041
c.lwsp x15, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, 21
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x2, 2415919034
c.ldsp x14, 8(sp)
srliw x17, x13, 24
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x19, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x20, x18, -1500
slliw x16, x14, 15
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 5(x8)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 2(x12)
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x2, 2415919033
c.swsp x20, 8(sp)
c.addi x20, 9
li x8, 2415919045
lwu x18, 8(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
ori x14, x14, -1878
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x16, f17, f16
csrrs x17, fflags, x0
add x15, x14, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x19
fence.i
fleq.s x15, f19, f13
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
csrrci x19, frm, 30
c.or x13, x13
fadd.d f16, f18, f19, dyn
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, dyn
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x13
fmin.d f14, f20, f20
csrrs x20, fflags, x0
fcvt.s.wu f19, x16, dyn
csrrs x18, fflags, x0
fclass.d x20, f17
csrrs x17, fflags, x0
srli x15, x18, 36
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -31
mul x16, x13, x15
fmin.d f19, f17, f20
csrrs x18, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 6(x9)
fence.i
fsub.s f16, f14, f18, rne
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x19, f20, f20
csrrs x20, fflags, x0
li x10, 2415919049
c.lw x15, 4(x10)
fence.i
fcvt.s.d f16, f15, rup
csrrs x20, fflags, x0
fmul.d f14, f18, f16, dyn
csrrs x20, fflags, x0
fmsub.s f15, f18, f18, f15, dyn
csrrs x13, fflags, x0
divuw x17, x16, x14
sltu x16, x19, x18
divu x19, x18, x19
fmin.s f16, f17, f20
csrrs x19, fflags, x0
fence.i
fsgnjn.s f16, f13, f18
csrrs x14, fflags, x0
fsgnj.s f16, f19, f14
csrrs x18, fflags, x0
srli x13, x14, 36
remu x13, x20, x15
csrrwi x14, fcsr, 30
fsqrt.d f15, f13, rne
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