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
li x13, 0xd740031f594c0c11
li x14, 0x754dfefe56fba67
li x15, 0x8936e5b260d52d28
li x16, 0xe7a37de8805642db
li x17, 0xf7a1ee226e2b79c4
li x18, 0x3ba21901879f73b5
li x19, 0x6ab0b0738a971de5
li x20, 0x5b9c2e09d52a2ce9
li x8, 0xfcbd2dfa259756a0
fmv.d.x f13, x8
li x8, 0xad82a59bba7aa5fd
fmv.d.x f14, x8
li x8, 0x3df2c6c10d83aef7
fmv.d.x f15, x8
li x8, 0x5cc63a7c40415f0b
fmv.d.x f16, x8
li x8, 0xa9a05c2281893988
fmv.d.x f17, x8
li x8, 0x1b2271287f30882a
fmv.d.x f18, x8
li x8, 0x3457912ef40fe010
fmv.d.x f19, x8
li x8, 0xe3ebed179eebcd1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3af7cee38bb964e6
sd x10, 0(x9)
li x10, 0x45d4c876419baf0e
sd x10, 8(x9)
li x10, 0x62e732016bded7e6
sd x10, 16(x9)
li x10, 0x2d4498c9e85026b7
sd x10, 24(x9)
li x10, 0x19693fe9edfb74b2
sd x10, 32(x9)
li x10, 0x9ecb9264a6453e8c
sd x10, 40(x9)
li x10, 0xe912c809994f82d6
sd x10, 48(x9)
li x10, 0xc1cbc141302901a1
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
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x14
fcvt.wu.s x20, f18, dyn
csrrs x20, fflags, x0
fmul.s f13, f14, f18, rtz
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x16, x20, x15
c.addw x13, x14
fmv.x.w x15, f17
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x19, x20, x19
li x10, 2415919068
lwu x15, 14(x10)
li x9, 2415919058
fsw f18, 15(x9)
csrrs x16, fflags, x0
flt.s x14, f13, f19
csrrs x20, fflags, x0
c.sub x14, x13
li x18, 8686279559915469015
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrw x17, mscratch, x18
fmaxm.d f20, f14, f19
csrrs x14, fflags, x0
fence.i
li x9, 2415919072
lh x13, 11(x9)
li x2, 2415919044
c.ldsp x16, 8(sp)
li x20, -9223372036854775802
csrrs x19, mcause, x20
fmsub.s f15, f14, f14, f16, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x15
fmadd.s f20, f16, f15, f17, rdn
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x16, x20, x13
sll x16, x14, x14
mulhsu x15, x20, x19
li x2, 2415919034
c.lwsp x17, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f13, f19, f18, f13, rtz
csrrs x17, fflags, x0
c.lui x16, 0x1a
fsgnjn.s f20, f14, f14
csrrs x16, fflags, x0
fence.i
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnjx.s f18, f18, f19
csrrs x16, fflags, x0
div x15, x15, x20
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 9(x11)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x15, 0xffff8
fclass.s x19, f14
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x13, x14
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x14, 1592
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x9)
mulhu x17, x18, x13
fleq.d x14, f15, f18
csrrs x19, fflags, x0
fcvt.l.d x18, f15, rne
csrrs x19, fflags, x0
li x10, 2415919032
fsd f17, 14(x10)
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x20, x20, x16
fcvt.s.d f18, f20, rtz
csrrs x13, fflags, x0
fcvt.l.s x14, f14, rtz
csrrs x14, fflags, x0
c.li x19, -10
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
fminm.d f17, f16, f14
csrrs x13, fflags, x0
fli.d f17, 0.25
csrrs x17, fflags, x0
fleq.d x16, f17, f14
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x14
li x2, 2415919070
c.sdsp x17, 16(sp)
li x20, 30
csrrw x19, fflags, x20
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f14, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919034
fsw f15, 7(x9)
csrrs x15, fflags, x0
fence.i
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x13, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x15, x15
fle.s x15, f20, f17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x16, x16, 8
fence.i
fmax.d f18, f13, f20
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f17, f14, f19, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x10, 2415919041
sd x16, 4(x10)
addi x20, x15, -1062
fence.i
fcvt.l.d x16, f20, rne
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmadd.s f15, f16, f19, f19, dyn
csrrs x19, fflags, x0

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