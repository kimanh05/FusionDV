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
li x13, 0xc7a7242cdaca7026
li x14, 0xe4452136f55b85e8
li x15, 0x5ed6d0d83bd1e7e2
li x16, 0x9b8e03af65c31a2
li x17, 0x6b413b72b671e6a1
li x18, 0x7cc6ca47581c05d6
li x19, 0x517d5bfcca7a89ab
li x20, 0x84931abcec749dad
li x8, 0xe846c2c1cde16b9d
fmv.d.x f13, x8
li x8, 0x13d051549b4c5871
fmv.d.x f14, x8
li x8, 0x4d5894aee0185eb4
fmv.d.x f15, x8
li x8, 0xea1816d3ec12fb69
fmv.d.x f16, x8
li x8, 0x44058dd39227e2ef
fmv.d.x f17, x8
li x8, 0x1622adc8558fa237
fmv.d.x f18, x8
li x8, 0xd26ce6b5d89be094
fmv.d.x f19, x8
li x8, 0xe919d25f06487f8f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x295db26ef4ab875f
sd x10, 0(x9)
li x10, 0x6f6762b01b48489b
sd x10, 8(x9)
li x10, 0x19152d169f221625
sd x10, 16(x9)
li x10, 0x940d94244b122c69
sd x10, 24(x9)
li x10, 0x119cba96314a40f6
sd x10, 32(x9)
li x10, 0xab91c7788cee4f98
sd x10, 40(x9)
li x10, 0xd8a75f5f1407c579
sd x10, 48(x9)
li x10, 0xa57add481f45f5db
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
fence.i
fminm.d f15, f15, f17
csrrs x17, fflags, x0
fmv.w.x f16, x13
csrrs x18, fflags, x0
mul x13, x18, x13
c.ebreak
fmax.d f17, f13, f20
csrrs x15, fflags, x0
fnmadd.d f15, f19, f16, f15, rtz
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919059
fsd f17, 10(x8)
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f14, f18, dyn
csrrs x17, fflags, x0
fmaxm.s f18, f17, f20
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x15, 2
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, -575
fleq.d x18, f18, f19
csrrs x20, fflags, x0
c.srai x15, 36
sltiu x13, x20, -1676
li x2, 2415919071
c.sdsp x14, 8(sp)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
div x14, x18, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, 30
fence.i
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x13, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rmm
csrrs x13, fflags, x0
fence.tso
lui x17, 774144
lui x20, 192512
fminm.d f20, f13, f16
csrrs x19, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fence.i
li x2, 2415919072
c.ldsp x16, 0(sp)
fmaxm.s f14, f20, f13
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x18, mtval2, 13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 1(x8)
lui x20, 933888
c.ebreak
fcvt.d.wu f20, x20
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x17, fflags, x0
fle.s x20, f13, f20
csrrs x15, fflags, x0
srl x14, x13, x16
fli.s f13, 2.5
csrrs x15, fflags, x0
fcvt.wu.s x13, f14, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remu x17, x20, x16
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 12(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x17, 44
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fmin.d f19, f14, f20
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x13
fmaxm.s f18, f13, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x19, x16, x13
slliw x13, x18, 20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x16, fflags, x0
fence.i
slli x14, x20, 31
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 0(sp)
fsqrt.s f15, f14, dyn
csrrs x19, fflags, x0
mul x19, x20, x17
fence.i
fminm.d f13, f16, f14
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x15, x20, x19
c.subw x14, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x14, x13, x17
li x11, 2415919053
lwu x13, 14(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x13, x18, x15
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 26
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x14
fmadd.d f13, f20, f16, f18, rne
csrrs x13, fflags, x0
remu x14, x18, x15
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7470315174084701529 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2333976959825942517 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x19, x20
c.lui x19, 0xffff0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x19, x20
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f15, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.d f15, f17, f20, f20, rup
csrrs x14, fflags, x0
fle.s x16, f14, f20
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup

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