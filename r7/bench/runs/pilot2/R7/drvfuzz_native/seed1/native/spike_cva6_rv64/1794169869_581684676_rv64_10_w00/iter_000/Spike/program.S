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
li x13, 0xd21af577a9973133
li x14, 0x8bd239ad99fac416
li x15, 0x716e8689e1ab724f
li x16, 0x98681d679522219f
li x17, 0x8c3e872a95a506c7
li x18, 0xafbaf0668408edad
li x19, 0xe0968df3ba6dd0ac
li x20, 0x4ff6fa372ac4630b
li x8, 0x7bedf523873e629c
fmv.d.x f13, x8
li x8, 0x457a922399fee860
fmv.d.x f14, x8
li x8, 0xc7bb5387cd4b998f
fmv.d.x f15, x8
li x8, 0x5958ba584f96014d
fmv.d.x f16, x8
li x8, 0xdc770772fdfd7a55
fmv.d.x f17, x8
li x8, 0xc37a7702101244a7
fmv.d.x f18, x8
li x8, 0xad23aae7e5ba2cb
fmv.d.x f19, x8
li x8, 0x47db9e5d94f30e41
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4c80c6b3dfa812e8
sd x10, 0(x9)
li x10, 0xb53589d5886ba1c7
sd x10, 8(x9)
li x10, 0x27039ab2b7fc01bc
sd x10, 16(x9)
li x10, 0x4224f417d1cd4be1
sd x10, 24(x9)
li x10, 0xc653482f46902ff3
sd x10, 32(x9)
li x10, 0xbeccf8c583370af9
sd x10, 40(x9)
li x10, 0xff2d68e2e472e8e3
sd x10, 48(x9)
li x10, 0xc07438792104f0da
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fadd.s f18, f13, f14, dyn
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x20, 1148
li x11, 2415919040
c.sd x13, 0(x11)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 6(x9)
csrrs x16, fflags, x0
remu x13, x15, x18
fround.s f20, f16, rne
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 9(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x16, x19, 35
slliw x20, x13, 26
fence.i
fence.i
li x2, 2415919044
c.swsp x18, 16(sp)
fmadd.s f13, f16, f20, f17, rdn
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 4(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x18, fflags, x0
fence.i
c.srai x15, 63
fence.i
addiw x17, x14, -1486
li x2, 2415919046
c.sdsp x14, 0(sp)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 7(x10)
c.srli x13, 61
c.lui x14, 0xffff0
fence.i
fmin.d f18, f19, f19
csrrs x18, fflags, x0
divuw x16, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.d x18, f16, f18
csrrs x20, fflags, x0
c.addw x15, x15
c.ebreak
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x13
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x20, mscratch, 13
li x10, 2415919037
flw f19, 9(x10)
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x17, x16
fmul.d f20, f15, f18, dyn
csrrs x14, fflags, x0
mulh x13, x15, x14
mulhsu x13, x16, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x17, 1284
xor x18, x18, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x16, fflags, x0
add x18, x16, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, dyn
csrrs x18, fflags, x0
c.li x14, 10
fnmadd.s f14, f16, f13, f15, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f14, f14, f18, rup
csrrs x16, fflags, x0
fence.i
fence.i
subw x19, x20, x19
fmadd.d f13, f13, f13, f13, rtz
csrrs x14, fflags, x0
fsgnj.s f17, f13, f15
csrrs x17, fflags, x0
li x2, 2415919034
c.ldsp x13, 16(sp)
fleq.s x17, f17, f15
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2703829840514778720 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 7855797869511523499 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f16, f19, f17
csrrs x19, fflags, x0
fcvt.l.s x19, f20, rne
csrrs x20, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 2(x10)
csrrs x19, fflags, x0
fcvt.wu.s x19, f16, rdn
csrrs x20, fflags, x0
fnmadd.d f13, f18, f19, f19, dyn
csrrs x19, fflags, x0
fsgnjx.d f18, f13, f20
csrrs x14, fflags, x0
mulhsu x18, x14, x13
remu x14, x14, x16
fence.i
remuw x14, x15, x13
mul x14, x16, x16
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 0(x8)
fround.d f13, f15, dyn
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x19, 0xffff0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
fence.i
c.addi x17, 12
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x14, x19
slti x16, x15, 1333
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, dyn
csrrs x20, fflags, x0
fleq.d x14, f15, f18
csrrs x15, fflags, x0
csrrsi x20, time, 29
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x11, 2415919053
lhu x15, 13(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srai x14, x14, 2
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x16, x20, 30
sll x17, x19, x15
fminm.d f13, f20, f18
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032
lhu x20, 11(x11)
remw x20, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x16, f19, rne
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