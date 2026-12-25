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
li x13, 0x6782d7d0aa9d9027
li x14, 0xe01348d4dcdc5dc4
li x15, 0xff6368b0e8986e5d
li x16, 0xdde4f95c5fd5c7ec
li x17, 0xff826508bac66706
li x18, 0x69cfb5d6a0227152
li x19, 0x1e37f3f1718df41
li x20, 0x4040c3260c47ea1a
li x8, 0x316e9850abca4b98
fmv.d.x f13, x8
li x8, 0x7bcab00c682c57d7
fmv.d.x f14, x8
li x8, 0x812f96a3b577460
fmv.d.x f15, x8
li x8, 0xaba08601ed208803
fmv.d.x f16, x8
li x8, 0x509041d2d4abc522
fmv.d.x f17, x8
li x8, 0x77cfe7a72f7fd315
fmv.d.x f18, x8
li x8, 0x4566fcad82100454
fmv.d.x f19, x8
li x8, 0x59d940804822e163
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf36e2285a745f72
sd x10, 0(x9)
li x10, 0xceb7a1797fa5ebe8
sd x10, 8(x9)
li x10, 0x7204f68e07376200
sd x10, 16(x9)
li x10, 0x86ca77d939b804bc
sd x10, 24(x9)
li x10, 0x4b872ec73b3266c2
sd x10, 32(x9)
li x10, 0x1bc0db1e2762377f
sd x10, 40(x9)
li x10, 0x9b5c9beaa51eb960
sd x10, 48(x9)
li x10, 0xf810f3f1f8bd3fff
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
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8010994886395097185 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2229684021717964310 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x13, x18, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
remw x13, x19, x15
fence.i
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x17
mulhsu x17, x14, x19
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.d x17, f14
csrrs x18, fflags, x0
li x11, 2415919046
flw f19, 4(x11)
csrrs x16, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltiu x17, x20, 1065
fround.s f18, f18, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f15, f15, f13
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
remuw x15, x13, x14
c.li x17, 18
fmul.d f20, f15, f15, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi x16, -28
csrrwi x18, dscratch0, 14
li x19, -8442027281721354227
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrw x16, cycle, x19
slliw x15, x17, 30
fltq.d x19, f17, f15
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f18, f15, f15, rup
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 2(x12)
sllw x14, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x15
fround.s f17, f20, rdn
csrrs x20, fflags, x0
fmul.d f19, f19, f13, rup
csrrs x13, fflags, x0
fence.i
fsub.d f20, f15, f17, dyn
csrrs x16, fflags, x0
sra x14, x17, x19
mulw x14, x17, x20
csrrci x18, dscratch1, 8
fence.i
remuw x18, x19, x18
rem x14, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x17
fmadd.s f16, f13, f16, f16, dyn
csrrs x13, fflags, x0
addiw x15, x13, 1809
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
li x13, -1882859745284063387
csrrs x17, dscratch0, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x16, x19, 47
li x8, 2415919059
sh x19, 2(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x17, 0xffff7
fli.s f18, 0.3125
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x15, f19, f20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 28
sllw x17, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fence.i
fence.i
fence.i
fmaxm.s f13, f19, f17
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
slt x17, x15, x19
slliw x15, x16, 25
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence io, ow
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 4(x8)
c.andi x14, 23
fminm.d f20, f20, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x9, 2415919041
fsw f20, 0(x9)
csrrs x17, fflags, x0
c.lui x17, 0xffffc
fsqrt.d f13, f16, dyn
csrrs x15, fflags, x0
fdiv.s f19, f18, f16, rtz
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x20
divu x20, x13, x16
fsgnj.s f13, f16, f16
csrrs x14, fflags, x0
lui x18, 765952
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1639667163 # Pseudo instruction for data-sensitive setup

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