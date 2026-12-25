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
li x13, 0xdb4a0d56a7d27583
li x14, 0xee5ed791ae2a50dc
li x15, 0xb14c02dd3bf5e5a4
li x16, 0xc23d100fd28eff1d
li x17, 0x883fff93b5418f51
li x18, 0xc1b03e18709607d5
li x19, 0xea387956c583d1c4
li x20, 0x762db34bb2c0a1ed
li x8, 0x495a7b5e1ebde8bc
fmv.d.x f13, x8
li x8, 0xbdd07d5814cefb
fmv.d.x f14, x8
li x8, 0xa06a2814c33c4901
fmv.d.x f15, x8
li x8, 0x88ef790cd4e22d3a
fmv.d.x f16, x8
li x8, 0x66e3eef88e363532
fmv.d.x f17, x8
li x8, 0xca2dd12479413cf6
fmv.d.x f18, x8
li x8, 0xe1be6bf2553eac33
fmv.d.x f19, x8
li x8, 0x77655a8f40b2af20
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xce645f47ff004255
sd x10, 0(x9)
li x10, 0x83f2759ac4ed79b
sd x10, 8(x9)
li x10, 0xff5e52444e5099e7
sd x10, 16(x9)
li x10, 0x2c19cd436ea5ce3
sd x10, 24(x9)
li x10, 0xc142bbc438e3443f
sd x10, 32(x9)
li x10, 0xf375ba93eae2bf36
sd x10, 40(x9)
li x10, 0xf91db336d2b981ae
sd x10, 48(x9)
li x10, 0x4c3d2b355ed23579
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
srai x17, x18, 56
c.mv x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x16
fadd.d f20, f17, f20, dyn
csrrs x16, fflags, x0
fence.i
mulw x20, x14, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x19, x20
fnmsub.s f13, f15, f20, f20, rdn
csrrs x16, fflags, x0
fmul.d f19, f17, f15, dyn
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x15, x18, 44
li x10, 2415919058
lwu x13, 16(x10)
fmsub.s f20, f18, f18, f14, rne
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6596171073960515209 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 5400054939724062382 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x15, x19, x16
li x20, 102
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x15, fcsr, x20
mul x18, x18, x17
fence.i
csrrci x16, mtval, 12
fle.s x18, f14, f20
csrrs x14, fflags, x0
divw x17, x13, x19
fence.i
lui x13, 274432
sub x13, x19, x13
fminm.d f19, f18, f16
csrrs x20, fflags, x0
li x16, 1074468420
csrrs x16, dcsr, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 15(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.l f19, x19, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, dyn
csrrs x14, fflags, x0
fence.i
fltq.s x18, f16, f17
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, 13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fcvt.wu.d x18, f17, rtz
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x17
li x2, 2415919035
c.lwsp x13, 0(sp)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence iow, iow
fence.i
fnmsub.d f20, f17, f19, f18, rtz
csrrs x17, fflags, x0
li x12, 2415919057
fsd f18, 16(x12)
csrrs x19, fflags, x0
fsub.d f20, f13, f20, dyn
csrrs x13, fflags, x0
fadd.d f16, f16, f14, rdn
csrrs x16, fflags, x0
mulhsu x16, x18, x14
feq.s x16, f15, f15
csrrs x14, fflags, x0
divu x14, x13, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 26
fmin.d f19, f14, f16
csrrs x19, fflags, x0
fmul.s f17, f18, f14, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1047854017 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 422500492 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4873086755169863247 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f15, f20, f15
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x17, x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 310082221 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2851816893 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi16sp sp, 16
li x2, 2415919038
c.lwsp x16, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
srai x18, x15, 47
li x8, 2415919036
sb x20, 13(x8)
rem x15, x16, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x18, x19
fnmadd.s f19, f18, f17, f18, rmm
csrrs x19, fflags, x0
c.srli x15, 17
li x9, 2415919038
lbu x16, 16(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x17, f20
csrrs x15, fflags, x0
add x20, x13, x18
sltiu x14, x16, -1634
fcvt.s.l f18, x16, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.d x14, f20, f19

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