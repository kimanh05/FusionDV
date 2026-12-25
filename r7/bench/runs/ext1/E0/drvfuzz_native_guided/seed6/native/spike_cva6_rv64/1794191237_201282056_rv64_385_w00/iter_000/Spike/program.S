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
li x13, 0x3bfd7faea651d4cf
li x14, 0x6b2f79267a89beb9
li x15, 0xa9afedf4139c9460
li x16, 0x816f33fb0ef1f6b8
li x17, 0xf37b5345121ed932
li x18, 0xa8361eda064c0560
li x19, 0xf1d3effcc6425ab0
li x20, 0x4b258e98ca2f0eec
li x8, 0x62947b6572feed21
fmv.d.x f13, x8
li x8, 0x80e2386dc1ec7731
fmv.d.x f14, x8
li x8, 0xeed2721467bac495
fmv.d.x f15, x8
li x8, 0x99f57aa435110b6e
fmv.d.x f16, x8
li x8, 0x26137443b672d1b5
fmv.d.x f17, x8
li x8, 0xdf18fe14369504cc
fmv.d.x f18, x8
li x8, 0xd247da3bbfb46194
fmv.d.x f19, x8
li x8, 0x883bf884d2a6a1f9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1ceac5371caf6c47
sd x10, 0(x9)
li x10, 0x8efb8e78ed519284
sd x10, 8(x9)
li x10, 0xce12194600482ee7
sd x10, 16(x9)
li x10, 0x30ee9291ce706a6b
sd x10, 24(x9)
li x10, 0xf67b598b19b880d
sd x10, 32(x9)
li x10, 0x99c30ba50f481010
sd x10, 40(x9)
li x10, 0x78d68f4dffde020e
sd x10, 48(x9)
li x10, 0xb79fa49f326b94bb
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x19
ori x18, x14, 1455
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 1
fleq.d x13, f13, f15
csrrs x19, fflags, x0
c.li x17, -7
c.or x14, x15
addw x16, x19, x13
fleq.d x16, f16, f13
csrrs x13, fflags, x0
divw x15, x14, x20
fmsub.s f14, f20, f20, f13, dyn
csrrs x14, fflags, x0
fence.i
mul x15, x16, x18
fclass.d x14, f13
csrrs x13, fflags, x0
li x8, 2415919064
sh x18, 0(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
mulhsu x17, x17, x16
fleq.d x19, f19, f14
csrrs x16, fflags, x0
fcvt.l.s x20, f17, dyn
csrrs x13, fflags, x0
fsub.d f14, f18, f13, rup
csrrs x19, fflags, x0
fmin.s f20, f19, f20
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
c.srli x13, 19
csrrci x20, cycle, 8
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x18, 921600
csrrwi x19, mtval, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
fence.i
li x10, 2415919040
sb x18, 1(x10)
c.nop
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, 12
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
li x10, 2415919065
lb x15, 2(x10)
li x9, 2415919046
c.sw x13, 0(x9)
rem x18, x15, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, dyn
csrrs x15, fflags, x0
fence.i
fnmsub.d f17, f15, f15, f15, dyn
csrrs x19, fflags, x0
li x2, 2415919047
c.swsp x20, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f15, f20, f13
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919051
sb x18, 5(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fadd.s f20, f15, f17, rdn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, rup
csrrs x16, fflags, x0
c.lui x15, 0x16
fcvt.l.s x16, f13, rne
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
div x16, x16, x17
fence.i
fnmsub.d f19, f19, f16, f13, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 60326818 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2531728709 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f19, f15, f13
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fcvt.s.d f15, f15, rne
csrrs x17, fflags, x0
fnmsub.d f17, f18, f15, f19, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x17, x17, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
sra x20, x18, x17
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 14(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x20, x18, x20
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x20, x20, x15
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x17, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -31
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x14, x16, -1803
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x20, x14
fence.i
fcvt.s.wu f19, x18, dyn
csrrs x17, fflags, x0
divuw x18, x19, x20
addiw x15, x20, 649
fcvt.l.s x16, f13, rtz
csrrs x17, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, rtz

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