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
li x13, 0xcd0b34c46be2d23
li x14, 0x1175c3afad760d4c
li x15, 0x677b098d642692c5
li x16, 0x8232abe50aa90493
li x17, 0x94c982742300b7c5
li x18, 0xe0e7a59e54460333
li x19, 0xf56eeb4587ed2a6
li x20, 0xefa30bb2b1d83ab4
li x8, 0xf493e5c39c1578ad
fmv.d.x f13, x8
li x8, 0xf8a9011d6c1e4c52
fmv.d.x f14, x8
li x8, 0xcfca6145fe855f91
fmv.d.x f15, x8
li x8, 0xefcfc5cff352d788
fmv.d.x f16, x8
li x8, 0x17f2a190ff81fc0e
fmv.d.x f17, x8
li x8, 0xdb53f7a565c3cb33
fmv.d.x f18, x8
li x8, 0x276b33d68a23d087
fmv.d.x f19, x8
li x8, 0x66d8a3de51556181
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb58b89a8b67b69ac
sd x10, 0(x9)
li x10, 0x4af653b70c31d729
sd x10, 8(x9)
li x10, 0x98d4ee9283764d24
sd x10, 16(x9)
li x10, 0x43e6ee70a8df2442
sd x10, 24(x9)
li x10, 0xdff8c88604e82b89
sd x10, 32(x9)
li x10, 0x9543b13a720daae5
sd x10, 40(x9)
li x10, 0x17580eb480c9e69c
sd x10, 48(x9)
li x10, 0x136db36ba66859d5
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
c.li x18, -1
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x15, x13
remw x18, x20, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x9)
froundnx.s f13, f14, rmm
csrrs x17, fflags, x0
fence.i
slti x18, x19, 1702
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x13
fminm.d f17, f15, f16
csrrs x20, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x13, x18
froundnx.s f19, f15, rup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x18, x20
fmsub.s f15, f15, f18, f18, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f15, f15, f16
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919042
lhu x14, 9(x12)
li x2, 2415919064
c.lwsp x17, 12(sp)
fadd.d f15, f17, f13, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, rdn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, -25
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919069
lbu x17, 0(x9)
fmaxm.d f13, f17, f14
csrrs x13, fflags, x0
mulh x18, x14, x15
fmin.d f13, f19, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.s f18, f20, dyn
csrrs x13, fflags, x0
c.li x16, -8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x15
mulhsu x16, x16, x19
li x2, 2415919056
c.swsp x13, 8(sp)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 12(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 9(x10)
remuw x17, x16, x17
c.andi x14, -9
fmul.d f19, f20, f15, rmm
csrrs x19, fflags, x0
fence.i
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 30
fsub.d f19, f13, f14, dyn
csrrs x20, fflags, x0
fence.i
andi x16, x16, 306
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x13, x16, x18
mulh x20, x20, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f13, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x17
fsgnj.s f13, f20, f17
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x16, x16, x13
li x16, 94
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, fcsr, x16
fltq.s x20, f13, f13
csrrs x13, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 9
fsgnjx.d f13, f13, f13
csrrs x19, fflags, x0
fsgnjx.s f19, f17, f15
csrrs x19, fflags, x0
or x18, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2177035314 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 376851325 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.lu f18, x18, dyn
csrrs x16, fflags, x0
csrrwi x17, dscratch1, 1
fmv.w.x f17, x18
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x17, 1107
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2640254379696523612
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrs x15, dpc, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f20, f15, f13, dyn
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -4698109366336977709
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x17, mscratch, x20
fence.i
rem x19, x16, x15
srlw x17, x14, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
slti x17, x14, 1171
c.mv x18, x13
fence.i
c.li x20, -13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -838084423292677337 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -8646639708740849410 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x13, x14
fmul.s f19, f13, f19, rup
csrrs x14, fflags, x0
li x8, 2415919042
sb x16, 11(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup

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