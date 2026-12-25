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
li x13, 0x34e8ec7d1f0c938a
li x14, 0x76bf9829dd7dded4
li x15, 0x14d9dd159f27f28f
li x16, 0xfd88f739d53b4768
li x17, 0x5f6f48735bad6925
li x18, 0xe85a6b3c5434a089
li x19, 0x1bdc33ff5e7f8611
li x20, 0xd233b9398ab74b8a
li x8, 0x538cdc894d85f2a8
fmv.d.x f13, x8
li x8, 0x6783e4daabb97ea9
fmv.d.x f14, x8
li x8, 0xa95de529f3bba410
fmv.d.x f15, x8
li x8, 0x7929a57fcd90ff
fmv.d.x f16, x8
li x8, 0x5b3023a4e015d038
fmv.d.x f17, x8
li x8, 0x8740e03458d2a5bb
fmv.d.x f18, x8
li x8, 0xb74a96f943f0acea
fmv.d.x f19, x8
li x8, 0x5bcfc79595446a94
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc9179fc05f6c941f
sd x10, 0(x9)
li x10, 0xbbae1abbb9487478
sd x10, 8(x9)
li x10, 0xbc4ffb622810430c
sd x10, 16(x9)
li x10, 0x8662b2cfd1fc9ede
sd x10, 24(x9)
li x10, 0x6ecb63a5a1658c4a
sd x10, 32(x9)
li x10, 0x945a35cfdd821615
sd x10, 40(x9)
li x10, 0x10712f54960a903f
sd x10, 48(x9)
li x10, 0xae195c5c4d7361e2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slti x16, x20, 1467
fclass.d x19, f20
csrrs x14, fflags, x0
fclass.s x15, f15
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 0(sp)
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rdn
csrrs x18, fflags, x0
fmaxm.d f13, f19, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.s f18, f16, f16
csrrs x15, fflags, x0
c.lui x16, 0x1a
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x13, x19, 22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f18, f14, f16, rne
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fround.s f18, f15, rne
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x15, x18
sub x20, x20, x16
fsgnjn.d f20, f17, f18
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x13, x14, -1079
fmin.s f15, f15, f16
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x15
li x12, 2415919051
lbu x19, 11(x12)
fsgnjx.d f15, f17, f14
csrrs x16, fflags, x0
fence.i
c.li x13, 2
c.sub x13, x15
c.li x13, -11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x15, x17, x13
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x17
c.or x14, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 19
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.li x18, 7
c.addiw x17, -13
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 2(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x19, fflags, x0
fence.i
c.nop
fnmsub.d f17, f19, f14, f17, rdn
csrrs x19, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 0(x11)
csrrs x17, fflags, x0
fleq.s x17, f17, f18
csrrs x13, fflags, x0
fence iow, rw
li x8, 2415919068
ld x18, 7(x8)
froundnx.s f16, f18, dyn
csrrs x18, fflags, x0
fsgnjn.s f14, f15, f15
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x20, x17
lui x18, 192512
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x19, x17
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x16
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4134114198 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2984984385 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 4332458629937213171
csrrw x17, time, x19
fmax.d f20, f17, f19
csrrs x14, fflags, x0
fround.s f17, f18, rup
csrrs x13, fflags, x0
fcvt.s.d f13, f14, rup
csrrs x18, fflags, x0
sltiu x20, x17, -1081
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 6(x9)
fence.i
li x19, 29
csrrw x19, fflags, x19
rem x15, x17, x14
li x8, 2415919034
c.sw x15, 8(x8)
fli.s f20, 1.75
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x20, fflags, x0
li x11, 2415919040
lhu x16, 7(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, rmm
csrrs x18, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f18, f19, f14
csrrs x14, fflags, x0
fence.i
fsgnjn.s f16, f14, f17
csrrs x19, fflags, x0
fcvt.s.l f17, x18, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
or x13, x16, x20
mulhsu x19, x20, x19
mulhsu x16, x16, x14
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x19
fmv.x.w x16, f16
csrrs x19, fflags, x0
fsgnjn.d f17, f19, f19
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x13
csrrs x14, fflags, x0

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