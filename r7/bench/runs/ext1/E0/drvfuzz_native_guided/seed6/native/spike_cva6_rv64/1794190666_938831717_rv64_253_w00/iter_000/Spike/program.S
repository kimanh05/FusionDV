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
li x13, 0x3433b2cd369e853e
li x14, 0xcb5b2670b8a5e321
li x15, 0x43733fb8ffead389
li x16, 0xb0318dcc6f357d0a
li x17, 0xf605e9e9c8ce9fbd
li x18, 0x3d85b5dd64816550
li x19, 0x551d4f8ca89e4d1a
li x20, 0xd949130b7182a8de
li x8, 0xfa9f725ad15056cf
fmv.d.x f13, x8
li x8, 0x24c09663c73be888
fmv.d.x f14, x8
li x8, 0xfe48bf0588354734
fmv.d.x f15, x8
li x8, 0x7ab219f3335746aa
fmv.d.x f16, x8
li x8, 0xda4c744826d600bb
fmv.d.x f17, x8
li x8, 0xfbfcecb23c89ea0e
fmv.d.x f18, x8
li x8, 0x6a439c84e595120a
fmv.d.x f19, x8
li x8, 0xc91d984c114b5076
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xabe5f2864aa5c0c4
sd x10, 0(x9)
li x10, 0xcacbfc0458a3aea5
sd x10, 8(x9)
li x10, 0x3304131d16e1744d
sd x10, 16(x9)
li x10, 0x2f6321f494168e1c
sd x10, 24(x9)
li x10, 0x99b2df55eff42b92
sd x10, 32(x9)
li x10, 0xc9ec1ec5f87bd22
sd x10, 40(x9)
li x10, 0xacefdd96f7509a36
sd x10, 48(x9)
li x10, 0xc3bd49ff168f77cb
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
li x9, 2415919039
c.sd x13, 16(x9)
fdiv.s f19, f19, f13, rmm
csrrs x15, fflags, x0
fsgnjx.d f17, f13, f17
csrrs x13, fflags, x0
fnmsub.d f20, f19, f15, f13, dyn
csrrs x20, fflags, x0
fclass.s x13, f15
csrrs x20, fflags, x0
andi x18, x17, 526
remu x20, x16, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x15
li x8, 2415919039
c.sw x15, 4(x8)
fence.i
li x2, 2415919069
c.sdsp x19, 0(sp)
fclass.d x19, f18
csrrs x20, fflags, x0
csrrwi x14, frm, 7
fcvt.d.w f15, x13
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x15, x19, x16
c.sub x13, x13
fence.i
remuw x15, x14, x16
feq.s x19, f16, f16
csrrs x19, fflags, x0
fle.d x20, f13, f13
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x15, 626688
fence.i
slti x17, x15, 540
fcvt.lu.s x20, f15, rup
csrrs x13, fflags, x0
fence.i
c.andi x14, -23
fence.i
li x9, 2415919043
fsw f18, 12(x9)
csrrs x18, fflags, x0
li x9, 2415919057
fld f18, 10(x9)
csrrs x14, fflags, x0
fltq.s x13, f15, f20
csrrs x20, fflags, x0
fli.d f18, 0x1.0p-16
csrrs x18, fflags, x0
fli.s f14, -1.0
csrrs x19, fflags, x0
c.lui x13, 0xc
fmv.x.d x16, f15
csrrs x19, fflags, x0
fmadd.d f15, f19, f17, f18, rtz
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 46
fmv.d.x f18, x18
csrrs x14, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
and x16, x16, x13
fsub.d f15, f20, f20, rup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x18, 1216
fmax.s f17, f17, f17
csrrs x20, fflags, x0
li x19, -555985658040330349
csrrs x19, mscratch, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f18, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x18, fcsr, 29
sltu x18, x20, x16
fence.i
li x19, -2572142133098427144
csrrc x18, instret, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x13, -6
c.addi16sp sp, 16
c.subw x13, x15
csrrci x20, instret, 1
fclass.d x15, f14
csrrs x17, fflags, x0
fround.s f20, f15, dyn
csrrs x18, fflags, x0
csrrsi x15, instret, 24
fmsub.s f14, f19, f19, f13, dyn
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x15, 1
fcvt.w.s x20, f16, dyn
csrrs x18, fflags, x0
fleq.d x20, f14, f20
csrrs x20, fflags, x0
fminm.d f19, f16, f14
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x16
fcvt.s.lu f16, x14, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.d.x f16, x19
csrrs x16, fflags, x0
sub x15, x19, x14
li x10, 2415919034
lb x16, 15(x10)
c.subw x15, x14
fence.i
remu x13, x19, x19
mulhsu x15, x17, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x18
li x9, 2415919043
c.sw x13, 0(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x14, 48
fadd.s f19, f20, f17, rne
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
divu x20, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x15, x13, x20
c.ebreak
c.lui x15, 0xffff2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x16
fltq.s x13, f15, f20
csrrs x19, fflags, x0
li x12, 2415919061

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