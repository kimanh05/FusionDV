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
li x13, 0xc2039ca422351b3f
li x14, 0xc5cc24018fa9952f
li x15, 0xb363002302492feb
li x16, 0x3ed9d308436f7e7
li x17, 0xb3a5f2f34a5ab5b
li x18, 0x31a2d56c9f2f603b
li x19, 0xbac40c188a8c6fd6
li x20, 0x56945ad2dc6df56a
li x8, 0xb8aad2ae8e2c7a9
fmv.d.x f13, x8
li x8, 0xc8b5cd9c95b9f3e0
fmv.d.x f14, x8
li x8, 0x6687054a5566f476
fmv.d.x f15, x8
li x8, 0xbf447799dd572b55
fmv.d.x f16, x8
li x8, 0x828c3896470c6965
fmv.d.x f17, x8
li x8, 0xd0ca7b59f6645cc6
fmv.d.x f18, x8
li x8, 0xd28702282977b60f
fmv.d.x f19, x8
li x8, 0x49ec6f16e4e66fd9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcdc48f22151f29fd
sd x10, 0(x9)
li x10, 0xb3049319b8d019c3
sd x10, 8(x9)
li x10, 0x3a56781e2f204b50
sd x10, 16(x9)
li x10, 0xa23e96ed032c2772
sd x10, 24(x9)
li x10, 0xb1e32a4489ea4e2b
sd x10, 32(x9)
li x10, 0x2462fec704e387e1
sd x10, 40(x9)
li x10, 0x8f7bf07bcaaab2d5
sd x10, 48(x9)
li x10, 0x58afa72ac1047675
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
fence.i
fmv.x.w x20, f15
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x15, fflags, x0
c.xor x14, x14
c.sub x14, x14
fence r, or
froundnx.d f15, f20, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919057
fld f18, 13(x10)
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x13, 9
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x19, x18
fmul.d f14, f13, f20, rmm
csrrs x14, fflags, x0
fsqrt.d f20, f16, rne
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x18, x17
li x2, 2415919060
c.sdsp x20, 0(sp)
fsub.s f14, f15, f18, dyn
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f17, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x17, x13, -1523
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.s f16, f18, f18
csrrs x17, fflags, x0
sltu x14, x17, x14
fsub.s f17, f18, f14, rtz
csrrs x17, fflags, x0
fcvt.d.w f18, x16
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fli.s f16, 0.25
csrrs x20, fflags, x0
li x13, 14
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrw x16, mcause, x13
lui x17, 143360
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x13
slti x14, x14, -1844
li x16, -4266313125400063634
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x18, mscratch, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rne
csrrs x18, fflags, x0
fence.i
li x8, 2415919066
lhu x13, 0(x8)
c.li x15, -4
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x13, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x15, x20
c.add x16, x15
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fdiv.d f13, f17, f14, rup
csrrs x14, fflags, x0
c.slli x17, 14
c.mv x16, x19
remu x20, x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fsgnj.d f13, f16, f20
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x13, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 9(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 46
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rne
csrrs x16, fflags, x0
fence.i
fli.d f17, 1.0
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x13
fence.i
rem x15, x15, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x13
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x11)
fcvt.l.s x19, f15, rup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
fnmsub.s f18, f14, f14, f17, rmm
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x13, 6372382163796941300
csrrw x14, dpc, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3106180074 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 308783183 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x18, x16, x13
xori x14, x14, 741
fli.d f15, 1.0
csrrs x18, fflags, x0
mulhu x13, x20, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x17, x15
divw x14, x18, x19
fcvt.s.w f17, x15, rmm
csrrs x14, fflags, x0
sll x17, x20, x13
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8458013934993867468 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5132182219632068 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.d f16, f15, dyn
csrrs x18, fflags, x0
fnmadd.s f17, f13, f15, f20, rmm
csrrs x17, fflags, x0
c.nop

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