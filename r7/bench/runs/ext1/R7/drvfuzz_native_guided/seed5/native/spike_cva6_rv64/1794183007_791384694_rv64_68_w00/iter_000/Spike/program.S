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
li x13, 0x72379d3cce16d60f
li x14, 0x690de8e2fcf133ac
li x15, 0xc9a4b15b40ac84b
li x16, 0x5793f313b7791c10
li x17, 0x7bc4281a99eec4be
li x18, 0xc6a9270f88445c55
li x19, 0xdf91c32eb98abd1a
li x20, 0x93d03dc4d2448db3
li x8, 0xe7d5a4177fcf76f2
fmv.d.x f13, x8
li x8, 0x9ca3bd88943416fb
fmv.d.x f14, x8
li x8, 0x769f205185f8fba4
fmv.d.x f15, x8
li x8, 0x5f97d7e00d7d6a2d
fmv.d.x f16, x8
li x8, 0xda8b9ec8d9a5de6f
fmv.d.x f17, x8
li x8, 0xb2f4cc0c6fb06563
fmv.d.x f18, x8
li x8, 0x8ad7b2e27a32d75b
fmv.d.x f19, x8
li x8, 0xb653bc83ee855486
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xefe04a7bac7c4bec
sd x10, 0(x9)
li x10, 0x13c1a7b2e23b23c9
sd x10, 8(x9)
li x10, 0x9acb17c97c6a852
sd x10, 16(x9)
li x10, 0xd449fd5ab165c0af
sd x10, 24(x9)
li x10, 0xe960beecb9882782
sd x10, 32(x9)
li x10, 0x658fccba7b44817b
sd x10, 40(x9)
li x10, 0x9fefd7f7144eaeab
sd x10, 48(x9)
li x10, 0x7d8f4ed3250a1a00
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
li x13, 1107864012
csrrs x19, dcsr, x13
slt x15, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 2(x12)
feq.s x17, f15, f17
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
add x20, x14, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x13, 21
c.srli x15, 20
divw x15, x17, x17
c.mv x19, x18
add x13, x18, x14
mul x15, x19, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x14, f17, f18
csrrs x13, fflags, x0
mulh x16, x19, x18
fcvt.s.lu f15, x15, rup
csrrs x15, fflags, x0
fence.i
fcvt.s.wu f16, x20, rup
csrrs x18, fflags, x0
c.srli x15, 46
remuw x15, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srl x16, x13, x19
fli.s f13, 1.75
csrrs x14, fflags, x0
csrrci x16, mcause, 25
fcvt.w.s x20, f18, rmm
csrrs x14, fflags, x0
slti x18, x20, -353
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x18
c.nop
c.andi x13, 13
c.andi x13, -7
li x8, 2415919046
sw x19, 11(x8)
li x9, 2415919038
c.sd x14, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x18, 1 # SDModel boundary_value: integer boundary operand
and x16, x18, x15
li x19, 5199231306080300378
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, instret, x19
c.li x15, -9
li x11, 2415919065
fld f13, 13(x11)
csrrs x18, fflags, x0
li x17, 6110850953932007696
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval2, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltu x16, x16, x19
fminm.s f15, f16, f17
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x17, x14, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x14
fsub.d f16, f17, f16, dyn
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 4
fence.i
fcvtmod.w.d x18, f16, rtz
csrrs x18, fflags, x0
mulh x19, x14, x14
c.ebreak
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4467699267350192089 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4921611366769570849 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.d x15, f17, f13
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x13, x16, x15
fsgnjn.d f17, f13, f17
csrrs x16, fflags, x0
li x9, 2415919053
flw f17, 5(x9)
csrrs x17, fflags, x0
fcvt.w.s x20, f18, dyn
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x19, -1520
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
fence.i
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -24
li x2, 2415919049
c.ldsp x20, 8(sp)
fmaxm.d f18, f15, f18
csrrs x19, fflags, x0
fsgnj.s f13, f13, f18
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x14, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, dyn
csrrs x13, fflags, x0
xor x15, x16, x19
fence.i
sll x20, x13, x19
fmsub.s f20, f15, f19, f14, rdn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x15, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x15, x15, 1
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.s x17, f16, dyn
csrrs x20, fflags, x0
sraw x20, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f19, f13, f16, f16, dyn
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