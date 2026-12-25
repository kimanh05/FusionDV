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
li x13, 0x948faf0fe0981e72
li x14, 0x6612ccc06c760947
li x15, 0x56c05454c3a26604
li x16, 0x83b25aef81ede0ab
li x17, 0x4f9884dbcc06f3c0
li x18, 0x67aa93d60e023d30
li x19, 0x6afc637c28d35838
li x20, 0x41e72e3dce19b676
li x8, 0xf9b2a3a383a43a61
fmv.d.x f13, x8
li x8, 0x41d69cf253b4f993
fmv.d.x f14, x8
li x8, 0x672afdb15619913f
fmv.d.x f15, x8
li x8, 0x4185483a02397cea
fmv.d.x f16, x8
li x8, 0xb611fb71d0da04b7
fmv.d.x f17, x8
li x8, 0xa81146e0e5744e9f
fmv.d.x f18, x8
li x8, 0x4fbcaeab9e5a2bfe
fmv.d.x f19, x8
li x8, 0xcd44a43eb8362a6f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4d5fa698cff991fb
sd x10, 0(x9)
li x10, 0xc3202f3f9e2a9edc
sd x10, 8(x9)
li x10, 0xd198ffe0713f47a1
sd x10, 16(x9)
li x10, 0x4046a8e488fb3d25
sd x10, 24(x9)
li x10, 0xa9e6fb40c996f05a
sd x10, 32(x9)
li x10, 0x28c928619408a96a
sd x10, 40(x9)
li x10, 0xc4d16466015e23ff
sd x10, 48(x9)
li x10, 0x8ee54b0501f223b2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
add x17, x15, x20
sraiw x20, x14, 0
li x10, 2415919053
c.lw x13, 12(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 13(x11)
csrrs x15, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.d x15, f16
csrrs x20, fflags, x0
flt.d x20, f14, f13
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 32
mul x20, x19, x20
fcvt.l.s x19, f20, rne
csrrs x15, fflags, x0
li x13, 2348343272624388134
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x16, 999
fmul.s f18, f16, f16, dyn
csrrs x15, fflags, x0
csrrsi x20, dscratch0, 10
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x16, x19, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addw x15, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x19, x13
fmaxm.s f19, f13, f13
csrrs x15, fflags, x0
li x16, -7225228187889907331
csrrc x14, time, x16
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 10(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x20
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x19, x17
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, 9
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x19, x13, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x14
fence.i
rem x15, x13, x20
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 4(x8)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
fnmadd.s f13, f16, f16, f18, rne
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x14, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x15
li x11, 2415919067
c.ld x14, 16(x11)
fence.i
fcvt.d.lu f13, x15, rup
csrrs x20, fflags, x0
fmaxm.d f20, f20, f13
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rtz
csrrs x13, fflags, x0
fcvt.d.l f14, x16, dyn
csrrs x16, fflags, x0
divuw x18, x17, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
fence.i
fli.d f15, 0x1.0p-8
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f17, f19, f15
csrrs x16, fflags, x0
fence.i
c.xor x13, x14
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x13, x17, x15
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x17
fcvt.lu.s x16, f18, dyn
csrrs x16, fflags, x0
feq.s x15, f13, f13
csrrs x16, fflags, x0
li x9, 2415919064
fsd f18, 5(x9)
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x14, -28
andi x13, x15, -1369
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919049
lhu x17, 6(x9)
fence.i
fli.d f18, 8.0
csrrs x20, fflags, x0
sltiu x13, x15, 1997
li x11, 2415919050
flw f14, 6(x11)
csrrs x19, fflags, x0
li x11, 2415919060
sh x15, 2(x11)
li x10, 2415919047
fsd f13, 2(x10)
csrrs x17, fflags, x0
fminm.d f18, f20, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x16, x19, 78
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x20, 830
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 9(x9)
fmadd.d f20, f13, f19, f16, rmm
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, -6
c.add x16, x20
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x19, rdn
csrrs x17, fflags, x0
fminm.s f20, f13, f17
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 272126572 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2439070029 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 0(sp)
c.add x20, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand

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