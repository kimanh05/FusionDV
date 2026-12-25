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
li x13, 0x39c944eb0981c1a0
li x14, 0x283c48cdddafdbfd
li x15, 0x798d702fda41b8c7
li x16, 0xed8f3b372d81b732
li x17, 0xf9b4bc59809cd505
li x18, 0xd6679aa8503d8216
li x19, 0x261e4b35c61247f1
li x20, 0x8be0032699291b06
li x8, 0x4e97afe700fb01f0
fmv.d.x f13, x8
li x8, 0x2888d5e90f9d0b24
fmv.d.x f14, x8
li x8, 0x96d26bb38e02731b
fmv.d.x f15, x8
li x8, 0x687a8e3ae43196ac
fmv.d.x f16, x8
li x8, 0xf45e5af5375fddbc
fmv.d.x f17, x8
li x8, 0x3ee772f29896e8be
fmv.d.x f18, x8
li x8, 0x2815f676acc6039c
fmv.d.x f19, x8
li x8, 0xdcc966a931f3be0a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1dc4a0236413ca67
sd x10, 0(x9)
li x10, 0xb7053493de9ab335
sd x10, 8(x9)
li x10, 0x1c320593a9f3a328
sd x10, 16(x9)
li x10, 0x8328cf1358f2f207
sd x10, 24(x9)
li x10, 0xdfc53ffdc177ce16
sd x10, 32(x9)
li x10, 0xfb8f402e2b187438
sd x10, 40(x9)
li x10, 0x5b5a3503386cd91
sd x10, 48(x9)
li x10, 0x4699e545a5cc2cb8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrci x18, frm, 2
fcvt.d.wu f18, x17
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rtz
csrrs x20, fflags, x0
fclass.s x17, f14
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x13, x13
fdiv.s f19, f17, f17, rmm
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x16, -1220
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 8(x12)
fli.s f20, 4.0
csrrs x15, fflags, x0
fleq.s x19, f17, f19
csrrs x18, fflags, x0
li x9, 2415919062
c.ld x15, 8(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 79690454 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3543605075 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x18, x18, x20
fence.i
fminm.s f16, f18, f17
csrrs x13, fflags, x0
csrrci x14, fcsr, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919059
sb x15, 16(x9)
mulhsu x15, x18, x13
fence.i
fcvt.s.wu f19, x18, rup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x19, x17
remw x19, x16, x18
csrrsi x13, time, 18
flt.s x18, f13, f18
csrrs x16, fflags, x0
divuw x20, x13, x18
fmv.x.w x18, f19
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x20, x17
fltq.s x18, f14, f17
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x13
fli.s f16, 0.25
csrrs x16, fflags, x0
fcvtmod.w.d x17, f20, rtz
csrrs x16, fflags, x0
divuw x14, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x13, x18, -1669
fence.i
c.addiw x18, 3
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
fence.i
li x10, 2415919049
ld x15, 7(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x18, x20, x13
fsgnjx.d f19, f19, f17
csrrs x13, fflags, x0
fence.i
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 12(x10)
csrrsi x18, time, 30
fclass.d x14, f20
csrrs x15, fflags, x0
fsgnjx.d f16, f18, f15
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
li x2, 2415919041
c.sdsp x15, 8(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x16, x17
fcvt.lu.s x13, f16, rtz
csrrs x15, fflags, x0
fmv.x.d x14, f14
csrrs x17, fflags, x0
c.lui x19, 0x10
fmsub.d f20, f13, f14, f17, dyn
csrrs x20, fflags, x0
li x2, 2415919039
c.lwsp x18, 0(sp)
or x13, x17, x16
li x12, 2415919061
c.sw x15, 16(x12)
fence.i
feq.s x17, f14, f18
csrrs x17, fflags, x0
c.addi16sp sp, 16
c.li x18, 6
sltiu x15, x19, 565
fence.i
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
addw x13, x15, x17
mulw x19, x14, x15
mulh x19, x17, x15
fcvtmod.w.d x13, f20, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f13, f20, f14
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fltq.d x18, f14, f16
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x13
fnmsub.s f15, f20, f17, f17, dyn
csrrs x16, fflags, x0
li x2, 2415919071
c.ldsp x16, 16(sp)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x13, x20
li x8, 2415919046
c.lw x15, 8(x8)
fli.s f13, 2.5
csrrs x18, fflags, x0
lui x15, 237568
fmv.d.x f14, x14
csrrs x20, fflags, x0
fcvt.d.w f13, x15
csrrs x15, fflags, x0
c.addw x15, x15
c.nop
sll x13, x19, x20
fminm.s f15, f14, f19
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x16, x18, 60
fminm.d f14, f14, f18
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 11(x10)
fence.i
fmax.d f20, f20, f20
csrrs x17, fflags, x0
fence.i
fcvtmod.w.d x13, f13, rtz
csrrs x15, fflags, x0
divu x16, x18, x17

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