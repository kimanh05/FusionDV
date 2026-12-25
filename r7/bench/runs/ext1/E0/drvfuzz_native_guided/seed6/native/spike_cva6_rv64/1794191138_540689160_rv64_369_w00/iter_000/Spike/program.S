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
li x13, 0x643fa4fa7655bdfd
li x14, 0xd46e85ee82127b7
li x15, 0xb974afb9c4b9a508
li x16, 0xddfb2fc657c2dd25
li x17, 0x246d93c150d59853
li x18, 0xfd9bda4bc7ecd33f
li x19, 0x9d36bd6cab78cffa
li x20, 0x1b5de42fa42beb25
li x8, 0xaefcabec5b3c2785
fmv.d.x f13, x8
li x8, 0x52759baa339f6a45
fmv.d.x f14, x8
li x8, 0xc857c63716c07911
fmv.d.x f15, x8
li x8, 0x538b0ccc99ba9a69
fmv.d.x f16, x8
li x8, 0xb3514e1fb9d86272
fmv.d.x f17, x8
li x8, 0xb260bb6254f7fdfb
fmv.d.x f18, x8
li x8, 0x90a2019b2b80babf
fmv.d.x f19, x8
li x8, 0x3aefd018945946a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x52e4c88c14f75051
sd x10, 0(x9)
li x10, 0xea105e7b0e2f51a6
sd x10, 8(x9)
li x10, 0x5496b15589563d3b
sd x10, 16(x9)
li x10, 0xe96c92cc2381c258
sd x10, 24(x9)
li x10, 0x2bbc6621fc3a3a56
sd x10, 32(x9)
li x10, 0xdfbe7b12ae75be9d
sd x10, 40(x9)
li x10, 0x829c5c60f17c783d
sd x10, 48(x9)
li x10, 0x58cfbffb46b22ce3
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
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 14(x8)
li x12, 2415919048
flw f13, 5(x12)
csrrs x19, fflags, x0
srliw x20, x16, 21
remw x13, x15, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x16, x20
fmul.d f18, f20, f20, dyn
csrrs x19, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x13
fmadd.d f13, f20, f19, f20, rne
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x15
remw x20, x17, x20
fsgnjn.d f15, f18, f18
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x18, x19, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x17, dscratch1, 25
mul x19, x16, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x19
divw x17, x13, x20
fmaxm.d f19, f14, f16
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x13, rtz
csrrs x19, fflags, x0
fence.i
li x15, 6908028495707639727
csrrc x15, mtval2, x15
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x20
fcvt.lu.s x19, f17, rdn
csrrs x19, fflags, x0
fnmadd.d f20, f16, f20, f15, rup
csrrs x17, fflags, x0
c.andi x13, -28
fence.i
csrrci x17, fcsr, 10
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x19
fence.i
c.srli x13, 44
fleq.s x15, f16, f16
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f13, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
addi x18, x17, 334
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x16, 9
fleq.s x16, f20, f16
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
sllw x13, x19, x14
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x12)
li x10, 2415919071
c.lw x15, 0(x10)
flt.s x20, f17, f17
csrrs x18, fflags, x0
fcvt.w.s x17, f13, rmm
csrrs x19, fflags, x0
fence.i
fence.i
fence.i
li x2, 2415919049
c.lwsp x14, 0(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 48
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
fli.d f20, 1.75
csrrs x15, fflags, x0
fcvt.l.s x18, f15, rtz
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 16(x12)
csrrs x19, fflags, x0
fcvt.d.lu f13, x20, rne
csrrs x14, fflags, x0
fleq.s x14, f19, f14
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x13, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sub x14, x17, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, rmm
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fence.i
c.ebreak
li x17, 0 # SDModel boundary_value: integer boundary operand
or x15, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1213063719552200452
csrrc x17, dscratch1, x13
fsgnj.d f14, f14, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f20, f17, f19, rmm
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
li x15, -4300497605998384560
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x19, dpc, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x15
fminm.d f16, f17, f17
csrrs x16, fflags, x0
li x18, 1657849697548691927
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x16, dscratch1, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x14, x16
fmin.s f20, f13, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x11, 2415919042
c.sw x14, 0(x11)
li x9, 2415919047
lwu x19, 15(x9)
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 9(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f19, f18, f17
csrrs x18, fflags, x0
fltq.d x15, f18, f13
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, dyn # Post data-sensitive cleanup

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