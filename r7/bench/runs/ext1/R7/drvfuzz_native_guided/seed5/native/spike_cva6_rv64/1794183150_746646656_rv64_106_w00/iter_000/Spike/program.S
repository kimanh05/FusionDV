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
li x13, 0x9032caeffc3c64ec
li x14, 0x8524b27f231f7e5e
li x15, 0x3ded496795e95487
li x16, 0xa98ab4c7b4f8963c
li x17, 0x19ef5f5b0b552f3a
li x18, 0xe48d85f47f672ca4
li x19, 0x216615f3c78a5bff
li x20, 0x2487b0b9ebca8981
li x8, 0x6c52faf8c5349dbd
fmv.d.x f13, x8
li x8, 0x39ef2c6fec24d34
fmv.d.x f14, x8
li x8, 0xa584819856624739
fmv.d.x f15, x8
li x8, 0x300167c53773ea86
fmv.d.x f16, x8
li x8, 0x70ba7fb4f05da744
fmv.d.x f17, x8
li x8, 0x82994532e02bd440
fmv.d.x f18, x8
li x8, 0xce79e6e0eb7839bf
fmv.d.x f19, x8
li x8, 0x1c2963b6a4b7cb21
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfcf752403718c707
sd x10, 0(x9)
li x10, 0xd96a57491458a08e
sd x10, 8(x9)
li x10, 0xb3bea01723bd0285
sd x10, 16(x9)
li x10, 0xba58bba48b252069
sd x10, 24(x9)
li x10, 0x5d78f25200bdd1b5
sd x10, 32(x9)
li x10, 0x4b410ef318136230
sd x10, 40(x9)
li x10, 0x8a33d64a9a802eea
sd x10, 48(x9)
li x10, 0xd95b012561659e78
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x13, x16, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x15, fflags, x0
fnmadd.s f20, f20, f17, f19, rup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x19
fence.i
sll x19, x13, x18
li x8, 2415919044
ld x14, 10(x8)
li x2, 2415919042
c.ldsp x13, 16(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x15
fadd.d f13, f14, f18, rne
csrrs x18, fflags, x0
flt.s x13, f20, f13
csrrs x15, fflags, x0
fminm.d f18, f14, f15
csrrs x16, fflags, x0
fltq.d x15, f14, f19
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x19, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x17, x20
fcvt.lu.s x18, f18, rtz
csrrs x14, fflags, x0
fmadd.s f13, f13, f18, f17, dyn
csrrs x20, fflags, x0
csrrwi x14, mtval, 30
li x8, 2415919052
c.sd x15, 0(x8)
fsqrt.s f17, f17, rne
csrrs x18, fflags, x0
c.srai x14, 37
c.or x15, x15
fence.i
c.or x15, x15
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 4(x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x16, x17
fence.i
fround.d f17, f15, dyn
csrrs x17, fflags, x0
flt.s x18, f15, f15
csrrs x18, fflags, x0
fcvt.d.l f14, x17, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3029007553592472141 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3612345449481449058 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919040
c.sdsp x18, 8(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
fminm.s f16, f14, f14
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f17, x19, rup
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x12)
addi x14, x18, -395
fsgnjn.d f18, f20, f16
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x17
srli x17, x14, 36
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f13, f18, f20
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fmaxm.d f13, f20, f18
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x18, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
addw x13, x16, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x14, x17
fence.i
froundnx.s f14, f16, dyn
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srli x16, x18, 17
li x13, -58479007634586514
csrrs x17, mscratch, x13
c.li x15, -15
remw x20, x15, x14
fle.d x13, f20, f15
csrrs x17, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 2(x10)
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x20, x14, 55
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, dyn
csrrs x16, fflags, x0
mulh x17, x15, x18
li x9, 2415919057
ld x13, 9(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
div x15, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f13, f17, dyn
csrrs x19, fflags, x0
c.srai x13, 31
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x20, -32
c.addw x15, x15
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x14
c.slli x17, 11
csrrci x19, time, 1
c.ebreak
fmaxm.s f18, f18, f16
csrrs x19, fflags, x0
fence.i
flt.d x16, f18, f16
csrrs x17, fflags, x0
fcvt.d.w f19, x13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f14, f18, f15, dyn
csrrs x14, fflags, x0
fround.s f16, f16, rne
csrrs x15, fflags, x0
fmadd.s f14, f18, f16, f16, dyn
csrrs x19, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x16, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x20
fence.i
li x8, 2415919052
flw f17, 14(x8)
csrrs x15, fflags, x0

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