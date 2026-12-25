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
li x13, 0x18385e5a4e88e403
li x14, 0xc95c32217f5a5ceb
li x15, 0x5b0f996a4212d600
li x16, 0x4dbdef56d03a472d
li x17, 0xd1ae7ba2438b181a
li x18, 0xb36ad8532b7762f4
li x19, 0x23fe5c2587063c7b
li x20, 0x276cb68122e10fd3
li x8, 0x82b9b98b46e23dc7
fmv.d.x f13, x8
li x8, 0xf1ad381c824b4946
fmv.d.x f14, x8
li x8, 0x344afb05e0365589
fmv.d.x f15, x8
li x8, 0x19211835a2a3e68c
fmv.d.x f16, x8
li x8, 0x77d5835d5e01c5eb
fmv.d.x f17, x8
li x8, 0x3f1111d39896f8e1
fmv.d.x f18, x8
li x8, 0x9adbde91552cea29
fmv.d.x f19, x8
li x8, 0xab11af4bfc941794
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2620cedf8c66f8a
sd x10, 0(x9)
li x10, 0x14f200db08a9ed9e
sd x10, 8(x9)
li x10, 0x7ecd07980190b1ea
sd x10, 16(x9)
li x10, 0x7fad5bda8f9df6bf
sd x10, 24(x9)
li x10, 0x517fddadb74489d7
sd x10, 32(x9)
li x10, 0x4bfbbae7605b81c7
sd x10, 40(x9)
li x10, 0x8e325b60b73345f4
sd x10, 48(x9)
li x10, 0x84380fef7b230bc9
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
c.or x15, x14
li x2, 2415919059
c.lwsp x17, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x17, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 16(sp)
divu x15, x18, x14
fence.i
rem x15, x13, x17
fsgnjx.d f15, f16, f15
csrrs x20, fflags, x0
li x8, 2415919069
fld f20, 4(x8)
csrrs x14, fflags, x0
fsqrt.s f13, f15, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x17, x13
mulw x17, x14, x13
fmul.s f19, f14, f18, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x19, x18
fle.s x18, f13, f18
csrrs x20, fflags, x0
li x8, 2415919047
sb x17, 10(x8)
li x20, 2048605460706966658
csrrc x15, dscratch1, x20
fmv.x.w x13, f18
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rdn
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
add x15, x15, x15
fround.d f18, f17, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3967652243234385060 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -464564689188007542 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f13, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 5(x12)
fence.i
fle.d x19, f20, f16
csrrs x19, fflags, x0
sltu x18, x16, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x17, x17, -757
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fmadd.s f16, f18, f19, f18, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slti x13, x17, -159
add x19, x19, x13
c.sub x13, x13
flt.d x14, f18, f19
csrrs x17, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 13(x12)
fence.i
srlw x14, x20, x14
fence.i
srliw x16, x19, 26
fround.d f13, f15, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x8)
li x13, 2012184958834498598
csrrc x13, time, x13
fence.i
fcvt.s.w f16, x19, rne
csrrs x20, fflags, x0
fmv.x.w x13, f16
csrrs x13, fflags, x0
li x16, 1295984183135410108
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x15, dpc, x16
c.addw x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x13, x18
mulh x13, x18, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x14, x18, x15
c.li x17, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x13, x17, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x14
c.sub x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.lu.d x20, f13, dyn
csrrs x15, fflags, x0
fence.i
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 10(x9)
c.xor x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x18, f13, f15
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, dyn
csrrs x19, fflags, x0
c.addw x15, x13
fsub.d f20, f20, f13, rne
csrrs x15, fflags, x0
slli x20, x20, 49
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x14, x19, 1892
li x11, 2415919037
c.sd x13, 8(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 26
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.s f18, f18, f17, f17, rne
csrrs x13, fflags, x0
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3814636931934580564 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 5931521884783545743 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x14, 0xfffe7
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x18
fcvt.d.wu f18, x20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 105
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x15, fcsr, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 0(x8)
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x19, x14
subw x16, x20, x17
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x19
li x20, 269468292877194578
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x13, mscratch, x20
mulh x19, x20, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup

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