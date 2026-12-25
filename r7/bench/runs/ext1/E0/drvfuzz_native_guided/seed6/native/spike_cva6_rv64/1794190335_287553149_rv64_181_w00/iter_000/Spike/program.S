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
li x13, 0x6d3a34a01da29b1a
li x14, 0x455a2c6c4c75da45
li x15, 0xa3796940a0caabf9
li x16, 0xdf7fb4ac82ea19b5
li x17, 0x12a0104e4196b7f2
li x18, 0xa065d9f8feaef721
li x19, 0x92faeb2bcef06c7a
li x20, 0x2309417abf1b8c67
li x8, 0x2df9c97d97e878cc
fmv.d.x f13, x8
li x8, 0x252afe9dcf5a4d05
fmv.d.x f14, x8
li x8, 0x6be31f6bfb01a0aa
fmv.d.x f15, x8
li x8, 0xee3cae57a4a3f05e
fmv.d.x f16, x8
li x8, 0x9919c5496671bd5c
fmv.d.x f17, x8
li x8, 0x30c04b8be14cb39a
fmv.d.x f18, x8
li x8, 0xee39650c48a4f18e
fmv.d.x f19, x8
li x8, 0xed47c420a945f4f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd5a346ca0067ca64
sd x10, 0(x9)
li x10, 0xa932fa8d5051a68
sd x10, 8(x9)
li x10, 0xd150d98be8e6d356
sd x10, 16(x9)
li x10, 0x5ad2e41c6b67bae1
sd x10, 24(x9)
li x10, 0xdf66d21a4b3540cf
sd x10, 32(x9)
li x10, 0x825c15ab37aeead9
sd x10, 40(x9)
li x10, 0xf6362dc9be7ff06e
sd x10, 48(x9)
li x10, 0x3315c89bed067626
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
fence.i
sll x16, x19, x17
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
fle.d x13, f19, f20
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 6(x10)
li x12, 2415919038
sb x16, 2(x12)
divu x15, x14, x19
li x11, 2415919046
c.lw x13, 8(x11)
li x11, 2415919062
sd x15, 15(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 6(x10)
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 57
li x11, 2415919063
sb x13, 11(x11)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x8)
fsgnjx.d f13, f17, f20
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x19
fence.tso
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x10)
li x12, 2415919050
sw x15, 2(x12)
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 39
fence.tso
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 63
fence w, w
fsqrt.s f15, f17, rne
csrrs x18, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -469755472810266993 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 183763150773697119 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x20, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x13, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 10(x11)
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 5(x10)
fmax.d f20, f20, f13
csrrs x14, fflags, x0
fle.s x13, f14, f19
csrrs x18, fflags, x0
xor x15, x15, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x20, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x15, 4
fence.i
mulhu x18, x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, dyn
csrrs x15, fflags, x0
li x10, 2415919063
flw f14, 12(x10)
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 4
fadd.s f13, f18, f15, rne
csrrs x20, fflags, x0
li x16, -620348923036337450
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x18, instret, x16
c.slli x16, 48
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x15
c.addi16sp sp, 16
fcvt.s.wu f17, x15, rup
csrrs x18, fflags, x0
fence.i
fsqrt.s f14, f16, dyn
csrrs x17, fflags, x0
fmaxm.d f20, f13, f17
csrrs x14, fflags, x0
fmaxm.d f15, f15, f17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f17, f16, f14, f14, rtz
csrrs x13, fflags, x0
li x17, 133
csrrc x14, fcsr, x17
li x8, 2415919035
sh x17, 2(x8)
fcvt.d.s f14, f18
csrrs x20, fflags, x0
c.addi16sp sp, 16
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fcvt.d.l f20, x13, dyn
csrrs x20, fflags, x0
fleq.s x15, f15, f13
csrrs x20, fflags, x0
remu x18, x15, x19
fmax.s f13, f20, f13
csrrs x15, fflags, x0
fence.i
fsqrt.s f19, f19, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.s x17, f16, dyn
csrrs x19, fflags, x0
remu x17, x20, x15
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x17, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 63
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x20
remuw x16, x17, x18
fmadd.d f18, f19, f19, f14, dyn
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x18, fflags, x0
fmadd.s f14, f14, f16, f16, rmm
csrrs x20, fflags, x0
li x2, 2415919034
c.sdsp x19, 16(sp)
addw x17, x15, x17
remu x17, x20, x13
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x18, x18
fltq.d x15, f13, f16
csrrs x20, fflags, x0
fmaxm.s f15, f14, f18
csrrs x18, fflags, x0
li x16, 7
csrrc x14, fflags, x16
fsgnj.d f20, f18, f14
csrrs x16, fflags, x0
c.mv x20, x15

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