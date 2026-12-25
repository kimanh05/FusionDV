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
li x13, 0xd702c4e6ace3ed52
li x14, 0x1b8f236cb2daa188
li x15, 0xf9531e15f2d8b444
li x16, 0x3e0415abb0fc5093
li x17, 0x91890210cd008dc2
li x18, 0xc7ec6c352ea2b2f6
li x19, 0x5e6a037e895f7ab6
li x20, 0x525220d337bc8371
li x8, 0x6b48cf63a9dbc714
fmv.d.x f13, x8
li x8, 0x11a48fba8f236282
fmv.d.x f14, x8
li x8, 0x824bd0018b904727
fmv.d.x f15, x8
li x8, 0xf62da4b4abd16ab6
fmv.d.x f16, x8
li x8, 0x83471a80eae6f4f3
fmv.d.x f17, x8
li x8, 0xc8ad2613e348ff32
fmv.d.x f18, x8
li x8, 0xc2f26855d0c68613
fmv.d.x f19, x8
li x8, 0x6e3940512aae9328
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x62915c6832914b1f
sd x10, 0(x9)
li x10, 0xe8c1aa91bd0ead40
sd x10, 8(x9)
li x10, 0x74d04da5b69b66bd
sd x10, 16(x9)
li x10, 0xae2707e54249a2f7
sd x10, 24(x9)
li x10, 0xa86628ae3dc29581
sd x10, 32(x9)
li x10, 0xca57f1076b6e7881
sd x10, 40(x9)
li x10, 0xcb3f780bab19620c
sd x10, 48(x9)
li x10, 0xe80cee875ca640f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
csrrwi x18, mtval, 16
fcvt.l.d x14, f13, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.s f14, f16, f19
csrrs x15, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x9)
fence.i
li x10, 2415919062
fld f19, 2(x10)
csrrs x18, fflags, x0
li x8, 2415919055
lw x18, 11(x8)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x17
fround.s f16, f13, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x17, -25
fence.i
fsub.s f18, f17, f17, dyn
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, -11
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x20, x20, 559
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x19, x13, x16
xor x18, x19, x17
fence.i
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x17, x14
fminm.s f17, f20, f15
csrrs x20, fflags, x0
remuw x14, x20, x15
fadd.d f19, f20, f18, rtz
csrrs x20, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 15(x9)
csrrs x14, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 2(x9)
csrrs x13, fflags, x0
fence.i
fsgnjx.s f15, f20, f14
csrrs x16, fflags, x0
fmv.x.w x20, f16
csrrs x19, fflags, x0
li x12, 2415919050
c.sd x15, 0(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, -12
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
csrrsi x19, mtval, 6
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x17
fence.i
fmaxm.s f18, f14, f18
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x18
fcvt.lu.s x17, f16, dyn
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 805829195465454677 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6293548194533780793 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1766065422 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3864817878 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.slli x16, 33
li x2, 2415919045
c.ldsp x15, 8(sp)
fmaxm.d f16, f14, f18
csrrs x19, fflags, x0
fcvt.s.lu f15, x19, rtz
csrrs x13, fflags, x0
fence.i
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 8
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x13, -135
divw x19, x18, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, -1228
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 5(x10)
fle.s x16, f14, f15
csrrs x14, fflags, x0
subw x14, x18, x18
fsub.d f13, f19, f20, dyn
csrrs x20, fflags, x0
remw x19, x16, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
csrrwi x15, mcause, 29
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 7(x11)
fleq.d x18, f20, f13
csrrs x20, fflags, x0
fence.i
c.li x15, 28
fence.tso
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
li x16, 1107962500
csrrs x16, dcsr, x16
mulhu x15, x16, x17
fsgnjx.s f15, f19, f20
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x15, x16
fcvt.lu.s x20, f13, dyn
csrrs x15, fflags, x0
fcvt.s.w f17, x16, dyn
csrrs x14, fflags, x0
fence orw, ir
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x20, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f18, f15, f14, f13, rdn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.d f16, f20, rup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fsgnj.d f15, f17, f19
csrrs x18, fflags, x0
fence.i
rem x19, x13, x15
fcvt.d.w f19, x15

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