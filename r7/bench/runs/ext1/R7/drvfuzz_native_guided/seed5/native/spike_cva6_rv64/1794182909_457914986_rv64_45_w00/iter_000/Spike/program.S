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
li x13, 0x48e485e5a4fffa7e
li x14, 0xe6843ec71ee76133
li x15, 0x8ab2bdb7e38a1484
li x16, 0x966a12e617ee7494
li x17, 0x33e44aa34501dfd6
li x18, 0xe3cb1e95a357c5c2
li x19, 0xb8707fc24bf0a9e9
li x20, 0xf8d8e193948bb107
li x8, 0xe2a17c4947233124
fmv.d.x f13, x8
li x8, 0xacbefa232db2ab76
fmv.d.x f14, x8
li x8, 0xe7887b20994d18c6
fmv.d.x f15, x8
li x8, 0xce2065b9391c0136
fmv.d.x f16, x8
li x8, 0x15414803e7bf8384
fmv.d.x f17, x8
li x8, 0x740387b9cc60c7bd
fmv.d.x f18, x8
li x8, 0xa8b5ccf9b47d7284
fmv.d.x f19, x8
li x8, 0xf66212b887b3717f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x44247c0038253253
sd x10, 0(x9)
li x10, 0x6758d25566a66313
sd x10, 8(x9)
li x10, 0xebdad5f1d10332e9
sd x10, 16(x9)
li x10, 0xc9bac3814891cc7
sd x10, 24(x9)
li x10, 0x20a9f86804f27f4a
sd x10, 32(x9)
li x10, 0xe60c7b93aa46bc7c
sd x10, 40(x9)
li x10, 0x1470acf034b32d3c
sd x10, 48(x9)
li x10, 0xd62e2cd907c431b7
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
li x12, 2415919049
lbu x18, 2(x12)
addi x19, x13, 931
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x14, fflags, x0
fence.i
fadd.d f18, f15, f13, dyn
csrrs x15, fflags, x0
c.srli x13, 20
fsgnjx.d f14, f20, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 50
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fclass.d x16, f19
csrrs x18, fflags, x0
fle.s x15, f16, f16
csrrs x20, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, 4
mulh x14, x20, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x18
fence.i
c.addiw x19, -8
fcvt.w.s x16, f17, rne
csrrs x17, fflags, x0
fence.i
fltq.d x20, f18, f14
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8122687237351347529 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1162500918814245232 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919046
lb x20, 6(x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x19, x14
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x15
c.subw x14, x15
c.ebreak
li x12, 2415919050
lhu x13, 15(x12)
li x10, 2415919056
sd x17, 12(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x13, x16
fadd.d f19, f18, f20, rmm
csrrs x13, fflags, x0
fence.i
sra x19, x17, x16
fcvt.l.d x19, f16, rup
csrrs x19, fflags, x0
xor x14, x19, x19
c.lui x18, 0xffffc
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x15, x16
divu x18, x19, x16
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmax.d f16, f16, f15
csrrs x13, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 15(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x19, x17, x17
fcvt.l.d x20, f20, dyn
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 14
lui x19, 933888
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x19, x17, x13
slliw x13, x14, 25
fence.i
div x15, x20, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.d f14, f16, f13, rdn
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remu x15, x17, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x20
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 13(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
sub x15, x18, x19
csrrwi x19, dscratch1, 1
froundnx.d f15, f17, dyn
csrrs x20, fflags, x0
li x11, 2415919044
flw f18, 16(x11)
csrrs x15, fflags, x0
c.addiw x18, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4274419011668852503 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -3765046962374439926 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.slli x19, 21
fcvt.s.l f13, x19, dyn
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, dyn
csrrs x15, fflags, x0
fnmadd.s f14, f20, f15, f20, dyn
csrrs x20, fflags, x0
fltq.d x17, f16, f20
csrrs x17, fflags, x0
fdiv.s f17, f18, f17, rdn
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x19, -715
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x15, 25
fleq.s x16, f17, f17
csrrs x13, fflags, x0
fcvt.l.s x14, f20, rtz
csrrs x13, fflags, x0
fmax.s f14, f18, f13
csrrs x13, fflags, x0
li x9, 2415919033
lh x19, 3(x9)
li x18, 7132952930683117852
csrrs x17, dpc, x18
li x10, 2415919070
fsw f19, 7(x10)
csrrs x14, fflags, x0
fmsub.s f15, f19, f20, f18, dyn
csrrs x19, fflags, x0
fcvt.s.lu f17, x17, dyn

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