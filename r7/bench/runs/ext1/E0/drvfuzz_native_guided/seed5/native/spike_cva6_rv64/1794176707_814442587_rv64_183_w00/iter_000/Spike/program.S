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
li x13, 0xf3ffeeed184fcfcd
li x14, 0x7e9450c0dc436606
li x15, 0xe67940471d9b7863
li x16, 0xb7428a896bff0f3c
li x17, 0x4462ae5cebd30f43
li x18, 0x73fc3b4ace02f91a
li x19, 0x125c1b9857c7580
li x20, 0xb496a4753e2f3a11
li x8, 0x4530c10b8cdaa8c3
fmv.d.x f13, x8
li x8, 0x1cba41e97b136c6a
fmv.d.x f14, x8
li x8, 0x63251c4f04a08976
fmv.d.x f15, x8
li x8, 0x7b458164445b83bc
fmv.d.x f16, x8
li x8, 0x2d994553fff3ba45
fmv.d.x f17, x8
li x8, 0xca35b49d507e32c3
fmv.d.x f18, x8
li x8, 0x6e644acb53232895
fmv.d.x f19, x8
li x8, 0x7b7e32838826e909
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbddb5a9a23a3b672
sd x10, 0(x9)
li x10, 0x1b7f12781dce12ea
sd x10, 8(x9)
li x10, 0xf87504eae21c3882
sd x10, 16(x9)
li x10, 0x4b8c1f25e7487807
sd x10, 24(x9)
li x10, 0x7546bd773b417767
sd x10, 32(x9)
li x10, 0xc0aa1d8a96eecc00
sd x10, 40(x9)
li x10, 0x1cc11c49647a6b4e
sd x10, 48(x9)
li x10, 0x51fb6e471d791514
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
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x20, x13, x18
mulh x13, x20, x18
or x17, x19, x18
li x16, 2135892381645567525
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, mscratch, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addw x19, x16, x13
add x20, x13, x18
li x10, 2415919044
c.sd x13, 16(x10)
fence.i
li x12, 2415919064
ld x20, 3(x12)
froundnx.s f18, f15, rne
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f19, f13, f13
csrrs x13, fflags, x0
c.addw x15, x15
mulw x19, x14, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 20
mulh x17, x15, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x20, x15, -43
fminm.s f18, f16, f16
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x13, x17
fence.i
mulhu x19, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fnmsub.d f15, f16, f16, f18, rtz
csrrs x16, fflags, x0
andi x14, x18, 1623
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, dyn
csrrs x15, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x14, x20
fence.i
fcvt.d.s f15, f13
csrrs x19, fflags, x0
fence.i
ori x18, x20, 314
fmin.d f14, f18, f18
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, dyn
csrrs x20, fflags, x0
fdiv.d f17, f18, f19, dyn
csrrs x18, fflags, x0
fmul.d f20, f13, f17, dyn
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x15, x19
fsqrt.d f18, f15, rtz
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x2, 2415919048
c.sdsp x15, 16(sp)
flt.d x13, f19, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x19, x14, x16
fmin.d f14, f20, f14
csrrs x14, fflags, x0
fclass.s x17, f17
csrrs x14, fflags, x0
and x14, x20, x17
li x9, 2415919034
sd x20, 11(x9)
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x17, x14, x18
divuw x17, x20, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
andi x18, x15, 1396
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f20, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
fsgnjn.d f15, f18, f18
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 8(x12)
fltq.s x17, f16, f19
csrrs x13, fflags, x0
c.xor x14, x15
csrrci x19, dscratch0, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x16, x19
fnmsub.d f13, f20, f18, f13, rtz
csrrs x16, fflags, x0
feq.s x20, f15, f19
csrrs x13, fflags, x0
xor x15, x18, x13
c.andi x15, -3
fcvt.d.s f20, f17
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x20
csrrs x19, fflags, x0
li x2, 2415919068
c.sdsp x20, 8(sp)
fence iow, ior
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033
lh x18, 3(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1354078607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3489579464 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x16, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup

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