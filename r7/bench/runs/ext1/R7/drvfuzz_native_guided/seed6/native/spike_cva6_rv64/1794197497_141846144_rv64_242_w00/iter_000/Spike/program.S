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
li x13, 0xab46ac8b483223e3
li x14, 0x1790ff1c062e22f9
li x15, 0x26dc6d9ad87f96d7
li x16, 0x8d7a71226e1cfb9e
li x17, 0x538e942f8afcc00b
li x18, 0xc40879beb97779b7
li x19, 0xdbc4fb0853940195
li x20, 0xb34e421736e002a3
li x8, 0x58fc4cf665612719
fmv.d.x f13, x8
li x8, 0x413440cd482a9eaf
fmv.d.x f14, x8
li x8, 0xd3d51867f19461b5
fmv.d.x f15, x8
li x8, 0x6bb98fda87a1dfff
fmv.d.x f16, x8
li x8, 0x41c867cd6f4204
fmv.d.x f17, x8
li x8, 0x528b10566bd41091
fmv.d.x f18, x8
li x8, 0x4c75184bf5c227d4
fmv.d.x f19, x8
li x8, 0xeb7de2baa159884e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb91394c72b388fe6
sd x10, 0(x9)
li x10, 0xac373c9addf43a1a
sd x10, 8(x9)
li x10, 0x1fabbb575d3931f5
sd x10, 16(x9)
li x10, 0x43559e62a84083f9
sd x10, 24(x9)
li x10, 0x22bf299a7715e2cb
sd x10, 32(x9)
li x10, 0x3a9ee3098fe5ef80
sd x10, 40(x9)
li x10, 0xe105656ec3091ee1
sd x10, 48(x9)
li x10, 0x52c5c5e1ed2f2df5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
fcvt.d.wu f18, x20
csrrs x15, fflags, x0
rem x20, x16, x14
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x13
fminm.d f19, f13, f14
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fmin.d f16, f17, f17
csrrs x17, fflags, x0
li x10, 2415919040
c.sw x14, 4(x10)
fmv.w.x f13, x15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f14, f13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 8436287933257544673
csrrw x16, mscratch, x19
fclass.s x16, f15
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, 28
div x14, x14, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x20
xor x19, x20, x14
fleq.s x14, f16, f18
csrrs x17, fflags, x0
fsub.s f18, f17, f15, dyn
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x19
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 16(x10)
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1494952300053914321
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrw x15, dscratch0, x16
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x11)
fleq.s x20, f13, f16
csrrs x15, fflags, x0
li x11, 2415919036
lwu x17, 9(x11)
fnmsub.d f20, f19, f18, f13, rne
csrrs x17, fflags, x0
c.addi x14, 29
fmsub.d f17, f13, f14, f13, dyn
csrrs x16, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x20, fflags, x0
c.srli x13, 43
srai x17, x19, 46
li x17, -2583392737520002254
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval, x17
li x2, 2415919037
c.sdsp x18, 0(sp)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f14, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
remuw x20, x20, x17
fmaxm.d f18, f18, f13
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
or x14, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.lu f14, x16, dyn
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x17
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 31
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.d f19, f19, f19
csrrs x19, fflags, x0
rem x15, x17, x18
c.addiw x13, -31
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x19
andi x17, x19, -883
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f13, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1635285049768348911 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -7331615995848308062 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.lu f17, x16, rmm
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.d f19, f19, f17
csrrs x19, fflags, x0
fleq.d x20, f20, f14
csrrs x18, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 7(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f18, f14, f18
csrrs x13, fflags, x0
fence.tso
mulhsu x18, x15, x13
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 7(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f20, 0x1.0p-8
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 9(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f15, f15, f13, f13, dyn
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x15, x15, 1023
sraiw x18, x17, 14
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrwi x18, fcsr, 25
csrrsi x19, instret, 15
fsub.s f13, f14, f20, dyn
csrrs x13, fflags, x0
fli.s f17, 1.5
csrrs x18, fflags, x0
fmadd.s f15, f14, f14, f19, dyn
csrrs x16, fflags, x0
fence.i
fcvt.w.d x16, f16, dyn
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f14, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli x18, x20, 19
li x2, 2415919048
c.swsp x14, 12(sp)
fsgnjx.d f20, f16, f16
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
sub x16, x18, x15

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