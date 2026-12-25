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
li x13, 0xef5d4aa9e54c8624
li x14, 0xf8ea31f2b708cae9
li x15, 0xdd95a35aa804fb55
li x16, 0x6c07a44b6415a785
li x17, 0x5372a1658b303410
li x18, 0x86944986099837d5
li x19, 0x53db2355a4e44380
li x20, 0xf60d716cf05bcd5a
li x8, 0x2fd5169ebd202934
fmv.d.x f13, x8
li x8, 0x3cfc6ea3368ef031
fmv.d.x f14, x8
li x8, 0x35bccb94e05cc165
fmv.d.x f15, x8
li x8, 0xb4e182c7bd25b681
fmv.d.x f16, x8
li x8, 0x5703e2b80ea669bc
fmv.d.x f17, x8
li x8, 0xbe8f576633f98485
fmv.d.x f18, x8
li x8, 0x438bf277a56e3f62
fmv.d.x f19, x8
li x8, 0x7a57ed74baae7643
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbac11fbe3254e178
sd x10, 0(x9)
li x10, 0x4b73bde0b388f243
sd x10, 8(x9)
li x10, 0x7bdb19d8b456b8d8
sd x10, 16(x9)
li x10, 0x6b1d1a28979b27c6
sd x10, 24(x9)
li x10, 0x9871bed9f37503d6
sd x10, 32(x9)
li x10, 0xff60bb96a5fe960
sd x10, 40(x9)
li x10, 0x91208132c2710f68
sd x10, 48(x9)
li x10, 0x6dd040edad70ac87
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x18, f15, rne
csrrs x16, fflags, x0
fdiv.d f17, f14, f19, rup
csrrs x20, fflags, x0
c.slli x16, 15
fence.i
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x14, x17
c.ebreak
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
c.li x13, -2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 11(x9)
csrrs x17, fflags, x0
fmax.s f15, f20, f17
csrrs x18, fflags, x0
fence.i
li x8, 2415919035
lbu x15, 4(x8)
fmaxm.s f20, f20, f19
csrrs x18, fflags, x0
fence.i
csrrci x15, cycle, 27
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 61
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x17
fleq.s x16, f16, f16
csrrs x15, fflags, x0
fsgnj.d f19, f16, f16
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, 9
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 14(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, dyn
csrrs x19, fflags, x0
li x2, 2415919040
c.ldsp x13, 16(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, 6
csrrsi x20, mtval2, 12
addw x17, x18, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1639595476 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3472442440 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x17
fmin.s f19, f19, f13
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x19, x14
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x18, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fsqrt.s f15, f19, rup
csrrs x13, fflags, x0
flt.d x20, f16, f16
csrrs x19, fflags, x0
fcvt.s.lu f13, x14, rmm
csrrs x17, fflags, x0
addw x14, x14, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x20, 9
li x9, 2415919059
flw f19, 3(x9)
csrrs x13, fflags, x0
fence.i
remu x14, x13, x19
fence.i
li x9, 2415919062
lhu x20, 10(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.andi x14, -19
fdiv.s f17, f15, f14, dyn
csrrs x20, fflags, x0
c.and x14, x15
csrrci x13, cycle, 2
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x16
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x10)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x14, x18
li x8, 2415919060
fsw f20, 15(x8)
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.d f17, f19, rdn
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 12(x12)
csrrs x19, fflags, x0
srlw x16, x19, x13
li x10, 2415919036
sw x14, 2(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x19
fmv.x.d x14, f19
csrrs x17, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 4(x9)
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x18, x15
li x11, 2415919043
sb x16, 1(x11)
fmul.d f20, f16, f16, rmm
csrrs x20, fflags, x0
rem x13, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 1(x9)
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x14, x16
divu x19, x15, x18
li x8, 2415919051
lh x14, 2(x8)
li x2, 2415919068
c.lwsp x18, 0(sp)
fnmsub.s f17, f19, f16, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919054
lh x15, 2(x9)
fence.i
fence.i
fclass.d x16, f18
csrrs x15, fflags, x0
fleq.s x17, f14, f18
csrrs x16, fflags, x0
li x13, 74
csrrs x17, fcsr, x13
fence.i
srai x15, x16, 22
fence.tso
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 38121650996747118
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval, x13
add x18, x14, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 3
li x18, -1419412311489053598
csrrc x13, mscratch, x18
fsgnj.d f13, f17, f13
csrrs x16, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 12(x12)
fle.s x18, f15, f17
csrrs x20, fflags, x0
fmax.d f13, f16, f19
csrrs x18, fflags, x0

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