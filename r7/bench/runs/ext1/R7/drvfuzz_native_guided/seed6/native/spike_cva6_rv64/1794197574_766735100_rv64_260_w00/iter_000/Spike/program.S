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
li x13, 0x704e8e0e1dba34c1
li x14, 0xd576f42043d854f4
li x15, 0xe574e0d96b971a14
li x16, 0x856f0860abcf523e
li x17, 0x8f364e279a678e6
li x18, 0xc9993650186e57de
li x19, 0xc0ab301a9142dbad
li x20, 0x628301a8f5f5d129
li x8, 0x1e1284ee7402de79
fmv.d.x f13, x8
li x8, 0x789db6f868a4c229
fmv.d.x f14, x8
li x8, 0x18d3b07b3ed1fbad
fmv.d.x f15, x8
li x8, 0xb7defcf64722c4f7
fmv.d.x f16, x8
li x8, 0xeea3e4cb5b2f62f2
fmv.d.x f17, x8
li x8, 0xbdb95ea392cec4f3
fmv.d.x f18, x8
li x8, 0xab402fdf679a62c8
fmv.d.x f19, x8
li x8, 0x30e5e2f0c9f6e43f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x14c912db392a5251
sd x10, 0(x9)
li x10, 0xe79a021661f188c4
sd x10, 8(x9)
li x10, 0x1dd5c3251f2ad442
sd x10, 16(x9)
li x10, 0xfa13a62260f6726a
sd x10, 24(x9)
li x10, 0xd7e3f66acdcf0ec5
sd x10, 32(x9)
li x10, 0xe5fb3b4999f00f11
sd x10, 40(x9)
li x10, 0x494208f921fe181d
sd x10, 48(x9)
li x10, 0x2aa61ba7f7b08e2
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919062
c.sw x15, 4(x9)
fleq.s x16, f16, f17
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x17, f18, rup
csrrs x20, fflags, x0
xori x20, x18, -1692
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x16, x18
fmaxm.d f17, f20, f19
csrrs x16, fflags, x0
fcvt.s.w f13, x15, dyn
csrrs x17, fflags, x0
c.and x13, x15
csrrsi x17, frm, 1
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fsgnjx.d f18, f19, f18
csrrs x13, fflags, x0
fence.i
fround.d f13, f14, rdn
csrrs x20, fflags, x0
fleq.s x17, f19, f16
csrrs x16, fflags, x0
fcvt.s.l f14, x18, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919049
sw x18, 3(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x14
li x11, 2415919060
c.lw x14, 16(x11)
mul x19, x15, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x13
xor x13, x19, x16
feq.d x17, f14, f18
csrrs x18, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 1(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x16, x20, x15
fsgnjx.s f18, f14, f19
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 26
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x20, x13
addw x17, x18, x18
fsgnj.d f18, f19, f19
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x14
c.srai x14, 1
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x18, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 13
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrs x20, fflags, x13
fence.i
li x9, 2415919064
lbu x16, 15(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x14, x13, x15
fmax.s f14, f17, f16
csrrs x20, fflags, x0
li x9, 2415919033
lhu x14, 15(x9)
fsub.d f14, f14, f14, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
divuw x15, x13, x18
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 10(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x19
li x15, -1860518304597658015
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, instret, x15
div x20, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x14, x13, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x14, x13
fli.s f13, 0x1.0p-16
csrrs x20, fflags, x0
divuw x13, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1811340225 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1722238329 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x14, x15
fence.i
fcvt.lu.s x16, f18, rdn
csrrs x16, fflags, x0
fmaxm.s f13, f16, f17
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fminm.d f20, f17, f13
csrrs x18, fflags, x0
fence.i
fli.d f16, 0.3125
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x20
fdiv.s f13, f19, f13, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x19
fence.i
csrrwi x18, dscratch1, 9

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