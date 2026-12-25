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
li x13, 0xf2615e16105edb2e
li x14, 0xd56349a7bb4e6004
li x15, 0xc630dc54354c3cc5
li x16, 0x2b112b506be75a5c
li x17, 0x14c86c17bbe90cbe
li x18, 0x5ed5789b8fdccf65
li x19, 0x92afbc8163c9a276
li x20, 0xd1d16bef8706fe2e
li x8, 0x9a6ba15a5de6884
fmv.d.x f13, x8
li x8, 0x61a1c2345f6c11b7
fmv.d.x f14, x8
li x8, 0xc593971cc213dfef
fmv.d.x f15, x8
li x8, 0x2aa855f6c938fca8
fmv.d.x f16, x8
li x8, 0x8f3f11b4e4b16138
fmv.d.x f17, x8
li x8, 0xd010f894c281e3a6
fmv.d.x f18, x8
li x8, 0x20df46262035bbe1
fmv.d.x f19, x8
li x8, 0xe4a7495d4f0295bd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe9da80d9454391f5
sd x10, 0(x9)
li x10, 0xb9d33bca1bb09c5
sd x10, 8(x9)
li x10, 0x573dc965d76a0bba
sd x10, 16(x9)
li x10, 0x43320eb84759bba3
sd x10, 24(x9)
li x10, 0x60a28658ce58cc63
sd x10, 32(x9)
li x10, 0x912d806e8cd5b0ba
sd x10, 40(x9)
li x10, 0x5d702eb65553a5fd
sd x10, 48(x9)
li x10, 0xf4b255eba5dbfed3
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
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x19
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x15, f16, f18
csrrs x19, fflags, x0
divw x14, x19, x18
li x9, 2415919034
fld f20, 0(x9)
csrrs x20, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
ori x19, x14, 354
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f18, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f13, f13, rne
csrrs x15, fflags, x0
fleq.d x14, f14, f17
csrrs x15, fflags, x0
fleq.s x18, f20, f16
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f13, f17, f16
csrrs x13, fflags, x0
subw x14, x19, x18
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
sraw x14, x15, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x16, dyn
csrrs x13, fflags, x0
mulh x17, x19, x19
fsgnjx.d f19, f13, f17
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x13
fli.d f15, 0.3125
csrrs x17, fflags, x0
fence.i
ori x18, x15, 10
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 8(x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x16
c.add x20, x19
fleq.d x20, f18, f18
csrrs x16, fflags, x0
fli.d f14, 65536.0
csrrs x14, fflags, x0
fle.d x18, f14, f14
csrrs x13, fflags, x0
c.srai x15, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x14, 35
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x15
fence.i
fence.i
li x10, 2415919068
c.sw x13, 16(x10)
fmaxm.s f16, f14, f18
csrrs x20, fflags, x0
c.li x20, 6
fcvt.s.lu f14, x19, rmm
csrrs x17, fflags, x0
fnmsub.s f18, f18, f13, f13, dyn
csrrs x15, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x15, x18, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1329733945 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1623648896 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x20, x20, x17
fnmsub.s f18, f15, f15, f15, rdn
csrrs x17, fflags, x0
li x8, 2415919054
c.sw x14, 8(x8)
li x10, 2415919047
lw x19, 4(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919056
c.ld x15, 0(x12)
fsgnj.s f19, f17, f19
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x13
addw x17, x19, x13
fli.d f16, 0.4375
csrrs x16, fflags, x0
fmax.s f14, f20, f20
csrrs x20, fflags, x0
add x18, x19, x20
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x20, -108
fcvt.s.lu f14, x16, rne
csrrs x19, fflags, x0
fcvt.s.lu f18, x15, rtz
csrrs x20, fflags, x0
srli x16, x14, 59
csrrsi x15, dcsr, 14
fltq.d x19, f19, f17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f20, f13
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f14, f20, f15
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x14, x18
li x2, 2415919063
c.ldsp x18, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7689641318233079367 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1353560075928103628 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
fadd.d f19, f20, f20, dyn
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 0(x11)
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x18, x18
c.and x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup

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