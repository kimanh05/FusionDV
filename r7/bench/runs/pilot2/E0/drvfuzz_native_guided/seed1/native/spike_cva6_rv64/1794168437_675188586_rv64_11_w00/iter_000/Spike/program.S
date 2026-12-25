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
li x13, 0xdd0fd133039ccf08
li x14, 0xe78eba1d2c89ba8e
li x15, 0xf70fd22125046538
li x16, 0xa4dfa8a2dfa0c6de
li x17, 0xed44520af254135a
li x18, 0x7b043d071eeca954
li x19, 0x616830fd6b1c239d
li x20, 0x391f2ef6af3652cb
li x8, 0x6b5f8de9f7558911
fmv.d.x f13, x8
li x8, 0x3c029be0bacf907a
fmv.d.x f14, x8
li x8, 0xb1230ba9cd04327d
fmv.d.x f15, x8
li x8, 0x8fc1c54eee478052
fmv.d.x f16, x8
li x8, 0xae2ea358cbe6acb
fmv.d.x f17, x8
li x8, 0x39ea00e7f5af88e6
fmv.d.x f18, x8
li x8, 0x879fbdc823a3d422
fmv.d.x f19, x8
li x8, 0x6514092770238fb3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x825635923bc68ea
sd x10, 0(x9)
li x10, 0x75dabd42d6b730
sd x10, 8(x9)
li x10, 0x328ca3460d3e51a5
sd x10, 16(x9)
li x10, 0x9e1d17f6a11bce4f
sd x10, 24(x9)
li x10, 0x3a1e7754416f45bf
sd x10, 32(x9)
li x10, 0x747cb6d8f12b1358
sd x10, 40(x9)
li x10, 0xd47eb4448f2fba6
sd x10, 48(x9)
li x10, 0x175810d33497862
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvt.s.l f15, x13, rup
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
fence.i
rem x13, x18, x17
csrrwi x18, mtval, 7
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 15(x12)
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x15, 106496
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 7
c.mv x19, x13
fmv.x.d x19, f17
csrrs x19, fflags, x0
fclass.d x18, f19
csrrs x20, fflags, x0
fminm.s f17, f16, f20
csrrs x17, fflags, x0
divuw x15, x14, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2590723457 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 572707268 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f19, f17, f15
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, -79
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x19, x17, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x15, x17, 48
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 9(x10)
c.sub x13, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x20, x17
li x11, 2415919056
ld x19, 5(x11)
fcvt.lu.s x13, f13, rne
csrrs x18, fflags, x0
fltq.s x19, f16, f15
csrrs x14, fflags, x0
li x8, 2415919069
c.ld x13, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x20, x19
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x20, x14
fleq.d x15, f16, f15
csrrs x20, fflags, x0
csrrci x16, mtval, 5
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x15, x16, 932
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f13, x18, dyn
csrrs x17, fflags, x0
addi x18, x20, -1966
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x15, fflags, x0
csrrwi x16, instret, 9
fleq.s x14, f14, f18
csrrs x20, fflags, x0
fence.i
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
mulhsu x15, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x13
fence.i
mulw x17, x20, x13
c.addi x16, 4
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x13, x15, -1683
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fmaxm.s f13, f13, f20
csrrs x17, fflags, x0
fclass.s x17, f18
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x19, x15
fcvt.lu.d x17, f19, rdn
csrrs x16, fflags, x0
li x10, 2415919065
lw x13, 8(x10)
fmv.x.w x19, f17
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f15, f20, f14
csrrs x20, fflags, x0
fcvt.w.d x19, f17, rdn
csrrs x14, fflags, x0
fli.d f17, nan
csrrs x13, fflags, x0
fcvt.d.l f15, x14, rdn
csrrs x19, fflags, x0
fsgnjn.s f14, f17, f19
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x15, x16, x13
sllw x20, x13, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x15, x16
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x18, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x20, x19
fltq.s x15, f17, f17
csrrs x18, fflags, x0
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
fence.i
c.addw x13, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand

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