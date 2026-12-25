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
li x13, 0x78d6fe5f88360b47
li x14, 0x458606c9cb8d2fd6
li x15, 0x4ba6c9ed981494d5
li x16, 0xcd3cf4416bc00f23
li x17, 0x3a3a2f0ddff6f113
li x18, 0x999906a866ba4f4f
li x19, 0x1ca6fcf13e8687d4
li x20, 0xdcc134ce461128fa
li x8, 0x622fe26a7c286d40
fmv.d.x f13, x8
li x8, 0xd0678f93c85d4d3a
fmv.d.x f14, x8
li x8, 0x8a7081e10808abc3
fmv.d.x f15, x8
li x8, 0x1442c30e82c07077
fmv.d.x f16, x8
li x8, 0xc641a4ed9273331d
fmv.d.x f17, x8
li x8, 0x25b0bf04c50d99be
fmv.d.x f18, x8
li x8, 0xc9bde5ebc9964a51
fmv.d.x f19, x8
li x8, 0xff4a4c73fc0df78d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x98132ab894d15784
sd x10, 0(x9)
li x10, 0x64246fff87f5c367
sd x10, 8(x9)
li x10, 0x21304d2f744402a8
sd x10, 16(x9)
li x10, 0xd7ad1b728d37ab00
sd x10, 24(x9)
li x10, 0xb5a7437888f18c78
sd x10, 32(x9)
li x10, 0xb9326a1207acd125
sd x10, 40(x9)
li x10, 0xed54b4bb7f414308
sd x10, 48(x9)
li x10, 0x5208f583c9176f7d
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
fmul.s f19, f18, f20, rmm
csrrs x14, fflags, x0
fminm.s f19, f20, f19
csrrs x16, fflags, x0
fence.i
fsub.s f18, f16, f17, dyn
csrrs x15, fflags, x0
c.slli x19, 52
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, 5
fmaxm.s f16, f20, f20
csrrs x13, fflags, x0
fsqrt.d f15, f17, dyn
csrrs x16, fflags, x0
c.srai x15, 45
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x18, 1820
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x18, x20, x15
fclass.s x15, f18
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x14
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 15(x9)
mulh x16, x14, x16
srai x15, x17, 8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
div x16, x13, x17
li x2, 2415919064
c.lwsp x16, 8(sp)
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 3(x11)
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 14(x11)
fcvt.s.l f19, x17, dyn
csrrs x15, fflags, x0
fmax.d f19, f16, f17
csrrs x20, fflags, x0
fcvt.d.lu f14, x18, dyn
csrrs x19, fflags, x0
fmv.x.w x18, f15
csrrs x20, fflags, x0
srai x13, x20, 20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x16, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, dyn
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
fmsub.d f16, f20, f18, f19, rdn
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, -9
li x17, -7220219507941064708
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrw x15, dscratch1, x17
c.ebreak
c.and x14, x14
li x8, 2415919068
ld x14, 7(x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x13
divuw x13, x20, x13
fsgnjx.s f17, f19, f19
csrrs x18, fflags, x0
fsgnjn.s f19, f13, f13
csrrs x18, fflags, x0
c.and x13, x14
feq.s x14, f18, f20
csrrs x14, fflags, x0
fsqrt.s f15, f13, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.s x15, f19, rdn
csrrs x19, fflags, x0
c.xor x13, x15
fence.i
li x18, 1408072085244253376
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrw x18, mtval2, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x14, f19, dyn
csrrs x17, fflags, x0
li x15, 1090698712
csrrw x14, dcsr, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rdn
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x20, x14, x17
slt x14, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f15, x19, rmm
csrrs x16, fflags, x0
fence.i
mulhsu x13, x20, x19
remuw x18, x14, x16
fsgnjn.d f15, f13, f17
csrrs x20, fflags, x0
fence.i
srliw x17, x15, 16
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x20
fence.i
fence.i
or x15, x15, x15
c.lui x18, 0x10
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x16
fence.i
li x8, 2415919043
fsd f15, 0(x8)
csrrs x14, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.d f17, f14, f19, f18, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 6(x8)
divw x14, x17, x20
sub x15, x20, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x19, f16, f18
csrrs x18, fflags, x0
slti x16, x18, -787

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