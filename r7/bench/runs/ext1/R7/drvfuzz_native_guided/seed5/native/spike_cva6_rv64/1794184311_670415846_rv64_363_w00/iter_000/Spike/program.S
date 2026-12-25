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
li x13, 0xe4fded300e8fb1a5
li x14, 0x4f42232eabcc7b7a
li x15, 0x7061264a3fc66c71
li x16, 0xcfb88d7e23f8bbc0
li x17, 0x682173b03d507f75
li x18, 0x7584430bcc181366
li x19, 0x49edb3013fc4f8c8
li x20, 0xcb62de7c2c11193d
li x8, 0xd14b57b62ab9ac2f
fmv.d.x f13, x8
li x8, 0x8deb15e89694c46b
fmv.d.x f14, x8
li x8, 0xdbdbdd8f03cd18e2
fmv.d.x f15, x8
li x8, 0xb9bba5693434d271
fmv.d.x f16, x8
li x8, 0x2d450a539fd065b7
fmv.d.x f17, x8
li x8, 0x6d73883e6adc384a
fmv.d.x f18, x8
li x8, 0x470f5f1f353e5283
fmv.d.x f19, x8
li x8, 0x7689c576060236fe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x379ff9d91de6bd64
sd x10, 0(x9)
li x10, 0xf6b4cec56c44f4e8
sd x10, 8(x9)
li x10, 0x6aee7891b17940f4
sd x10, 16(x9)
li x10, 0x927607801c1b6d78
sd x10, 24(x9)
li x10, 0x1467f0d1e981d9e0
sd x10, 32(x9)
li x10, 0x5e7f4bd4dadc47d8
sd x10, 40(x9)
li x10, 0xaa112758f8cbb749
sd x10, 48(x9)
li x10, 0x9640ab857a09286c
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f14, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fence.i
li x12, 2415919066
fsw f19, 11(x12)
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
fcvt.w.d x18, f18, rne
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
c.mv x16, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f16, f14, f14
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
div x13, x14, x14
fsgnjx.s f20, f18, f19
csrrs x17, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 10(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 3
li x9, 2415919034
fsw f19, 13(x9)
csrrs x16, fflags, x0
rem x16, x16, x19
li x2, 2415919046
c.swsp x14, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4091150546377797962 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -7066480184176541861 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919047
flw f17, 2(x11)
csrrs x14, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 3(x9)
csrrs x20, fflags, x0
fence.i
fdiv.d f18, f17, f18, rne
csrrs x14, fflags, x0
fltq.d x17, f17, f13
csrrs x18, fflags, x0
fnmsub.d f13, f18, f17, f16, dyn
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x13, x19
fence.i
fclass.d x16, f17
csrrs x20, fflags, x0
fle.s x14, f13, f13
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.or x15, x13
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x19, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
fltq.s x15, f14, f13
csrrs x16, fflags, x0
subw x20, x19, x14
fmv.d.x f15, x18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.w.d x14, f19, dyn
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x15, -503
li x9, 2415919033
lhu x16, 2(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -4
sltiu x18, x14, -573
c.addi16sp sp, 16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x19, 21
sltiu x14, x19, -2035
slti x13, x14, -1520
c.srli x15, 21
ori x18, x13, 1108
fence.i
li x20, -4744831211562202130
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval, x20
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 9(x9)
fence.i
remuw x20, x19, x17
fence.i
fadd.s f13, f13, f14, dyn
csrrs x17, fflags, x0
mulw x14, x20, x18
slt x14, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
fence.i
fltq.s x17, f16, f18
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f20, f16, f14
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x14, dcsr, 21
fence.i
fcvtmod.w.d x19, f17, rtz
csrrs x20, fflags, x0
mul x20, x17, x20
li x10, 2415919036
sb x15, 11(x10)
fsgnjx.s f17, f20, f18
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x19, x15, x19
mul x14, x15, x14
fmadd.s f14, f19, f17, f16, dyn
csrrs x17, fflags, x0
fsgnjx.s f13, f20, f15
csrrs x16, fflags, x0
fence.i
fcvt.w.d x13, f20, dyn
csrrs x15, fflags, x0
c.addi x17, -22
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, dyn
csrrs x15, fflags, x0
divw x18, x17, x16
fsgnjx.s f20, f19, f18
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x17, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
remu x20, x17, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup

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