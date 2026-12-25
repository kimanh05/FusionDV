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
li x13, 0x7b888458a904e74c
li x14, 0x37cfc082a8676214
li x15, 0x49e93f1860321109
li x16, 0x6c017f78d78fd2c2
li x17, 0x3253fe78c039b675
li x18, 0x74c78cdcf1470a0d
li x19, 0x451709241b2f405f
li x20, 0x2c1db76e79bd844b
li x8, 0xad12971e331e1142
fmv.d.x f13, x8
li x8, 0xe3a3248e8b5dc6b1
fmv.d.x f14, x8
li x8, 0x70b220358fc4c380
fmv.d.x f15, x8
li x8, 0x49377826efe86b4
fmv.d.x f16, x8
li x8, 0x1c7dd5933f255b4
fmv.d.x f17, x8
li x8, 0xeba90b43eb88ee12
fmv.d.x f18, x8
li x8, 0x3c97948adbb5588c
fmv.d.x f19, x8
li x8, 0xce9d59ad40e5094f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd9dfa1adbe851291
sd x10, 0(x9)
li x10, 0x859bbb180a9cb808
sd x10, 8(x9)
li x10, 0x5686a43d1fd19de8
sd x10, 16(x9)
li x10, 0x401f2f8fdcbd060d
sd x10, 24(x9)
li x10, 0xda5c41b52e4b4bab
sd x10, 32(x9)
li x10, 0xc5f5db49de737dc1
sd x10, 40(x9)
li x10, 0xd4a8f6c7d40007bc
sd x10, 48(x9)
li x10, 0x737259d4e25e1bf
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
csrrwi x14, time, 7
li x10, 2415919068
lbu x13, 14(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032
ld x16, 5(x8)
slliw x17, x16, 9
c.sub x15, x13
fcvt.wu.s x13, f17, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
addi x20, x17, 1158
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x19, 46
mulhu x16, x20, x16
xor x14, x18, x20
fsub.s f16, f14, f14, rtz
csrrs x20, fflags, x0
li x11, 2415919053
lbu x14, 15(x11)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x18, f13, f20
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x18, f16, f16
csrrs x20, fflags, x0
c.li x18, -15
divw x19, x15, x17
li x2, 2415919045
c.lwsp x18, 8(sp)
li x2, 2415919032
c.lwsp x20, 8(sp)
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f16, f18, f15, f15, dyn
csrrs x14, fflags, x0
fence.i
fleq.s x18, f20, f19
csrrs x20, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 15(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
feq.d x13, f18, f20
csrrs x13, fflags, x0
divuw x16, x15, x19
li x2, 2415919046
c.swsp x20, 4(sp)
fnmsub.d f20, f17, f13, f20, rne
csrrs x15, fflags, x0
li x14, 1091210204
csrrw x16, dcsr, x14
li x12, 2415919054
c.ld x15, 16(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x20
csrrs x15, fflags, x0
xori x14, x15, 644
divuw x17, x14, x14
remu x18, x13, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
xor x14, x16, x16
divuw x13, x17, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, -9
fclass.s x18, f15
csrrs x15, fflags, x0
fsqrt.d f16, f14, rtz
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f18, f20, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919059
sd x18, 4(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fence.i
subw x16, x17, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srli x16, x20, 15
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8430102196544948966 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -2147901735294578795 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f14, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919045
flw f13, 12(x9)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 361549666 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3181099451 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrsi x14, fcsr, 26
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, dyn
csrrs x13, fflags, x0
fence.i
fleq.d x19, f15, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srai x13, x13, 42
fnmadd.s f20, f13, f18, f15, rup
csrrs x13, fflags, x0
divuw x16, x13, x16
fltq.d x16, f16, f16
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
fcvt.l.d x17, f18, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.s x15, f16
csrrs x13, fflags, x0
fcvt.lu.d x16, f13, dyn
csrrs x13, fflags, x0
fmsub.d f14, f14, f15, f17, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addw x18, x13, x14
mulh x20, x15, x13
fence.i
fmaxm.s f15, f16, f16
csrrs x13, fflags, x0
fcvt.d.w f18, x17
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 13
li x11, 2415919071
c.sw x15, 8(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x11, 2415919045
lwu x13, 8(x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 16(sp)
ori x18, x16, 1533
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x13, x20, x15
fnmadd.s f18, f13, f16, f17, dyn
csrrs x13, fflags, x0
fmv.x.w x14, f14
csrrs x17, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x13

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