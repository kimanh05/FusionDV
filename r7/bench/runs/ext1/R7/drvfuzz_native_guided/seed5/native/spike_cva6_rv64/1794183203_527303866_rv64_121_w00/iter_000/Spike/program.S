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
li x13, 0x6a8ba7a820c86c6c
li x14, 0x50240e0181b1cf84
li x15, 0xc85773d48a0452a5
li x16, 0x7ed127990e4bd638
li x17, 0xa547af69216b0214
li x18, 0x21e007a69960d71d
li x19, 0xe9bb66dbe0ad402c
li x20, 0x1dfa637698986fed
li x8, 0x22786eb59de5c9aa
fmv.d.x f13, x8
li x8, 0x16f69f8e59dc7ba3
fmv.d.x f14, x8
li x8, 0x8454e3a16cab16e2
fmv.d.x f15, x8
li x8, 0xe70beb28ac661639
fmv.d.x f16, x8
li x8, 0x7c745c4e45eedabb
fmv.d.x f17, x8
li x8, 0x24d129ed550f9be8
fmv.d.x f18, x8
li x8, 0x4e65ee5f0f6a89c1
fmv.d.x f19, x8
li x8, 0xc9a0868a063a12c6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1d0551d652fce16f
sd x10, 0(x9)
li x10, 0x73981a66e52a4cbb
sd x10, 8(x9)
li x10, 0xd83b32464ad21876
sd x10, 16(x9)
li x10, 0xf625c061673c2463
sd x10, 24(x9)
li x10, 0xea5448f551dae197
sd x10, 32(x9)
li x10, 0xb63ecedd4393fea3
sd x10, 40(x9)
li x10, 0x33ff98ad6fea8916
sd x10, 48(x9)
li x10, 0x18409e187a624462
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 657765212 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3934150170 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x14, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x13, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 8(x11)
csrrs x20, fflags, x0
fmv.d.x f18, x14
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mul x20, x13, x16
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x16, x13, x18
mul x20, x15, x13
remuw x18, x16, x17
fence.i
sllw x16, x18, x14
c.addi16sp sp, 16
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x13, x17, x17
fcvt.wu.d x13, f14, dyn
csrrs x18, fflags, x0
c.add x19, x17
subw x13, x16, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 2(x9)
c.or x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f16, f18, f17
csrrs x19, fflags, x0
remu x18, x13, x16
divw x17, x20, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x13
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x18, f19
csrrs x16, fflags, x0
fcvt.w.s x15, f20, rmm
csrrs x16, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fmaxm.d f19, f14, f17
csrrs x15, fflags, x0
subw x13, x20, x15
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x13, 48
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, 3
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x19, x16
li x12, 2415919040
flw f13, 6(x12)
csrrs x19, fflags, x0
fsgnj.d f17, f15, f20
csrrs x14, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x19
fence.tso
c.add x15, x20
fcvt.s.lu f20, x17, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919068
sd x13, 9(x9)
fnmadd.d f18, f15, f19, f17, rmm
csrrs x14, fflags, x0
fnmadd.s f16, f19, f15, f15, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 7(x10)
csrrs x13, fflags, x0
rem x13, x13, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 8(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x16, 43
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f14, f20, f13
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -8352320416100162449 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -6646033760403131880 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x16, x19, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
andi x15, x14, -755
fnmadd.s f15, f18, f14, f16, dyn
csrrs x19, fflags, x0
fcvt.lu.d x16, f20, rup
csrrs x20, fflags, x0
li x8, 2415919061
lhu x18, 12(x8)
fnmsub.d f20, f14, f14, f16, rtz
csrrs x18, fflags, x0
li x8, 2415919059
sw x20, 10(x8)
fmv.w.x f19, x18
csrrs x20, fflags, x0
fmax.d f13, f18, f19
csrrs x16, fflags, x0
fence.i
fence.i
fcvt.s.w f18, x17, rmm
csrrs x16, fflags, x0
fsub.d f15, f19, f13, rmm
csrrs x15, fflags, x0
fltq.s x20, f14, f16
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
fence.i
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 6(x12)
fsgnj.d f17, f20, f15
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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