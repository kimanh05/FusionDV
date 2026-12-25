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
li x13, 0x2995dddc052b75e2
li x14, 0x19e87e371528bd43
li x15, 0xbeb81bba8322869a
li x16, 0xf4172cf007604cd3
li x17, 0xe0caa60ce0ecaf2e
li x18, 0xd5f293b236e90f8c
li x19, 0x9d7628a4fd4ba416
li x20, 0x245006c8ea44bb9c
li x8, 0xb2da90fa54402ff9
fmv.d.x f13, x8
li x8, 0x78baac5551b1e580
fmv.d.x f14, x8
li x8, 0xacf15332843cbcb7
fmv.d.x f15, x8
li x8, 0xff1ccdddc9b9cb48
fmv.d.x f16, x8
li x8, 0x7a2cf7cd6cb746fa
fmv.d.x f17, x8
li x8, 0xc7abcc1c39b99efb
fmv.d.x f18, x8
li x8, 0x1ddb1e7867dfa9bc
fmv.d.x f19, x8
li x8, 0x84820945f7d0ae0a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd3a36537750163cf
sd x10, 0(x9)
li x10, 0xf0af10dfca644a28
sd x10, 8(x9)
li x10, 0x83345909a8748dd7
sd x10, 16(x9)
li x10, 0x5f4439286366e113
sd x10, 24(x9)
li x10, 0xb93f7432164b3472
sd x10, 32(x9)
li x10, 0x4ad23f22845d0291
sd x10, 40(x9)
li x10, 0x9b20e41fe45827f3
sd x10, 48(x9)
li x10, 0x7a04bc9c9612c6ed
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f15, f13, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919056
c.sd x13, 8(x10)
feq.s x15, f17, f19
csrrs x20, fflags, x0
c.lui x16, 0xfffe7
fence.i
li x13, 79893090964992065
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, dscratch0, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f17, f18, f18
csrrs x17, fflags, x0
fcvt.l.d x17, f18, rdn
csrrs x20, fflags, x0
fence.i
li x9, 2415919052
lw x14, 15(x9)
sub x19, x19, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x18, x18, x16
fround.d f18, f18, rmm
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rne
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f17, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f17, f15, f15
csrrs x18, fflags, x0
li x2, 2415919042
c.ldsp x15, 8(sp)
remw x17, x15, x13
sltu x20, x20, x17
fence.tso
csrrsi x15, instret, 19
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x16
fadd.d f17, f16, f19, rne
csrrs x14, fflags, x0
or x19, x18, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -7317972135885596156
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrs x18, time, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x16, x16, x14
slli x20, x17, 10
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f16, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x13
li x10, 2415919053
fsw f20, 0(x10)
csrrs x19, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x16
c.li x15, 19
c.add x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f19, f20, f19
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fmaxm.s f20, f17, f18
csrrs x16, fflags, x0
c.nop
or x14, x15, x14
fclass.s x15, f16
csrrs x19, fflags, x0
li x18, -7896437120666096152
csrrc x15, dpc, x18
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
feq.d x16, f16, f18
csrrs x13, fflags, x0
mulhsu x14, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x20
fence.i
fmaxm.s f17, f20, f13
csrrs x17, fflags, x0
li x2, 2415919068
c.ldsp x15, 8(sp)
li x9, 2415919058
c.sw x15, 0(x9)
mul x17, x15, x13
fcvt.l.s x15, f20, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f14, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f20, 2.5
csrrs x18, fflags, x0
fsgnj.s f20, f20, f14
csrrs x19, fflags, x0
slti x14, x19, 1011
fence.i
remw x18, x16, x20
c.nop
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f18, f13, f13, rmm
csrrs x18, fflags, x0
fltq.s x16, f18, f16
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x13
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, dyn
csrrs x16, fflags, x0
fcvt.wu.d x20, f13, dyn
csrrs x19, fflags, x0
fence.i
fence.i
fli.d f14, 0.4375
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 49
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x13, x15, x19
fence i, o
mulh x13, x16, x19
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 11(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x9)
c.lui x13, 0x11
c.slli x15, 2
slti x16, x15, -318
mul x19, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x16, x17, x19
li x12, 2415919065
fsw f17, 0(x12)
csrrs x17, fflags, x0
fround.d f13, f15, dyn
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand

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