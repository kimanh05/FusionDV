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
li x13, 0x1e5b4d0bfe95e725
li x14, 0xe18d00575e9c6828
li x15, 0x772850addddb95a3
li x16, 0x9d4936f8b83d8c15
li x17, 0x98d6bafa5c822479
li x18, 0x19bbc3b0f27ba3ce
li x19, 0x2047385d1e776eab
li x20, 0x316acff821c766db
li x8, 0xd91e30b116bb63a6
fmv.d.x f13, x8
li x8, 0x4f1c6f1943bfe8e3
fmv.d.x f14, x8
li x8, 0x8c36378e3ffd516a
fmv.d.x f15, x8
li x8, 0x81d463bdb44a2999
fmv.d.x f16, x8
li x8, 0xeeb02346a094ff79
fmv.d.x f17, x8
li x8, 0xb1b6c2e9733554e8
fmv.d.x f18, x8
li x8, 0x5d6f772f5e6e5259
fmv.d.x f19, x8
li x8, 0x214e022d2b82bd53
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd9e6cb12f72a8342
sd x10, 0(x9)
li x10, 0xe8e8a072c6e71d2a
sd x10, 8(x9)
li x10, 0xaf6a2e98902e76f8
sd x10, 16(x9)
li x10, 0xbe74e8980ca49add
sd x10, 24(x9)
li x10, 0x6c19bc3efcd7701e
sd x10, 32(x9)
li x10, 0xd00c8085734483c8
sd x10, 40(x9)
li x10, 0x5ef5c8c1fa0699dc
sd x10, 48(x9)
li x10, 0x398be84f836533ad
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3842890198 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4197815255 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x12, 2415919056
c.sd x13, 8(x12)
xori x19, x13, 71
fltq.s x16, f13, f15
csrrs x18, fflags, x0
fmaxm.s f13, f18, f19
csrrs x14, fflags, x0
fsgnj.d f16, f19, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919034
flw f17, 11(x10)
csrrs x18, fflags, x0
mulw x14, x19, x20
slliw x16, x17, 19
li x8, 2415919044
c.sw x13, 16(x8)
fence.i
fsgnjn.d f15, f16, f16
csrrs x14, fflags, x0
c.slli x20, 48
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
subw x16, x15, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, rdn
csrrs x15, fflags, x0
fsgnjn.d f16, f14, f18
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
fleq.s x18, f19, f18
csrrs x15, fflags, x0
c.addi x19, 1
fleq.s x16, f15, f15
csrrs x14, fflags, x0
fsqrt.s f17, f20, rmm
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x19
divu x16, x15, x20
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x13
fcvt.d.l f15, x14, rtz
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fcvt.l.s x16, f16, rne
csrrs x19, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 13(x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, 21
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fence.i
fence.i
c.ebreak
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 13(x10)
fmaxm.d f20, f14, f20
csrrs x18, fflags, x0
div x18, x18, x14
fleq.s x16, f17, f18
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x19, x13
fcvt.s.d f19, f17, rne
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x14, fflags, x0
csrrci x18, mscratch, 10
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 23
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x20, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919056
lh x20, 8(x9)
fsub.s f19, f18, f18, dyn
csrrs x14, fflags, x0
fsgnj.d f17, f16, f14
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slt x17, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f20, 0x1.0p-16
csrrs x17, fflags, x0
fence.i
srliw x17, x18, 22
li x15, 3460260068269352397
csrrw x15, mtval2, x15
mul x14, x15, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x14, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x17, 401408
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x20, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x14, -2
csrrci x20, dpc, 17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 23
fence.i
remw x16, x18, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x16, f18, f16
csrrs x14, fflags, x0
div x17, x19, x18
li x16, -221851907144155281
csrrs x20, time, x16
fence.i
mul x15, x19, x14
fcvt.s.d f14, f16, rne
csrrs x15, fflags, x0
xori x16, x14, 48
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
fmax.d f15, f20, f17
csrrs x13, fflags, x0
fmadd.d f13, f15, f13, f18, dyn
csrrs x16, fflags, x0
li x13, -9180008206262893724
csrrs x14, dpc, x13
fsqrt.d f15, f17, rup
csrrs x15, fflags, x0
sub x16, x17, x13
fmaxm.d f20, f17, f20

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