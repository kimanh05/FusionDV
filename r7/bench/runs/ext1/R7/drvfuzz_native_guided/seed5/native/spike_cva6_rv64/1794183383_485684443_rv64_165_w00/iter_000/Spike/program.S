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
li x13, 0xf2fb3aaaeaa2acdc
li x14, 0x5b95bba8d5d46e16
li x15, 0xc7002f1595c68d89
li x16, 0xac4e592be344e5ea
li x17, 0x967edb8d363147c1
li x18, 0xea123d5b04fea8dc
li x19, 0x678cc090bf3d7709
li x20, 0xf128c0ba5f4a4266
li x8, 0x143fdfc70882b52e
fmv.d.x f13, x8
li x8, 0x2244cb3477ecd3a8
fmv.d.x f14, x8
li x8, 0x7fc615432824100d
fmv.d.x f15, x8
li x8, 0xc33234ec47a76a4f
fmv.d.x f16, x8
li x8, 0x52ce081291ab399c
fmv.d.x f17, x8
li x8, 0x2837d1646a185498
fmv.d.x f18, x8
li x8, 0x611b435827efd2ec
fmv.d.x f19, x8
li x8, 0x3136ef72280d9283
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4ef8050a59c86ddf
sd x10, 0(x9)
li x10, 0x74cbea4c0922363d
sd x10, 8(x9)
li x10, 0x4dcb7906a6584a14
sd x10, 16(x9)
li x10, 0x6f755f55da5f245b
sd x10, 24(x9)
li x10, 0xdf20a7e00914620c
sd x10, 32(x9)
li x10, 0x1dae9884fb478b7
sd x10, 40(x9)
li x10, 0x388bfc2219b3d3e1
sd x10, 48(x9)
li x10, 0x687f786c52b7c7eb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x16
fmadd.s f19, f17, f20, f13, rmm
csrrs x14, fflags, x0
li x10, 2415919066
lhu x13, 4(x10)
fmin.s f16, f14, f19
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x17, x17
li x11, 2415919049
fsd f16, 11(x11)
csrrs x19, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x16, x20, x13
fcvtmod.w.d x15, f13, rtz
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x13, x20
fcvt.s.l f18, x17, rdn
csrrs x13, fflags, x0
c.li x18, -12
fcvt.d.l f17, x19, dyn
csrrs x13, fflags, x0
fmadd.d f14, f18, f13, f15, rmm
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x20, x14, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x13, x18, 1236
div x20, x15, x16
c.lui x14, 0xc
remuw x17, x13, x20
c.mv x15, x17
c.sub x13, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fminm.d f13, f19, f18
csrrs x15, fflags, x0
fence.i
sltu x17, x18, x17
divuw x17, x15, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x17, x20
c.or x14, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x20, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.s f17, f18, f19
csrrs x19, fflags, x0
li x9, 2415919040
c.lw x13, 4(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x13
c.srli x14, 15
fence.i
fence.i
fminm.d f19, f18, f16
csrrs x18, fflags, x0
fminm.d f20, f17, f18
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f14, x20
csrrs x17, fflags, x0
csrrsi x13, dscratch1, 17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f15, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 2415919042
flw f18, 13(x8)
csrrs x16, fflags, x0
c.lui x15, 0xf
fsub.d f14, f17, f19, dyn
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x20, x17, x20
li x2, 2415919033
c.swsp x17, 16(sp)
fmax.d f14, f18, f19
csrrs x14, fflags, x0
fleq.d x17, f14, f13
csrrs x20, fflags, x0
sllw x20, x16, x16
fcvt.lu.s x17, f18, rdn
csrrs x18, fflags, x0
fence.i
c.addi16sp sp, 16
fsqrt.d f20, f17, rmm
csrrs x14, fflags, x0
fminm.s f13, f17, f18
csrrs x20, fflags, x0
fcvt.d.w f17, x19
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rup
csrrs x17, fflags, x0
li x11, 2415919057
lb x17, 15(x11)
fcvt.lu.s x18, f15, dyn
csrrs x16, fflags, x0
li x8, 2415919036
sd x13, 2(x8)
li x18, 1972481788015715466
csrrc x17, instret, x18
remu x16, x19, x14
srli x20, x20, 61
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x20, x19
fltq.d x18, f18, f20
csrrs x13, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 2(x12)
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -14
sltiu x14, x17, -72
fmax.s f14, f19, f14
csrrs x16, fflags, x0
fmv.x.w x19, f20
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 23
sub x17, x14, x16
fence.i
fsub.d f15, f15, f20, rmm
csrrs x15, fflags, x0
mulw x19, x18, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand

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