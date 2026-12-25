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
li x13, 0x3e397e72dd63b8ec
li x14, 0xf03a48599a2dccbc
li x15, 0x1e937eb719e456d9
li x16, 0x178ec623ea97d3ef
li x17, 0x8759c5b771e05678
li x18, 0x8545faaac5f65b6b
li x19, 0x4f49bacf178565a1
li x20, 0x1092f2bedbb1fcc1
li x8, 0x57a6a0f7a8e1180b
fmv.d.x f13, x8
li x8, 0x1f1eecb6b7eb81ce
fmv.d.x f14, x8
li x8, 0x72d4874b4eecf62e
fmv.d.x f15, x8
li x8, 0xdc85c0e3e72d4c1a
fmv.d.x f16, x8
li x8, 0xd01324950ac69972
fmv.d.x f17, x8
li x8, 0x8225f81999296eb0
fmv.d.x f18, x8
li x8, 0x422b43de55cb809c
fmv.d.x f19, x8
li x8, 0x4efa290784640d3f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x14381a98f3e9054f
sd x10, 0(x9)
li x10, 0xee6194ef3348ad4d
sd x10, 8(x9)
li x10, 0x1e3df3b29d94aea5
sd x10, 16(x9)
li x10, 0x69e4b665766b8908
sd x10, 24(x9)
li x10, 0xdaca674372d2df3b
sd x10, 32(x9)
li x10, 0x1d0e93f347d9ee59
sd x10, 40(x9)
li x10, 0xa0b2f4fcddfcd72f
sd x10, 48(x9)
li x10, 0xbda758c048806a45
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
fsgnjx.s f20, f13, f13
csrrs x16, fflags, x0
mul x20, x13, x17
fsub.d f19, f18, f18, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x15, 694
froundnx.d f20, f15, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x14, x14
fence o, o
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f15, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x14, x17
fmin.d f17, f20, f18
csrrs x20, fflags, x0
li x8, 2415919046
c.lw x15, 4(x8)
c.or x13, x13
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x12)
mulw x20, x14, x18
sltiu x18, x14, -479
fsgnjn.d f15, f20, f20
csrrs x19, fflags, x0
csrrsi x17, fcsr, 26
mulhu x19, x17, x18
fence.i
fence.i
c.srai x13, 47
fsqrt.d f17, f20, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x15, f18, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
fminm.d f13, f20, f13
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x17, x19
fence.i
divw x18, x18, x14
li x17, 2312826998721396732
csrrw x13, dpc, x17
fmul.s f18, f14, f14, dyn
csrrs x20, fflags, x0
fnmadd.d f18, f20, f14, f16, dyn
csrrs x13, fflags, x0
fence.i
fmv.x.d x17, f19
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
srliw x19, x17, 19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x17, x16, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x20, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
addw x20, x16, x16
fmaxm.s f19, f17, f16
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
and x13, x16, x13
fcvt.d.w f16, x14
csrrs x19, fflags, x0
fmsub.d f19, f19, f18, f16, dyn
csrrs x15, fflags, x0
fcvtmod.w.d x19, f17, rtz
csrrs x18, fflags, x0
c.and x14, x15
fli.d f13, 2.0
csrrs x17, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 14(x11)
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, rtz
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 4
fnmadd.s f15, f13, f18, f13, rup
csrrs x16, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 12(x8)
csrrs x15, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
add x17, x13, x17
li x15, -2617882579678116133
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch0, x15
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 14(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, rmm
csrrs x20, fflags, x0
fsub.s f16, f19, f18, rtz
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
divw x17, x16, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrsi x19, time, 16
fence.i
fsqrt.d f20, f13, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919037
flw f14, 0(x8)
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rdn
csrrs x15, fflags, x0
sub x14, x18, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x20, x19, 18
fence.i
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x15, x20
c.srai x15, 45
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 11(x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x16, x20, 345
c.li x15, -12
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 476316932 # Pseudo instruction for data-sensitive setup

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