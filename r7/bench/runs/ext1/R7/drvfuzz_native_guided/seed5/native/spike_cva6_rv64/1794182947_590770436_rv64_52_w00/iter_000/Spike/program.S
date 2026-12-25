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
li x13, 0xa0cb8d7c7371825
li x14, 0x5460ef89b44cf505
li x15, 0x5d338eda0008fcaa
li x16, 0x41f7350372a0eb41
li x17, 0x3d109d1e0d780c55
li x18, 0xae51ad22aec959ad
li x19, 0x1ecafc7d1cae22f3
li x20, 0x6f765b39a81b4c17
li x8, 0xa2b5ab22cc0cf239
fmv.d.x f13, x8
li x8, 0xdc7b9900312c3943
fmv.d.x f14, x8
li x8, 0x3fb0c87ffc48a07e
fmv.d.x f15, x8
li x8, 0x43c48baa38dd7751
fmv.d.x f16, x8
li x8, 0x328f8fdca27d3dd
fmv.d.x f17, x8
li x8, 0xafb6af7147c3a3a4
fmv.d.x f18, x8
li x8, 0x9b8f01a45a18b3de
fmv.d.x f19, x8
li x8, 0xc7654a386d44ebc3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa622bf148c074622
sd x10, 0(x9)
li x10, 0xbb6bdcc48b877c5c
sd x10, 8(x9)
li x10, 0x3d968e6c434720d7
sd x10, 16(x9)
li x10, 0x904837283cce5534
sd x10, 24(x9)
li x10, 0x16d66187cd0f8e16
sd x10, 32(x9)
li x10, 0x589eb148ff33e3f4
sd x10, 40(x9)
li x10, 0x92b0c1d6d5115a46
sd x10, 48(x9)
li x10, 0x1c92729a9c9911cd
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
sll x17, x13, x14
c.lui x20, 0xffffe
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
fmax.d f15, f16, f17
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, rtz
csrrs x15, fflags, x0
fleq.s x20, f17, f13
csrrs x13, fflags, x0
csrrwi x19, mtval2, 8
fence.i
sltu x17, x19, x18
fence.i
fadd.d f20, f16, f16, rup
csrrs x20, fflags, x0
li x9, 2415919072
lh x20, 13(x9)
fmsub.d f13, f15, f19, f14, dyn
csrrs x13, fflags, x0
fle.s x18, f13, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.d f14, f17, dyn
csrrs x19, fflags, x0
li x2, 2415919053
c.swsp x13, 8(sp)
c.or x13, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x13
fmax.d f20, f13, f13
csrrs x16, fflags, x0
froundnx.s f17, f18, dyn
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x20, x17
fsgnj.s f14, f18, f17
csrrs x19, fflags, x0
fence.i
divuw x20, x14, x14
mulh x17, x19, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
xor x18, x15, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f13, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x13, x14
fcvt.d.s f13, f20
csrrs x16, fflags, x0
fence.i
li x9, 2415919059
fsd f14, 5(x9)
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 5(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x14, x19
fli.s f20, 1.25
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x20, x18
fsgnjn.d f18, f14, f14
csrrs x18, fflags, x0
fminm.d f17, f18, f18
csrrs x20, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sllw x18, x13, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x16
fsgnjn.d f18, f17, f13
csrrs x17, fflags, x0
fmaxm.s f20, f15, f20
csrrs x13, fflags, x0
addw x20, x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x14, -132
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x17
fround.d f14, f14, dyn
csrrs x14, fflags, x0
divuw x18, x20, x18
fmul.s f20, f19, f13, dyn
csrrs x13, fflags, x0
fence.i
c.ebreak
flt.s x14, f18, f18
csrrs x13, fflags, x0
li x2, 2415919050
c.sdsp x16, 8(sp)
fclass.s x13, f18
csrrs x17, fflags, x0
li x20, 12
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, fflags, x20
fltq.s x16, f17, f18
csrrs x20, fflags, x0
li x2, 2415919069
c.ldsp x14, 16(sp)
divu x15, x14, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -12
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, rne
csrrs x19, fflags, x0
remuw x13, x19, x17
rem x19, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f16, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x19, x17
fnmsub.s f18, f13, f17, f17, rtz
csrrs x14, fflags, x0
fence.tso
addw x13, x15, x13
fcvt.l.s x15, f19, dyn
csrrs x15, fflags, x0
fround.d f17, f14, rdn
csrrs x16, fflags, x0
fmadd.d f17, f18, f13, f17, rtz
csrrs x15, fflags, x0
fence.i
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x12)
srai x16, x18, 43
li x9, 2415919034
c.sd x13, 0(x9)
fleq.d x13, f15, f16
csrrs x14, fflags, x0
divu x16, x13, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x13, -202
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x15
li x8, 2415919063
flw f13, 11(x8)
csrrs x19, fflags, x0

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