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
li x13, 0xeef3cb0c67a987a1
li x14, 0xb74f066b33408bc6
li x15, 0x7669a8edee8b23f4
li x16, 0xebb337229db5c8d2
li x17, 0x5e66ab3a9a639108
li x18, 0xd0e44ed180ead340
li x19, 0xee3711020c602cbd
li x20, 0x7de207dbdfdc7864
li x8, 0xa8c5f0be23fc2ffa
fmv.d.x f13, x8
li x8, 0x6e0b6bf75c3e7672
fmv.d.x f14, x8
li x8, 0xe2db76823f6d0fe4
fmv.d.x f15, x8
li x8, 0xef1c91da12cc5c27
fmv.d.x f16, x8
li x8, 0x4ff8c1c3c36bb5d5
fmv.d.x f17, x8
li x8, 0xfcf7b9543a8de096
fmv.d.x f18, x8
li x8, 0x7bba02b40bce3d7c
fmv.d.x f19, x8
li x8, 0xa5409bc94355f7c6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c1c6b25c18a771a
sd x10, 0(x9)
li x10, 0x593c24a86a035676
sd x10, 8(x9)
li x10, 0xe256e3021076489c
sd x10, 16(x9)
li x10, 0x63077d8f31a0a8d
sd x10, 24(x9)
li x10, 0xec386aefeea52802
sd x10, 32(x9)
li x10, 0xdd013505f81fb8b4
sd x10, 40(x9)
li x10, 0xe5a1043fe50d04c0
sd x10, 48(x9)
li x10, 0x5dde81135b213ad4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
sub x15, x16, x15
flt.d x17, f16, f20
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x17, x16
div x19, x19, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
fclass.d x13, f20
csrrs x14, fflags, x0
fli.d f18, 0.75
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4471163465237361140 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x13
li x2, 2415919034
c.swsp x15, 12(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x19, x15
fsqrt.s f17, f19, rup
csrrs x19, fflags, x0
li x10, 2415919055
c.lw x13, 16(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x18, x13
csrrwi x20, dscratch1, 9
fnmsub.d f19, f15, f15, f15, rup
csrrs x15, fflags, x0
c.lui x19, 0x14
fsqrt.s f15, f19, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x15
or x19, x15, x16
fence.i
mulhsu x15, x14, x15
fence.i
fleq.s x19, f17, f17
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x17, x19, x18
fmaxm.d f20, f19, f20
csrrs x20, fflags, x0
remu x20, x15, x18
fence.i
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 2(x9)
csrrs x16, fflags, x0
or x17, x19, x16
c.or x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, rtz
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x18, -8
mulh x17, x17, x14
fence.i
fcvt.wu.s x16, f14, dyn
csrrs x16, fflags, x0
fmul.d f19, f20, f20, rup
csrrs x19, fflags, x0
froundnx.d f20, f18, dyn
csrrs x16, fflags, x0
fence.i
li x14, 154
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x15, fcsr, x14
remuw x17, x13, x20
csrrsi x20, frm, 29
fmaxm.d f15, f18, f15
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1301087717021832383
csrrs x17, mscratch, x14
fle.d x18, f20, f19
csrrs x14, fflags, x0
fence.i
fmaxm.s f15, f14, f15
csrrs x13, fflags, x0
fmadd.d f18, f14, f14, f19, dyn
csrrs x19, fflags, x0
remuw x14, x13, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x13, x13, 19
c.and x14, x14
fli.s f15, 0x1.0p-4
csrrs x16, fflags, x0
c.srli x13, 14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f19, f14, f17
csrrs x18, fflags, x0
fence.i
fdiv.s f17, f18, f15, rup
csrrs x17, fflags, x0
srliw x17, x13, 26
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rne
csrrs x20, fflags, x0
fence.i
fcvt.w.s x14, f17, rne
csrrs x20, fflags, x0
fcvt.s.wu f18, x16, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 8(x9)
xor x13, x15, x18
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 3(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x20, x13
add x13, x13, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x18, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f13, f14, f15
csrrs x20, fflags, x0
fltq.d x18, f14, f19
csrrs x13, fflags, x0
li x11, 2415919066
lbu x16, 0(x11)
fence.i
remu x16, x20, x14
fcvt.d.lu f20, x13, rne
csrrs x17, fflags, x0
andi x19, x13, 329
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sll x20, x19, x14
fminm.s f20, f15, f16
csrrs x19, fflags, x0
li x20, 1141553296
csrrs x13, dcsr, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fsub.d f15, f19, f19, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13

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