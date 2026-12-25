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
li x13, 0x618ec8cc0517b29e
li x14, 0x699c9993ad78408c
li x15, 0xa4716c69aba151c
li x16, 0x3f68f2f33581ae4d
li x17, 0xa50fc567cc73ad25
li x18, 0x63062f93401a4cf3
li x19, 0xd7c0e6134e254f5e
li x20, 0xd0fcf093bc1454de
li x8, 0x771a57311b7e4371
fmv.d.x f13, x8
li x8, 0xf1eea81db1202621
fmv.d.x f14, x8
li x8, 0x2a488454586e5b01
fmv.d.x f15, x8
li x8, 0x619fff29fef99bf0
fmv.d.x f16, x8
li x8, 0xb37fb5daed117e14
fmv.d.x f17, x8
li x8, 0x45ec2982ad14648e
fmv.d.x f18, x8
li x8, 0xa1fe50034aca9e6a
fmv.d.x f19, x8
li x8, 0x11074b61ec915a88
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2f2ac54799145003
sd x10, 0(x9)
li x10, 0xb14c4f9fe2e8db56
sd x10, 8(x9)
li x10, 0x6b583eb130b183f0
sd x10, 16(x9)
li x10, 0x74da06f3bc021f57
sd x10, 24(x9)
li x10, 0x514dc4822735a248
sd x10, 32(x9)
li x10, 0x1410644f3cd5215
sd x10, 40(x9)
li x10, 0x305146e63b994377
sd x10, 48(x9)
li x10, 0x4205bc3563ab7856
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
fsgnjn.d f17, f16, f19
csrrs x17, fflags, x0
li x2, 2415919069
c.swsp x17, 16(sp)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
andi x16, x18, 1291
c.slli x18, 35
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x18, f20, f17
csrrs x20, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 5(x11)
csrrwi x15, dcsr, 17
fcvt.s.wu f19, x13, dyn
csrrs x19, fflags, x0
li x12, 2415919038
c.ld x14, 16(x12)
li x8, 2415919067
lbu x13, 8(x8)
li x19, 2857529830710474802
csrrs x19, mtval, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x13, 73
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x11)
froundnx.s f16, f18, rtz
csrrs x19, fflags, x0
fmax.d f18, f19, f18
csrrs x15, fflags, x0
c.and x14, x15
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x13, x15
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x13
fence.i
fence.tso
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
li x9, 2415919054
c.lw x14, 8(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x18, 1011712
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x14
sltu x13, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
remw x16, x14, x14
fadd.d f13, f16, f14, rtz
csrrs x14, fflags, x0
fdiv.s f16, f14, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919032
lb x17, 10(x9)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 15(x9)
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.d.x f15, x19
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x13, x16, x16
fence.i
fnmadd.s f17, f15, f17, f17, dyn
csrrs x19, fflags, x0
fli.d f13, 256.0
csrrs x19, fflags, x0
li x10, 2415919053
fsw f20, 9(x10)
csrrs x15, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 13(x12)
fsgnj.s f13, f13, f16
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f15, f13, f13, f14, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f15, 0x1.0p-3
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x20, x17, x20
csrrci x17, mcause, 17
fence.i
fsub.d f13, f17, f14, rdn
csrrs x15, fflags, x0
li x2, 2415919070
c.sdsp x14, 8(sp)
fleq.d x20, f18, f14
csrrs x17, fflags, x0
lui x16, 487424
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x19
c.addi16sp sp, 16
divuw x20, x15, x16
li x2, 2415919036
c.sdsp x19, 8(sp)
xori x15, x15, 258
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x17, f13, f14
csrrs x14, fflags, x0
fsgnjn.d f13, f15, f13
csrrs x19, fflags, x0
fmv.w.x f20, x18
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x16
fmul.d f13, f17, f19, rtz
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsgnj.d f15, f19, f14
csrrs x13, fflags, x0
fence.i
c.ebreak
mulhsu x16, x16, x18
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 6(x8)
csrrs x19, fflags, x0
c.ebreak
fltq.s x15, f19, f14
csrrs x15, fflags, x0
fence.i
fcvt.s.wu f16, x17, dyn
csrrs x20, fflags, x0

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