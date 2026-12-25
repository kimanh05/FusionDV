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
li x13, 0x48132ae1bb539f17
li x14, 0xf4ebc66a31c8e4c2
li x15, 0x2849613f64b1832
li x16, 0x497bddef720d3194
li x17, 0xbaeb7bbe4a1af75b
li x18, 0xaec56d19586cb44a
li x19, 0xf5d7b3555dba9841
li x20, 0x88ee1eb3f076d118
li x8, 0xdee02bea9e4a0bdc
fmv.d.x f13, x8
li x8, 0x8348345dfbec5813
fmv.d.x f14, x8
li x8, 0xb4abf98dcfb3dce5
fmv.d.x f15, x8
li x8, 0x1eed26bec86b2a4a
fmv.d.x f16, x8
li x8, 0x503dc661bc0e824d
fmv.d.x f17, x8
li x8, 0xe6b7bce3f3032fc0
fmv.d.x f18, x8
li x8, 0x78c0f92025199f3e
fmv.d.x f19, x8
li x8, 0xc6c90fa44f6da953
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5dc2456db7d6f0a
sd x10, 0(x9)
li x10, 0xbc9343a489c0a945
sd x10, 8(x9)
li x10, 0x2c798a9f9e03bccc
sd x10, 16(x9)
li x10, 0xc7deb041ef5324f0
sd x10, 24(x9)
li x10, 0x67a24a1d846f76bf
sd x10, 32(x9)
li x10, 0x2903c40fce3a57b0
sd x10, 40(x9)
li x10, 0x7df65187f1937de8
sd x10, 48(x9)
li x10, 0x25eed6c7c450d14c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x16
li x12, 2415919048
fld f18, 16(x12)
csrrs x17, fflags, x0
flt.d x17, f17, f17
csrrs x13, fflags, x0
fcvt.s.d f16, f19, rdn
csrrs x20, fflags, x0
li x13, 1
csrrs x18, frm, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x17, x15
c.addi16sp sp, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x18, x19
fence.i
xori x15, x15, 547
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x17
fcvt.s.wu f18, x16, rup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x15, 28
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 27
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x16, x13
c.sub x13, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x16, 41
c.srai x15, 13
fleq.d x14, f15, f17
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x15, x16, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x16
sll x20, x20, x13
slli x14, x13, 58
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fmul.d f16, f19, f20, rup
csrrs x19, fflags, x0
fmul.s f19, f15, f13, dyn
csrrs x13, fflags, x0
fence.i
divw x14, x18, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x19, x16
fence.i
srliw x19, x20, 9
fcvt.s.d f18, f15, rdn
csrrs x20, fflags, x0
fence.i
fsqrt.s f16, f14, rmm
csrrs x20, fflags, x0
fcvt.wu.d x13, f18, dyn
csrrs x15, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmul.d f17, f17, f19, rup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x19
fence.i
addw x15, x20, x15
fence.i
fnmadd.s f18, f20, f19, f15, rup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x13, x16
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 1(x12)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x20, x17
lui x14, 913408
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x18, x14
fnmadd.s f14, f17, f18, f13, rdn
csrrs x13, fflags, x0
feq.d x14, f14, f13
csrrs x18, fflags, x0
fnmadd.d f15, f15, f13, f16, rup
csrrs x15, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x17, -9096537061401967297
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrs x17, time, x17
fence.i
feq.d x18, f15, f13
csrrs x19, fflags, x0
c.lui x19, 0xfffe9
fdiv.d f13, f14, f14, dyn
csrrs x18, fflags, x0
fsgnj.s f14, f18, f16
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x14, f15, dyn
csrrs x15, fflags, x0
fltq.s x13, f18, f13
csrrs x17, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 2(x12)
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 10(x10)
csrrs x20, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x9)
li x9, 2415919054
lb x20, 5(x9)
slliw x13, x20, 26
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x16, x18
froundnx.d f18, f17, rtz
csrrs x19, fflags, x0
fcvt.d.wu f14, x17
csrrs x17, fflags, x0
froundnx.s f17, f13, rup
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x14, f15, f15
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0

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