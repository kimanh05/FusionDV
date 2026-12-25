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
li x13, 0x63794604fe29ae93
li x14, 0xd659679ec3f37473
li x15, 0x3248fd6f1d01705c
li x16, 0xed1d900055a4fa98
li x17, 0x599b668a0f8c4b62
li x18, 0xd6ee5321bed998b1
li x19, 0xcc6e1b380070a28e
li x20, 0x67c9ad18587796d9
li x8, 0x985ac8d710310158
fmv.d.x f13, x8
li x8, 0x9118e8d872c6354f
fmv.d.x f14, x8
li x8, 0x1c2b9bc0816b1ba2
fmv.d.x f15, x8
li x8, 0xd10573bc1397e9ee
fmv.d.x f16, x8
li x8, 0x1160d06689d690ba
fmv.d.x f17, x8
li x8, 0x3bfb8cd0720f1d1e
fmv.d.x f18, x8
li x8, 0x9186cbfbcb3bf767
fmv.d.x f19, x8
li x8, 0xa9e15900c3defef9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeb557a57b1ffae00
sd x10, 0(x9)
li x10, 0x19e300f2b100c04a
sd x10, 8(x9)
li x10, 0x5a6655fa62190266
sd x10, 16(x9)
li x10, 0x2a0fc3bca81ce0c1
sd x10, 24(x9)
li x10, 0x1dbb067a819c456c
sd x10, 32(x9)
li x10, 0x6963ac52d9644733
sd x10, 40(x9)
li x10, 0xff79a46dd2aae28b
sd x10, 48(x9)
li x10, 0x142bb03945c17065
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 2(x12)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x14, x20, 14
li x12, 2415919032
sw x17, 14(x12)
c.xor x15, x13
li x9, 2415919065
flw f19, 7(x9)
csrrs x20, fflags, x0
andi x17, x17, -88
fsgnj.d f13, f15, f13
csrrs x19, fflags, x0
addw x14, x20, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x19, x19
divw x17, x17, x13
fence.i
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x19, x17
fnmadd.s f16, f19, f19, f14, rdn
csrrs x17, fflags, x0
c.ebreak
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x17, x15, 277
c.lui x15, 0x1f
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, rne
csrrs x14, fflags, x0
fcvt.d.wu f17, x14
csrrs x13, fflags, x0
fsgnjx.d f14, f16, f20
csrrs x20, fflags, x0
fcvt.wu.d x19, f19, rne
csrrs x17, fflags, x0
fround.s f17, f13, dyn
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, rmm
csrrs x16, fflags, x0
or x13, x17, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
c.mv x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fence.i
c.addiw x20, 17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x14, x17, x17
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 25
addw x15, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f18, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x15
fsgnjx.s f13, f18, f15
csrrs x18, fflags, x0
c.sub x14, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
add x17, x16, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x18, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3772270368 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x20
li x11, 2415919046
c.lw x14, 4(x11)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 7(x10)
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x20
fence.i
li x9, 2415919056
sw x17, 2(x9)
li x9, 2415919043
sd x19, 3(x9)
fmadd.d f15, f17, f16, f17, dyn
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x20, x18
li x14, 3952292372054504348
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrw x20, dpc, x14
fmsub.s f15, f16, f16, f13, dyn
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x16, x14
fmax.s f18, f17, f18
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.s x17, f20
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
xori x14, x19, -1197
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x14, x13
li x2, 2415919066
c.ldsp x17, 16(sp)
fminm.d f20, f13, f19
csrrs x18, fflags, x0
fence.i
csrrsi x16, time, 5
srl x15, x13, x15
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 11(x9)
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x18
or x19, x17, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, rdn
csrrs x18, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x19, x13
fcvt.s.lu f13, x19, dyn
csrrs x17, fflags, x0
fence iorw, irw
fence.i
div x14, x19, x19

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