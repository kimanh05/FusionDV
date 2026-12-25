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
li x13, 0x5f1dd12d64e3b8e3
li x14, 0x85b3252da3189a98
li x15, 0x4a4363b04d1413a
li x16, 0xbfb8daa3176fd742
li x17, 0x6dc9e189a88c39af
li x18, 0xb36e277831b631c7
li x19, 0xc5a1c2c1169e7c27
li x20, 0x4eff6e56ffb4b31b
li x8, 0x9b31ee837f5e4c66
fmv.d.x f13, x8
li x8, 0x828dd8fd6e654a8e
fmv.d.x f14, x8
li x8, 0x7411b744959c9491
fmv.d.x f15, x8
li x8, 0xe6aa754b70b1dfe5
fmv.d.x f16, x8
li x8, 0x6054389a2b8f7286
fmv.d.x f17, x8
li x8, 0x644b43a65ea990c0
fmv.d.x f18, x8
li x8, 0xbbc13c24c282416
fmv.d.x f19, x8
li x8, 0x445f7b49583124bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbfdd25f1bdcc1451
sd x10, 0(x9)
li x10, 0x1ffd6bf6f57ba15a
sd x10, 8(x9)
li x10, 0x581e1d76aba5182c
sd x10, 16(x9)
li x10, 0x1cb342522ba6ea6a
sd x10, 24(x9)
li x10, 0x6495ace2a14bd4f6
sd x10, 32(x9)
li x10, 0x9988bd5b289682d7
sd x10, 40(x9)
li x10, 0x90e4a4b86c0ecc1b
sd x10, 48(x9)
li x10, 0x9c112f6eeda914a6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 20
fence.i
rem x15, x15, x17
li x2, 2415919050
c.swsp x20, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f14, f15, f20
csrrs x16, fflags, x0
mul x18, x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
fcvt.wu.s x19, f14, dyn
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 5(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x20, x18
fence.i
fsgnjx.d f17, f18, f18
csrrs x17, fflags, x0
fltq.d x16, f20, f13
csrrs x13, fflags, x0
fmadd.d f20, f15, f19, f17, rtz
csrrs x19, fflags, x0
li x11, 2415919057
ld x20, 14(x11)
rem x18, x14, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
addw x14, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
fcvtmod.w.d x18, f17, rtz
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x19, x14, x15
fence.i
fcvt.s.l f16, x16, dyn
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, dyn
csrrs x15, fflags, x0
c.xor x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5656373857517503721 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8830465762865156431 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
sll x19, x20, x20
li x11, 2415919058
lw x18, 4(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x13, x14, x20
fsgnjx.d f20, f19, f20
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 4(x10)
li x12, 2415919056
lwu x14, 5(x12)
li x12, 2415919055
flw f15, 10(x12)
csrrs x20, fflags, x0
srl x18, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x9)
li x2, 2415919067
c.sdsp x20, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.d f13, f19, dyn
csrrs x18, fflags, x0
subw x18, x20, x19
fence.i
li x2, 2415919051
c.ldsp x13, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 13(x11)
c.mv x14, x17
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 8(x9)
li x18, -6608428801818345954
csrrw x19, mtval, x18
fcvt.w.d x20, f18, rdn
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x14
divw x16, x14, x20
li x16, 1091054556
csrrw x20, dcsr, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsgnj.s f13, f14, f19
csrrs x18, fflags, x0
fsqrt.s f20, f20, dyn
csrrs x20, fflags, x0
li x12, 2415919049
flw f19, 9(x12)
csrrs x13, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.d f16, f14, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x17, x19
c.addi16sp sp, 16
sll x20, x17, x15
feq.s x13, f15, f16
csrrs x20, fflags, x0
fsgnj.d f15, f13, f13
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fmv.d.x f17, x14
csrrs x16, fflags, x0
srl x17, x16, x15
srai x20, x13, 22
fminm.d f19, f20, f20
csrrs x20, fflags, x0
fle.s x15, f17, f16
csrrs x18, fflags, x0
fence.i
li x10, 2415919046
c.lw x15, 12(x10)
fmin.s f17, f15, f17
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x16, x14
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x17, -745
c.mv x20, x15
fmadd.s f13, f16, f16, f14, rtz
csrrs x14, fflags, x0
fnmsub.d f16, f14, f20, f17, rne
csrrs x16, fflags, x0
li x8, 2415919039
lh x19, 4(x8)
remw x18, x18, x20
feq.d x14, f13, f18
csrrs x20, fflags, x0
fence.i
fcvt.d.lu f18, x19, dyn
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x16, x13
fsqrt.d f17, f17, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0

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