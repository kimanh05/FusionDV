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
li x13, 0x71a48c7a9eb0411
li x14, 0x4cf25ade162a6730
li x15, 0x88d5d1b522a6b6cd
li x16, 0xd1b75a5d0b28ee53
li x17, 0x26280d04822cd950
li x18, 0xd0f3c9b8acfbac5
li x19, 0x9f0f24e6c240a709
li x20, 0xe461147de742daa4
li x8, 0x99661eb156a67ae9
fmv.d.x f13, x8
li x8, 0xc74c21b95f38a86c
fmv.d.x f14, x8
li x8, 0x148cb6d1daf6a8ee
fmv.d.x f15, x8
li x8, 0x4246cf150f93cace
fmv.d.x f16, x8
li x8, 0xd2446659b68235bd
fmv.d.x f17, x8
li x8, 0xfe54c32f171f239a
fmv.d.x f18, x8
li x8, 0x447bdbfeb9045378
fmv.d.x f19, x8
li x8, 0x9b3cf84ed091ac4b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf45eb60237a2d5f3
sd x10, 0(x9)
li x10, 0xc4b1948b0970d32a
sd x10, 8(x9)
li x10, 0x404802c50be6c5d5
sd x10, 16(x9)
li x10, 0x412e1223c6d7263f
sd x10, 24(x9)
li x10, 0x90cebcc8e19a217a
sd x10, 32(x9)
li x10, 0x8f8c09165164d2c7
sd x10, 40(x9)
li x10, 0xe4c10bc95f473cc
sd x10, 48(x9)
li x10, 0x753155a098599764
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
srliw x16, x17, 17
remw x13, x18, x18
c.srai x14, 50
li x2, 2415919069
c.ldsp x16, 0(sp)
c.add x19, x17
srliw x15, x14, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x20, x15
add x19, x15, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x16
fltq.s x16, f16, f17
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x18
c.nop
li x11, 2415919056
lwu x15, 5(x11)
fcvt.lu.s x19, f18, dyn
csrrs x20, fflags, x0
fli.d f15, 1.25
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fltq.s x19, f18, f17
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, rtz
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919039
sb x16, 9(x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsgnjx.s f20, f13, f15
csrrs x20, fflags, x0
fcvt.wu.s x18, f13, rtz
csrrs x14, fflags, x0
fleq.d x14, f15, f17
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f15, x13, rdn
csrrs x19, fflags, x0
fence.i
fcvt.d.l f16, x20, rdn
csrrs x16, fflags, x0
mulw x15, x17, x13
fmin.d f19, f13, f16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x18, -1507145366404655767
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, cycle, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, dyn
csrrs x17, fflags, x0
li x16, 8156546664109194780
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch0, x16
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 1(x11)
fence.i
fcvt.s.d f19, f15, dyn
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x2, 2415919035
c.lwsp x20, 8(sp)
c.subw x15, x13
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 1(x12)
c.nop
fcvt.wu.s x18, f17, dyn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x18, x15, x17
fminm.d f17, f18, f13
csrrs x15, fflags, x0
fcvt.s.lu f14, x20, rdn
csrrs x15, fflags, x0
fround.s f18, f18, rne
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x13, -1502
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f15, f18, f18
csrrs x20, fflags, x0
fltq.s x18, f16, f13
csrrs x15, fflags, x0
fence.i
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x19, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x20, fflags, x0
c.nop
c.xor x14, x13
froundnx.d f17, f13, rup
csrrs x14, fflags, x0
srliw x14, x20, 24
c.add x13, x20
fmul.s f18, f17, f13, rdn
csrrs x15, fflags, x0
sra x15, x15, x15
froundnx.d f15, f20, rup
csrrs x13, fflags, x0
fence.i
fclass.s x16, f19
csrrs x19, fflags, x0
divuw x18, x20, x13
fence.i
mulh x16, x16, x18
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 15(x9)
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x17
fence.i
li x17, 1074311428
csrrs x14, dcsr, x17
fli.s f14, 2.5
csrrs x19, fflags, x0
fcvt.l.s x13, f15, rtz
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fcvt.lu.s x16, f13, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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