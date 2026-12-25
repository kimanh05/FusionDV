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
li x13, 0x34e1cf67881bf73d
li x14, 0x3aa585d92ae3c3be
li x15, 0x3b75c7c1b7a9017f
li x16, 0x30e67a5afbb08b33
li x17, 0xa70925b4b6be31b0
li x18, 0xdb4c945751328062
li x19, 0xe7035b4f010982a3
li x20, 0xdd94b166a14ca560
li x8, 0x941d462fc60534df
fmv.d.x f13, x8
li x8, 0x878da4354fc840b1
fmv.d.x f14, x8
li x8, 0x6829b6587285560e
fmv.d.x f15, x8
li x8, 0xf793425af1e8e372
fmv.d.x f16, x8
li x8, 0xaa8d91f27b58d95e
fmv.d.x f17, x8
li x8, 0xedfb05e5867c8557
fmv.d.x f18, x8
li x8, 0x3da9da5e1cc1438d
fmv.d.x f19, x8
li x8, 0x844931b007f7c4d8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa366ce8e9fd077eb
sd x10, 0(x9)
li x10, 0xf1754654fcd5f27a
sd x10, 8(x9)
li x10, 0x323f70cbaa4873ac
sd x10, 16(x9)
li x10, 0xba3fa8fa83d58a00
sd x10, 24(x9)
li x10, 0x8caa98e7982b8a61
sd x10, 32(x9)
li x10, 0x122fc8d39a0821ee
sd x10, 40(x9)
li x10, 0x72d828205036ec3a
sd x10, 48(x9)
li x10, 0x6693d169f378002e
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
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x9)
li x19, 1741837074000221812
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, mtval2, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
fminm.d f19, f20, f19
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x18, fflags, x0
fence.i
fclass.s x18, f19
csrrs x15, fflags, x0
fnmsub.s f13, f17, f16, f15, dyn
csrrs x18, fflags, x0
fcvt.s.w f20, x20, rdn
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x16, x19
ori x16, x15, -892
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 0
div x14, x17, x14
fclass.s x13, f19
csrrs x20, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x15, x18
remu x17, x15, x14
c.srli x15, 49
c.srli x14, 28
li x13, 0 # SDModel boundary_value: integer boundary operand
sub x19, x13, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f20, f16, f13
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x18, x18
fence.tso
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
fence.i
divw x16, x16, x15
fence.i
fence.i
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 2(x12)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x18
fmul.s f19, f16, f20, rne
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x19, 1124742728
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrc x13, dcsr, x19
fsub.d f19, f18, f18, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -512976185977147780
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrw x16, cycle, x17
fcvt.s.wu f15, x18, rtz
csrrs x18, fflags, x0
fcvt.w.s x18, f14, rmm
csrrs x16, fflags, x0
fmax.d f14, f14, f16
csrrs x13, fflags, x0
li x2, 2415919052
c.swsp x15, 12(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1124611408
csrrc x16, dcsr, x14
fminm.s f13, f14, f14
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x13, -439
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x18, x19, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x16, fflags, x0
fsgnjn.s f17, f15, f13
csrrs x15, fflags, x0
fence.i
fmadd.d f18, f20, f20, f17, rmm
csrrs x20, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x15
fleq.d x20, f13, f16
csrrs x15, fflags, x0
fence.i
li x11, 2415919065
lwu x19, 11(x11)
ori x15, x17, -281
fadd.d f18, f20, f16, rmm
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f18, f13, dyn
csrrs x16, fflags, x0
fence.i
ori x20, x13, -312
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f15, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x15, x15, 288
fli.s f15, 32768.0
csrrs x17, fflags, x0
remw x16, x13, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rne
csrrs x15, fflags, x0
fmin.s f13, f17, f19
csrrs x18, fflags, x0
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.or x15, x15
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 6(x11)
csrrs x14, fflags, x0
remuw x14, x18, x16
fnmadd.s f15, f14, f15, f20, rne
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x15, x18, x20
c.lui x15, 0x5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
mulh x14, x15, x19
fcvt.w.s x15, f13, rup
csrrs x19, fflags, x0
fcvt.s.wu f18, x19, dyn
csrrs x13, fflags, x0
addw x16, x20, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x18, x19
li x17, -7065646041388782120
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand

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