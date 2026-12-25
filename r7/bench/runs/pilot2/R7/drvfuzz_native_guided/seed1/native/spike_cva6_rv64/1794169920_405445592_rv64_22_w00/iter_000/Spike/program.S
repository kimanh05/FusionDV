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
li x13, 0xca2692baa7a09ff4
li x14, 0x900dd3df89067f2d
li x15, 0xff2919721d1e0cb3
li x16, 0x6a9931ec8ae383f0
li x17, 0xf18ed2b6b3297d83
li x18, 0xb4e0600010c7dc23
li x19, 0xd7c3805c4d2acd31
li x20, 0x3d9a1281558a7fcb
li x8, 0x852db578326c8f89
fmv.d.x f13, x8
li x8, 0x649585625649168c
fmv.d.x f14, x8
li x8, 0x94a5f63bd4384c1d
fmv.d.x f15, x8
li x8, 0x9b19c8b1bb4032db
fmv.d.x f16, x8
li x8, 0xa78cc95f27b2fe1e
fmv.d.x f17, x8
li x8, 0x7db0a4586296d0d4
fmv.d.x f18, x8
li x8, 0xfbca5d71b131c45b
fmv.d.x f19, x8
li x8, 0xbce08903f59b075
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x34ab928dfa4d9604
sd x10, 0(x9)
li x10, 0xe7e017203bb17371
sd x10, 8(x9)
li x10, 0x463681cf52ab2f7e
sd x10, 16(x9)
li x10, 0x4b096c01bc1c5da4
sd x10, 24(x9)
li x10, 0x770df194e8b3be90
sd x10, 32(x9)
li x10, 0x15d2803f04320fb3
sd x10, 40(x9)
li x10, 0x877605bf0d774bec
sd x10, 48(x9)
li x10, 0xd915f80fb0eaa0dc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x16, time, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x16, f14
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x19, fflags, x0
mulhu x18, x13, x19
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 2(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x14, fflags, x0
fltq.s x19, f16, f18
csrrs x14, fflags, x0
addi x14, x20, 99
fence.i
rem x16, x17, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x19
fmax.s f20, f17, f13
csrrs x15, fflags, x0
fclass.s x13, f17
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x13, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x13
c.lui x17, 0xfffe5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x17, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x15
c.nop
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x18, f20, rup
csrrs x15, fflags, x0
fcvt.s.lu f16, x20, rtz
csrrs x15, fflags, x0
fdiv.s f13, f18, f16, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
sltiu x17, x19, 1133
fleq.s x15, f14, f17
csrrs x18, fflags, x0
li x11, 2415919071
c.ld x15, 8(x11)
fence.i
fence.i
c.addi16sp sp, 16
fence.i
c.add x19, x18
fence.i
c.andi x14, 12
xor x20, x15, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x20
c.and x15, x15
fcvt.l.s x17, f13, rup
csrrs x20, fflags, x0
fleq.d x20, f16, f18
csrrs x18, fflags, x0
remw x19, x13, x15
fcvt.wu.d x18, f18, dyn
csrrs x15, fflags, x0
fence.i
li x8, 2415919043
lb x15, 14(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rdn
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
addiw x15, x15, 1864
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x16
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x13, x13, x17
li x10, 2415919050
sh x19, 4(x10)
fcvtmod.w.d x17, f13, rtz
csrrs x13, fflags, x0
li x15, 28
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, fflags, x15
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x20, f19
csrrs x13, fflags, x0
sraiw x17, x19, 3
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x15, x19, -1539
li x12, 2415919045
sw x15, 9(x12)
fleq.d x19, f16, f13
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x18, x20
fence.i
c.li x18, 24
c.sub x14, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rmm
csrrs x18, fflags, x0
feq.d x15, f20, f17
csrrs x20, fflags, x0
csrrci x16, cycle, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x19
fcvt.lu.s x19, f19, rdn
csrrs x18, fflags, x0
xori x14, x19, 789
fli.d f16, 4.0
csrrs x15, fflags, x0
fence.i
fminm.s f14, f20, f17
csrrs x14, fflags, x0
mul x18, x14, x20
lui x18, 73728
sltu x20, x18, x14
slt x16, x15, x16
li x2, 2415919055
c.sdsp x16, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.d f16, f16, f19, rtz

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