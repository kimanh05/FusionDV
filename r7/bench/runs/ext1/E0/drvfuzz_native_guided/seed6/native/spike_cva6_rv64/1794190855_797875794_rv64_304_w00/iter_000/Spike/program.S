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
li x13, 0x11bd3a841d0c6158
li x14, 0x74f4d9b97c4a68c2
li x15, 0xb77be1f5ee32d4e2
li x16, 0xe13b276b9f7a348f
li x17, 0xe7737a51154a55a7
li x18, 0x3315c34f256c654d
li x19, 0xdbc3dd2b7d8a4ea7
li x20, 0x257ec8129c512f16
li x8, 0xae3a1651fc2ff3e1
fmv.d.x f13, x8
li x8, 0xfd5b10fee0c5ef52
fmv.d.x f14, x8
li x8, 0x94d2422a3651d283
fmv.d.x f15, x8
li x8, 0x7a55adf695872025
fmv.d.x f16, x8
li x8, 0x3370b3a0eb472be2
fmv.d.x f17, x8
li x8, 0x8199b9f180bee323
fmv.d.x f18, x8
li x8, 0x128e2414b6c5b1af
fmv.d.x f19, x8
li x8, 0x1edb5faa4ef09d40
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3e17119eacee6dbd
sd x10, 0(x9)
li x10, 0xb1eb38ed7809acd5
sd x10, 8(x9)
li x10, 0xaf9f7924c0756658
sd x10, 16(x9)
li x10, 0xb5e90ab6391d1994
sd x10, 24(x9)
li x10, 0x9f9bd454a1b57463
sd x10, 32(x9)
li x10, 0x6491eb53a6c58f7a
sd x10, 40(x9)
li x10, 0x650aae64b3ec9929
sd x10, 48(x9)
li x10, 0xd195b7948cf86271
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 59
c.nop
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rtz
csrrs x16, fflags, x0
fclass.s x20, f16
csrrs x13, fflags, x0
fsqrt.d f16, f17, dyn
csrrs x13, fflags, x0
fdiv.d f16, f18, f18, dyn
csrrs x18, fflags, x0
srlw x15, x20, x13
csrrwi x14, instret, 1
fence.i
fcvt.d.s f18, f19
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x16
fcvt.d.l f15, x13, rtz
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x19
fence.i
fence.i
ori x14, x15, 522
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x18
fsqrt.s f14, f14, dyn
csrrs x13, fflags, x0
fence o, ir
fsqrt.s f19, f17, rup
csrrs x18, fflags, x0
fence.i
fdiv.s f17, f13, f18, rup
csrrs x20, fflags, x0
fcvt.w.s x18, f15, rup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x13, x13
sub x20, x13, x16
fcvt.wu.d x15, f19, rmm
csrrs x14, fflags, x0
fround.s f16, f13, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sra x15, x15, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x9, 2415919036
sd x15, 11(x9)
fcvt.s.l f14, x14, dyn
csrrs x20, fflags, x0
froundnx.s f15, f18, dyn
csrrs x17, fflags, x0
fsgnjn.d f15, f14, f20
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
fmsub.s f16, f14, f14, f13, rne
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x17
c.subw x14, x13
li x11, 2415919040
lw x15, 4(x11)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 7(x8)
fmaxm.s f14, f18, f17
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x20, 9
fsgnjx.s f18, f17, f19
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 15
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x20, fflags, x0
fence.i
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x18, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
c.srli x13, 34
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f19, f19, f19, dyn
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x20
feq.s x19, f16, f20
csrrs x14, fflags, x0
fcvt.l.d x13, f20, rdn
csrrs x13, fflags, x0
c.andi x15, 13
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x20, x19, x17
li x14, 121
csrrw x13, fcsr, x14
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x8)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 13(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, -18
li x10, 2415919060
c.lw x13, 8(x10)
li x12, 2415919036
sw x14, 8(x12)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x8)
fmax.d f17, f20, f13
csrrs x17, fflags, x0
fence.i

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