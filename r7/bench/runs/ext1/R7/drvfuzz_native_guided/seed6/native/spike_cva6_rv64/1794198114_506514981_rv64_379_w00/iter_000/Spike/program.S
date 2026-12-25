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
li x13, 0x66fce7e468095ac5
li x14, 0xeb19c9c1282343e3
li x15, 0xb546c595429565e2
li x16, 0x37c6f9ea72b5e21e
li x17, 0x29a23fac389e924f
li x18, 0xd3247f4e465c8342
li x19, 0x884f9d9fa6e16192
li x20, 0xb59c0c01f214f50e
li x8, 0xb33fe97a393d950a
fmv.d.x f13, x8
li x8, 0x86e07f6ced4c384d
fmv.d.x f14, x8
li x8, 0xfa56ce97c16dfa4b
fmv.d.x f15, x8
li x8, 0xafa7de1c95ed990e
fmv.d.x f16, x8
li x8, 0x17da7a78b03c4e0f
fmv.d.x f17, x8
li x8, 0x4b93dc93a8bc5199
fmv.d.x f18, x8
li x8, 0xf25001c4b51f75c6
fmv.d.x f19, x8
li x8, 0x659eabb2ef67d331
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x40c1b4a3358e9627
sd x10, 0(x9)
li x10, 0x2c82ae75630ab9fd
sd x10, 8(x9)
li x10, 0x54e951ed14365541
sd x10, 16(x9)
li x10, 0x2fb72abff2c5699e
sd x10, 24(x9)
li x10, 0x8aab4c7068ad3adb
sd x10, 32(x9)
li x10, 0xa24f839ac5e9c82f
sd x10, 40(x9)
li x10, 0x8ceb2ced22f5828a
sd x10, 48(x9)
li x10, 0xa38e337474817b36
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
fsub.d f15, f17, f14, dyn
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x15, x16
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x20
fadd.d f15, f14, f14, rne
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x17, x15, 1192
li x2, 2415919059
c.lwsp x20, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919036
c.sd x15, 16(x12)
addw x14, x19, x20
fmadd.s f20, f19, f19, f14, rne
csrrs x13, fflags, x0
fcvt.lu.s x14, f19, rup
csrrs x17, fflags, x0
li x2, 2415919059
c.swsp x18, 4(sp)
fcvt.s.l f15, x20, rtz
csrrs x17, fflags, x0
remuw x15, x18, x18
c.lui x16, 0x6
fnmadd.s f19, f19, f17, f16, rup
csrrs x18, fflags, x0
fli.d f18, 0x1.0p-4
csrrs x18, fflags, x0
fcvt.s.d f14, f15, dyn
csrrs x15, fflags, x0
li x10, 2415919063
fld f18, 1(x10)
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x15, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x14
fcvt.wu.s x18, f17, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli x19, x20, 51
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x17, x18
rem x14, x15, x16
sltiu x16, x19, -898
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x20
li x10, 2415919055
sb x19, 8(x10)
c.and x14, x13
div x18, x15, x20
fence.i
li x2, 2415919032
c.swsp x14, 16(sp)
fcvt.d.wu f15, x14
csrrs x17, fflags, x0
divw x14, x18, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x16
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 5(x9)
csrrs x20, fflags, x0
fli.s f19, nan
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 16
fsub.s f14, f16, f18, rup
csrrs x14, fflags, x0
or x14, x15, x16
feq.d x18, f19, f17
csrrs x14, fflags, x0
fence.i
fence.i
add x14, x17, x19
fli.d f16, 16.0
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x8)
c.and x15, x13
fmax.d f18, f16, f20
csrrs x17, fflags, x0
fence.i
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x12)
flt.s x17, f18, f13
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x20, 22
fence.i
remuw x19, x16, x20
slt x14, x17, x16
li x12, 2415919043
sw x20, 15(x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x13, x13
fsub.d f18, f18, f19, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x17, x13
c.addw x13, x14
fmv.x.w x17, f13
csrrs x18, fflags, x0
li x19, 1596828195075065080
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval2, x19
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x15
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 13(x8)
csrrs x14, fflags, x0
c.addi16sp sp, 16
fence.i
fcvt.d.w f17, x20
csrrs x15, fflags, x0
li x8, 2415919033
lh x14, 4(x8)
fsgnj.s f14, f18, f20
csrrs x14, fflags, x0
fmin.s f16, f20, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919065
sd x20, 0(x12)
fnmsub.s f19, f15, f18, f16, rmm
csrrs x17, fflags, x0
fence.i
fsub.d f16, f18, f13, rdn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 12(x8)
csrrs x19, fflags, x0
xori x15, x17, -768
csrrsi x18, dscratch0, 7
li x2, 2415919056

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