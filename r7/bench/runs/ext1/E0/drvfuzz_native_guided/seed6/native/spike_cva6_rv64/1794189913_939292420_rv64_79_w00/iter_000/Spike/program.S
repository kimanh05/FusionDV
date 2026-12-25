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
li x13, 0x81823627fbbbcf6b
li x14, 0x275b95bc684a23f5
li x15, 0x72fc92d27e5ebb5e
li x16, 0x9cffcad6f338011e
li x17, 0x2430e15cd1f3010f
li x18, 0xd039a38be50a1cf5
li x19, 0x288768c520486ac0
li x20, 0x120ba1a86e1286a8
li x8, 0x7a13dd1841057fca
fmv.d.x f13, x8
li x8, 0xea4a06bb3c864a17
fmv.d.x f14, x8
li x8, 0x3fb16be659536447
fmv.d.x f15, x8
li x8, 0x128e5a3fcd3e4722
fmv.d.x f16, x8
li x8, 0x6b76a5e7da4305e5
fmv.d.x f17, x8
li x8, 0xdd98698d9acc3897
fmv.d.x f18, x8
li x8, 0xd64cd89eb6f19c0b
fmv.d.x f19, x8
li x8, 0x67cf6e327efbc207
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcf92b9ed1e81f8b1
sd x10, 0(x9)
li x10, 0xd4a1d50b3bae437e
sd x10, 8(x9)
li x10, 0x12d32942def8bec
sd x10, 16(x9)
li x10, 0x370b446b08c3828d
sd x10, 24(x9)
li x10, 0x486e773410c67d3e
sd x10, 32(x9)
li x10, 0xf534cf479811ef84
sd x10, 40(x9)
li x10, 0x9d6f61fc5fca0bc0
sd x10, 48(x9)
li x10, 0x1404ad17d5cf5e33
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
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x19, x20, x13
fmv.d.x f13, x15
csrrs x14, fflags, x0
fleq.s x17, f14, f14
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x19
fence.i
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919053
c.swsp x16, 0(sp)
fdiv.s f15, f14, f14, rmm
csrrs x13, fflags, x0
mul x19, x18, x20
li x12, 2415919067
ld x20, 6(x12)
flt.s x18, f16, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
xor x15, x13, x18
fence.i
fleq.s x16, f15, f13
csrrs x20, fflags, x0
fli.d f19, -1.0
csrrs x13, fflags, x0
fsub.d f13, f20, f20, dyn
csrrs x19, fflags, x0
fltq.s x17, f13, f17
csrrs x20, fflags, x0
fcvt.lu.s x19, f15, rne
csrrs x19, fflags, x0
li x11, 2415919043
lhu x13, 15(x11)
c.mv x15, x16
flt.s x17, f17, f15
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x15, x14, 2
fence.i
flt.s x19, f17, f13
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x18, fflags, x0
fence.i
fence.i
fsqrt.s f20, f16, dyn
csrrs x14, fflags, x0
li x12, 2415919054
c.sd x15, 0(x12)
mulw x19, x14, x20
flt.s x16, f20, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f19, f16, f15, f16, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 15(x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 16(x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x16
c.mv x16, x16
fcvtmod.w.d x17, f20, rtz
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x11)
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x17, x16
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
feq.d x20, f20, f13
csrrs x20, fflags, x0
fence.i
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x16, x20, x17
c.sub x15, x15
div x20, x13, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x14, x16
csrrsi x15, dscratch0, 25
fdiv.d f19, f15, f15, dyn
csrrs x16, fflags, x0
fcvt.w.s x16, f19, rdn
csrrs x19, fflags, x0
fclass.s x16, f16
csrrs x16, fflags, x0
fleq.s x20, f13, f19
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
c.sub x13, x15
li x14, 532659967833149227
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval2, x14
fround.d f15, f14, rdn
csrrs x18, fflags, x0
li x17, 29
csrrc x19, fflags, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x20, 806912
fleq.d x18, f19, f18
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x18, x14, 42
li x11, 2415919067
lb x18, 8(x11)
fence.i
sll x13, x16, x18
mulhsu x19, x19, x15
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x14
srlw x16, x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x13
c.nop
flt.d x19, f18, f14
csrrs x16, fflags, x0
mulhu x19, x17, x14
fnmsub.d f20, f17, f19, f17, rup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x16, x16, x18
li x16, -9223372036854775808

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