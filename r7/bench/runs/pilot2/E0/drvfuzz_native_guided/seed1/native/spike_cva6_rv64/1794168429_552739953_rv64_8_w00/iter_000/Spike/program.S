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
li x13, 0x2851791eddf27ea5
li x14, 0xef340667b731339a
li x15, 0x81080ab97b709b2c
li x16, 0x709b77af90de7421
li x17, 0xa6e31a6be565f913
li x18, 0x8494d109b772e436
li x19, 0x9c98b08c8db8601b
li x20, 0x88215bbcac20d1c5
li x8, 0xb225c6916b2cbf04
fmv.d.x f13, x8
li x8, 0x7ccfc43ea3698bdf
fmv.d.x f14, x8
li x8, 0x6564971a0f3355bb
fmv.d.x f15, x8
li x8, 0xd487192880387ea5
fmv.d.x f16, x8
li x8, 0x62e7594f7a54d98d
fmv.d.x f17, x8
li x8, 0x72e0705d1a1a7a07
fmv.d.x f18, x8
li x8, 0x420000cc2dc0f826
fmv.d.x f19, x8
li x8, 0x9c5db09383ff252d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd8b33810ba4f1dad
sd x10, 0(x9)
li x10, 0x1d9a3d6a076c1dd7
sd x10, 8(x9)
li x10, 0x58eec3037946e6e5
sd x10, 16(x9)
li x10, 0x8adafdb45aa8fe31
sd x10, 24(x9)
li x10, 0x787d36c305e2004
sd x10, 32(x9)
li x10, 0x1f4ab1c3e91b7b60
sd x10, 40(x9)
li x10, 0xcf22251922f9c667
sd x10, 48(x9)
li x10, 0xcbe44964b6e310dd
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
fclass.d x16, f20
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, -9
fcvt.s.d f19, f18, dyn
csrrs x16, fflags, x0
fleq.s x16, f13, f16
csrrs x13, fflags, x0
fcvt.wu.s x15, f13, rdn
csrrs x13, fflags, x0
c.lui x16, 0x1a
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 1(x9)
srli x13, x13, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919069
c.lw x14, 16(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fsgnjx.s f17, f15, f18
csrrs x15, fflags, x0
mulhsu x13, x15, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x19
li x13, 16045532894508435
csrrc x20, mtval, x13
c.addi16sp sp, 16
srliw x19, x14, 12
sub x17, x17, x16
remu x16, x20, x16
fmsub.d f15, f14, f15, f15, rmm
csrrs x16, fflags, x0
c.srai x15, 39
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x11)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
srai x17, x20, 59
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x12)
fle.s x18, f19, f19
csrrs x17, fflags, x0
slliw x15, x19, 5
slt x19, x20, x15
fleq.d x17, f19, f20
csrrs x18, fflags, x0
li x2, 2415919047
c.lwsp x14, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919070
fsd f16, 4(x12)
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
mulh x20, x15, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x17
fmv.x.d x13, f16
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2183003926826858388
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x14, dpc, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x16, x17, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 15
fleq.s x19, f16, f18
csrrs x18, fflags, x0
fmax.d f20, f16, f14
csrrs x16, fflags, x0
fcvt.lu.s x20, f19, dyn
csrrs x13, fflags, x0
andi x16, x14, 659
fnmadd.d f20, f17, f14, f13, rup
csrrs x18, fflags, x0
fence.i
fence.i
mulw x15, x17, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
mulh x20, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
srlw x19, x19, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fcvt.d.wu f18, x15
csrrs x16, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x13, x18
fmadd.d f18, f17, f14, f14, rmm
csrrs x20, fflags, x0
fence.i
fadd.s f19, f20, f18, rmm
csrrs x16, fflags, x0
fadd.s f20, f15, f15, dyn
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x15, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x17, fflags, x0
c.mv x18, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rdn
csrrs x19, fflags, x0
fleq.d x18, f18, f13
csrrs x17, fflags, x0
fmul.s f20, f20, f16, dyn
csrrs x20, fflags, x0
fence.i
fdiv.s f18, f20, f17, rne
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, rdn
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.d f20, f17, f18, rup
csrrs x20, fflags, x0
fltq.s x13, f13, f13
csrrs x20, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 22
fle.s x15, f16, f17
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup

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