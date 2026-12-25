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
li x13, 0x2e727beb71dbf800
li x14, 0x50d1f6771d6255fe
li x15, 0xa1388dfe8628b79b
li x16, 0xdc16dbd1379c37dc
li x17, 0xaf5b43c497911ebc
li x18, 0x8c9266b9de6d81a7
li x19, 0xd2e8522273ed84f2
li x20, 0x4fe411052f348de
li x8, 0x98e37e02c2d735ea
fmv.d.x f13, x8
li x8, 0x3a93eb1a7064438d
fmv.d.x f14, x8
li x8, 0x712d238314fd9bbb
fmv.d.x f15, x8
li x8, 0x2728ff3123816ecf
fmv.d.x f16, x8
li x8, 0x322a1e79d43175f6
fmv.d.x f17, x8
li x8, 0xcd793a7c27e920f6
fmv.d.x f18, x8
li x8, 0xc1e8ff5f4a537ad9
fmv.d.x f19, x8
li x8, 0x65591811057fd924
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb3b2de1dee5b53e9
sd x10, 0(x9)
li x10, 0xa8c553c567b9ffdb
sd x10, 8(x9)
li x10, 0x3694ca762b755671
sd x10, 16(x9)
li x10, 0x14309c42630bec78
sd x10, 24(x9)
li x10, 0xe57b735484c8c68f
sd x10, 32(x9)
li x10, 0x4c1aae20a316f425
sd x10, 40(x9)
li x10, 0x61914add5e7e1e0
sd x10, 48(x9)
li x10, 0xcb0c216a56ee7480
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1238461491 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 465546265 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919061
lbu x19, 15(x11)
c.mv x13, x18
csrrsi x14, mscratch, 25
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x14, x14, 1528
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x16, -560
divuw x20, x17, x20
fence.i
feq.s x15, f17, f19
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x20, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 45
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvt.s.l f15, x15, rup
csrrs x20, fflags, x0
fnmsub.s f13, f13, f17, f18, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.w x13, f14
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 58
c.addiw x15, 0
fmul.s f20, f20, f15, dyn
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
flt.d x20, f13, f13
csrrs x19, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x17, x20, x13
fcvt.s.lu f16, x17, rup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x13
fcvt.l.d x19, f17, rtz
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x13, x17
slli x18, x19, 38
mulh x13, x19, x13
fltq.s x13, f15, f15
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 8(sp)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 12(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x14, x20
fcvt.lu.d x20, f17, rtz
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, rmm
csrrs x13, fflags, x0
froundnx.s f20, f15, dyn
csrrs x20, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x15
fminm.s f19, f19, f17
csrrs x18, fflags, x0
mul x16, x14, x13
fnmadd.s f17, f15, f16, f16, rne
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x20
fclass.d x19, f15
csrrs x15, fflags, x0
fence.i
slli x17, x20, 62
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
andi x14, x19, 1146
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x14, x13
divw x17, x19, x13
c.or x14, x15
fmin.s f15, f19, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x16, x19, x18
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 0
c.sub x13, x15
fcvt.wu.d x16, f16, rup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -746027679471254611 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2030018159616195028 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, rmm
csrrs x20, fflags, x0
addi x18, x20, 1313
fcvt.d.l f16, x17, dyn
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x19, x17
fle.d x14, f20, f15
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, -28
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x16, x13
fsgnjn.d f16, f15, f14
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 6(x8)
csrrs x15, fflags, x0
fence.i
fence.i
fmv.x.w x17, f20
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
srlw x16, x13, x16
fround.d f20, f17, dyn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x15
div x19, x14, x16
fmul.d f15, f19, f20, rmm
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x16, -24
flt.s x13, f19, f20
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, rmm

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