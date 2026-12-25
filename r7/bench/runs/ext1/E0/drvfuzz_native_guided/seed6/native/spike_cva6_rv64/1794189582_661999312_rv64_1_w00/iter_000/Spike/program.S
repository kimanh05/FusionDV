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
li x13, 0x8746b9355e13bbb9
li x14, 0xee83e153e34aea14
li x15, 0x7521311c9cfa1967
li x16, 0xe4fe808149518031
li x17, 0x72f5f0202ad46410
li x18, 0x6984b1582f4c9f85
li x19, 0x63791fc91f1a9d62
li x20, 0x3199f57376701ffd
li x8, 0x23522d5171014394
fmv.d.x f13, x8
li x8, 0x8f36eda034ae53a5
fmv.d.x f14, x8
li x8, 0x60acb4112ef23a3b
fmv.d.x f15, x8
li x8, 0x79d3930d6f0427c
fmv.d.x f16, x8
li x8, 0x48a3ab53504d26b
fmv.d.x f17, x8
li x8, 0x39c419ddd968b59b
fmv.d.x f18, x8
li x8, 0xde20d1ca16042ff
fmv.d.x f19, x8
li x8, 0xedc45389374043d0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x13bf8086ac94361c
sd x10, 0(x9)
li x10, 0xe207e46687198f8
sd x10, 8(x9)
li x10, 0x3539438441691d9b
sd x10, 16(x9)
li x10, 0xdffacc901e4478e0
sd x10, 24(x9)
li x10, 0x1f2739500446442
sd x10, 32(x9)
li x10, 0xeaa8dab56c415ead
sd x10, 40(x9)
li x10, 0x5093cdfecc2dca5
sd x10, 48(x9)
li x10, 0x1ac7eb8be1abf7c6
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x15
fnmadd.s f20, f14, f14, f20, rtz
csrrs x20, fflags, x0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
c.addi16sp sp, 16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x17
li x14, 705094379995337119
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval2, x14
mulhsu x16, x14, x15
mulw x18, x18, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f20, f17, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
srl x19, x14, x20
csrrwi x20, mtval, 16
sraw x15, x13, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x13
fmin.d f19, f14, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f20, f16, f14, dyn
csrrs x19, fflags, x0
c.nop
fli.d f17, 4.0
csrrs x13, fflags, x0
fence ow, io
li x2, 2415919032
c.sdsp x19, 8(sp)
remuw x15, x19, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x16, -1222
csrrci x14, mscratch, 25
remuw x14, x13, x15
c.ebreak
fltq.s x19, f14, f16
csrrs x18, fflags, x0
c.nop
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x16
c.nop
fcvt.wu.d x16, f18, rup
csrrs x18, fflags, x0
srliw x13, x18, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919034
fsd f15, 16(x9)
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rup
csrrs x16, fflags, x0
sltiu x16, x15, 679
c.li x14, 23
li x12, 2415919045
sw x16, 8(x12)
fround.s f18, f13, rup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x20, mtval2, 26
li x9, 2415919056
ld x16, 4(x9)
fcvt.l.s x19, f16, rne
csrrs x14, fflags, x0
fminm.d f13, f13, f14
csrrs x18, fflags, x0
fmaxm.d f17, f13, f15
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x16, -16
li x13, 5280392783839799691
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x20, cycle, x13
fnmadd.s f18, f13, f13, f13, dyn
csrrs x13, fflags, x0
fminm.d f13, f20, f14
csrrs x19, fflags, x0
c.sub x15, x15
li x10, 2415919048
flw f14, 7(x10)
csrrs x20, fflags, x0
fence.i
fence.i
fsqrt.s f15, f14, rup
csrrs x15, fflags, x0
slliw x15, x18, 23
fence.i
srlw x14, x17, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, -30
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, dyn
csrrs x20, fflags, x0
divw x16, x15, x20
fleq.d x16, f15, f15
csrrs x17, fflags, x0
c.slli x18, 50
fcvt.w.s x13, f18, dyn
csrrs x18, fflags, x0
fnmsub.d f16, f17, f15, f14, dyn
csrrs x16, fflags, x0
fence.i
fmsub.s f16, f20, f18, f15, dyn
csrrs x18, fflags, x0
and x16, x15, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x13, x14
divuw x18, x18, x15
fence.i
fround.d f18, f16, dyn
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x14
lui x15, 487424
fnmadd.s f18, f14, f18, f19, rup
csrrs x19, fflags, x0
fmul.s f13, f14, f15, dyn
csrrs x15, fflags, x0
fadd.d f18, f15, f15, dyn
csrrs x17, fflags, x0
divw x18, x19, x18
fcvt.l.s x19, f17, dyn
csrrs x13, fflags, x0
fence.i
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
fminm.d f16, f19, f19
csrrs x20, fflags, x0
fminm.d f20, f17, f16
csrrs x20, fflags, x0
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x13, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919057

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