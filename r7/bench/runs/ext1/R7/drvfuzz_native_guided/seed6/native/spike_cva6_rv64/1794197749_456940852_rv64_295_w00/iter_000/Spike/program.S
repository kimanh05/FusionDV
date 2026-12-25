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
li x13, 0x27d345b9c1d3c939
li x14, 0xa5b6cc7a5c75b07f
li x15, 0x39bc0aa7e2eb83ae
li x16, 0xecf234bf1ab2de2a
li x17, 0xfe31f42ccf86cd6b
li x18, 0xb9254ec625feb016
li x19, 0xf2ab3944ebaf5a79
li x20, 0x3de6b0e23389a6c3
li x8, 0xef2556941b902dd6
fmv.d.x f13, x8
li x8, 0xb49575e84a959d64
fmv.d.x f14, x8
li x8, 0xa489dc4bbddf9bdb
fmv.d.x f15, x8
li x8, 0x881435b153e6070e
fmv.d.x f16, x8
li x8, 0x9063969037610bfe
fmv.d.x f17, x8
li x8, 0x975bd61296d2a63
fmv.d.x f18, x8
li x8, 0x97eac6f91a61c420
fmv.d.x f19, x8
li x8, 0xde68e17cc50ee792
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdfcef37f5ec1b435
sd x10, 0(x9)
li x10, 0xc4f17e2ab7bdf7e9
sd x10, 8(x9)
li x10, 0xf298639c320e70de
sd x10, 16(x9)
li x10, 0xb33df1fbfae85eb8
sd x10, 24(x9)
li x10, 0x55c7f97587dcb1b
sd x10, 32(x9)
li x10, 0x18abebbe6aabf3e0
sd x10, 40(x9)
li x10, 0x3f0e75b564deed5c
sd x10, 48(x9)
li x10, 0x1e9904aea22dc8d4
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
li x9, 2415919071
flw f17, 3(x9)
csrrs x18, fflags, x0
c.subw x15, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x14
fli.d f20, 65536.0
csrrs x19, fflags, x0
fcvt.lu.d x13, f19, rtz
csrrs x17, fflags, x0
fltq.s x15, f18, f15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2496310232710312732 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8944112152391108931 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x15
divu x14, x13, x14
li x9, 2415919065
lwu x17, 10(x9)
c.or x15, x13
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -8
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x15, x16, 1375
fadd.s f15, f14, f18, dyn
csrrs x20, fflags, x0
mulh x20, x19, x13
c.slli x20, 3
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x18
remw x15, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x16, x17
fltq.s x13, f17, f17
csrrs x15, fflags, x0
fltq.d x20, f19, f14
csrrs x19, fflags, x0
fence ow, iorw
srliw x14, x17, 18
li x9, 2415919054
sw x17, 4(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f18, f13, f16, f15, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x17, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x13, x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f18, f17, f13, rup
csrrs x20, fflags, x0
fmv.x.w x18, f16
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 8(x10)
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x17
srai x15, x16, 19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rup
csrrs x17, fflags, x0
li x10, 2415919048
lwu x14, 5(x10)
fcvt.d.lu f15, x19, rmm
csrrs x20, fflags, x0
mul x13, x18, x15
c.subw x13, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rup
csrrs x15, fflags, x0
fcvt.wu.s x18, f13, rdn
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 8(x8)
csrrs x19, fflags, x0
lui x16, 958464
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f14, f13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.s.w f14, x16, dyn
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 48
fltq.s x13, f15, f20
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x16
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x8)
li x14, 2
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x19, fflags, x14
div x19, x18, x14
fnmadd.d f13, f13, f13, f14, rtz
csrrs x13, fflags, x0
fcvt.s.w f19, x15, dyn
csrrs x18, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.s f19, f20, f15, f20, dyn
csrrs x18, fflags, x0
fltq.s x14, f14, f19
csrrs x13, fflags, x0
mulh x18, x13, x19
addw x14, x16, x20
fadd.s f18, f17, f15, rne
csrrs x14, fflags, x0
c.addi x15, -22
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 4(x12)
fence.i
fdiv.s f13, f20, f17, dyn
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x15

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