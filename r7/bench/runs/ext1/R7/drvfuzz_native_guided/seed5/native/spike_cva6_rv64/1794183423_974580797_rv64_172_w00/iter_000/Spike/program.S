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
li x13, 0x83fd0efad62fc8ea
li x14, 0x49d87f1c55f26d7e
li x15, 0xad5026b6155cd5d0
li x16, 0xb31ec3534b1b2190
li x17, 0x60914501e4c9f5c9
li x18, 0x46bc10178fa5b685
li x19, 0xe67b00258873e8cf
li x20, 0x161e378744dc0262
li x8, 0x286823e827cfa8d9
fmv.d.x f13, x8
li x8, 0x415755e65f2a0757
fmv.d.x f14, x8
li x8, 0xdd65ad70a90dc597
fmv.d.x f15, x8
li x8, 0x94708cc6cb3ae81c
fmv.d.x f16, x8
li x8, 0x1cd40a8c3f83d670
fmv.d.x f17, x8
li x8, 0x9411c221e24a013f
fmv.d.x f18, x8
li x8, 0x622c703f6571ec5a
fmv.d.x f19, x8
li x8, 0x3118cebb61bff191
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x233839c6cbdeb4c0
sd x10, 0(x9)
li x10, 0xb4d74ab457c2c9cb
sd x10, 8(x9)
li x10, 0xb112fd5e500854cf
sd x10, 16(x9)
li x10, 0xcb68028c3469cf75
sd x10, 24(x9)
li x10, 0x4f8a8d1119a60420
sd x10, 32(x9)
li x10, 0x821302d5e062671f
sd x10, 40(x9)
li x10, 0xd777ddff33cb0ed4
sd x10, 48(x9)
li x10, 0x7d80304e565fe569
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
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x17, x13, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x20
srliw x17, x13, 0
fle.d x20, f13, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x9, 2415919067
c.sd x15, 0(x9)
fence.i
fcvt.w.s x18, f13, dyn
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
c.andi x14, -1
fence.i
fsgnjx.s f18, f18, f20
csrrs x16, fflags, x0
li x11, 2415919070
ld x20, 9(x11)
li x11, 2415919034
lh x17, 4(x11)
xor x19, x20, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x18
fadd.d f16, f13, f19, dyn
csrrs x16, fflags, x0
fence.i
fmax.d f15, f18, f19
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x19
remu x15, x19, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f19, f15, f15
csrrs x13, fflags, x0
csrrsi x16, fflags, 12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x15, dscratch0, 17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x15, 54
fmul.d f14, f18, f14, rup
csrrs x19, fflags, x0
li x12, 2415919065
c.ld x14, 0(x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
mulw x15, x17, x13
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 60
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919043
c.ldsp x20, 16(sp)
fcvt.s.w f15, x13, dyn
csrrs x17, fflags, x0
c.add x18, x17
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 9(x11)
fclass.d x20, f16
csrrs x20, fflags, x0
c.srli x13, 30
fcvt.wu.d x14, f18, dyn
csrrs x13, fflags, x0
fsqrt.s f13, f18, rne
csrrs x18, fflags, x0
li x10, 2415919041
flw f20, 16(x10)
csrrs x14, fflags, x0
fmax.d f15, f16, f20
csrrs x13, fflags, x0
c.ebreak
fmax.d f16, f14, f19
csrrs x18, fflags, x0
li x9, 2415919048
ld x18, 11(x9)
fle.s x17, f13, f16
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x18, 24
fence.i
divw x14, x17, x18
fmaxm.s f16, f15, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x16, x17, x17
fence.i
fsgnjn.d f18, f20, f20
csrrs x13, fflags, x0
srliw x15, x14, 5
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fcvt.s.wu f16, x18, rmm
csrrs x16, fflags, x0
fcvtmod.w.d x17, f18, rtz
csrrs x15, fflags, x0
fadd.s f14, f20, f13, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 15(x11)
fence.i
div x18, x13, x13
fmv.x.d x13, f15
csrrs x17, fflags, x0
divuw x19, x19, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 813349590 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3688439153 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x13, f18
csrrs x20, fflags, x0
slti x17, x14, 2040
fcvt.d.wu f17, x13
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x17, x13, x14
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x16
fence.i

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