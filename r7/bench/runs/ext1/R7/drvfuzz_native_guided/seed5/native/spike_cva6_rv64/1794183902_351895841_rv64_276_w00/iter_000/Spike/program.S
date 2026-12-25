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
li x13, 0xbec8a257d149493e
li x14, 0xaf372f7a2c8e0c1c
li x15, 0x18b9451f3ee4d4fd
li x16, 0x82879da12a0f017
li x17, 0x44fb1670c6c7d3ef
li x18, 0x67d1cf6f036b984c
li x19, 0x7bf39398465af50d
li x20, 0x791a4c8c13a0a8f2
li x8, 0x3761dd7577d108cf
fmv.d.x f13, x8
li x8, 0x4dd37ed340273e9b
fmv.d.x f14, x8
li x8, 0x470453208509133e
fmv.d.x f15, x8
li x8, 0x1b4cb770feee68a6
fmv.d.x f16, x8
li x8, 0xb4287d4b4e9e62e3
fmv.d.x f17, x8
li x8, 0x12c3e5efb22ae8cc
fmv.d.x f18, x8
li x8, 0x4dec991bfa2517aa
fmv.d.x f19, x8
li x8, 0xd26a3738a46e30b3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd4720bfb33072613
sd x10, 0(x9)
li x10, 0x4f201122b358f1d8
sd x10, 8(x9)
li x10, 0x9ae15ac2e6f74f6f
sd x10, 16(x9)
li x10, 0x4f7a4cb64224aae2
sd x10, 24(x9)
li x10, 0x4d03b0183aae21ce
sd x10, 32(x9)
li x10, 0x1a0f187e27cb97d8
sd x10, 40(x9)
li x10, 0x1a1139eca96049de
sd x10, 48(x9)
li x10, 0xd90718b77612757f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fsgnjx.s f17, f20, f16
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4175390464882011736 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8323317133777940689 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x15, x19
fcvt.l.d x17, f17, dyn
csrrs x19, fflags, x0
fence.i
fltq.d x17, f13, f15
csrrs x13, fflags, x0
li x10, 2415919048
lwu x20, 2(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 10
fence.i
slti x19, x20, -184
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x20, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 15(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x13
li x2, 2415919044
c.sdsp x18, 8(sp)
fcvt.s.wu f18, x13, rmm
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f14, f14, f19
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 10(x12)
fence.i
sub x17, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f15, f13, f18, dyn
csrrs x16, fflags, x0
slti x19, x18, 1194
fltq.s x19, f20, f18
csrrs x15, fflags, x0
fcvt.d.lu f14, x17, rdn
csrrs x16, fflags, x0
csrrwi x20, fcsr, 1
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x14, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x14, -29
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033
fsd f17, 15(x8)
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x20, x17
fence.i
div x20, x14, x15
li x2, 2415919035
c.swsp x19, 0(sp)
slliw x20, x13, 16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x17, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x18
c.srli x15, 42
fltq.s x16, f18, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x11, 2415919035
lh x19, 16(x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rup
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x8)
li x11, 2415919054
flw f19, 0(x11)
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x18
lui x14, 610304
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x14
fmax.d f19, f18, f14
csrrs x20, fflags, x0
fadd.s f16, f14, f13, rmm
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x16
fence.i
mulhu x20, x17, x20
li x17, 6612632214226584299
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, time, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x16, -10
srai x16, x19, 39
fence.i
c.slli x19, 20
divw x16, x15, x14
c.lui x16, 0x1b
fsub.s f16, f13, f15, dyn
csrrs x19, fflags, x0
fmax.s f13, f16, f16
csrrs x18, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x19
divw x17, x13, x14
fsgnjn.s f15, f18, f14
csrrs x17, fflags, x0
fnmsub.d f20, f19, f17, f17, dyn
csrrs x13, fflags, x0
fmsub.s f14, f20, f20, f14, dyn
csrrs x18, fflags, x0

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