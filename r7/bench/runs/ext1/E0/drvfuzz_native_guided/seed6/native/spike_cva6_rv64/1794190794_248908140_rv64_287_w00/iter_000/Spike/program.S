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
li x13, 0x9788dec73b8236f2
li x14, 0xcda4ed49b03e7139
li x15, 0xb05cc1a407ff7432
li x16, 0x8541a86636b9aadf
li x17, 0xe2e9e7f6a1648ee4
li x18, 0xf6de2e2dd9b9d5ba
li x19, 0xe7cb43e6dcb0f89a
li x20, 0x4e76263501ab0c53
li x8, 0xd9889153a4adbe6c
fmv.d.x f13, x8
li x8, 0xf005544cb0e1216a
fmv.d.x f14, x8
li x8, 0x3f1cbffa1ce618d6
fmv.d.x f15, x8
li x8, 0x63e8e07ca8bfc083
fmv.d.x f16, x8
li x8, 0x773413997b996234
fmv.d.x f17, x8
li x8, 0x74692af8d727c834
fmv.d.x f18, x8
li x8, 0x3c43b793ade76faf
fmv.d.x f19, x8
li x8, 0x9b86eef405db92a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd1901568770d908a
sd x10, 0(x9)
li x10, 0x4ccdd54853d8c69e
sd x10, 8(x9)
li x10, 0xf0ccc4d51d370a5
sd x10, 16(x9)
li x10, 0x48ee41c500915181
sd x10, 24(x9)
li x10, 0x65f4270ab15f9688
sd x10, 32(x9)
li x10, 0x34198e7b7b37a5ff
sd x10, 40(x9)
li x10, 0xff762ba32700019a
sd x10, 48(x9)
li x10, 0xb8547801827c4cd4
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x20, x20, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x13, x17, x20
fsgnjn.s f20, f17, f13
csrrs x16, fflags, x0
mulhu x14, x19, x18
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 9(x8)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 10(x10)
fcvt.l.s x17, f16, rup
csrrs x18, fflags, x0
sltu x14, x15, x14
fence or, i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x19
fmv.w.x f14, x18
csrrs x15, fflags, x0
divu x16, x19, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, rup
csrrs x15, fflags, x0
fnmadd.s f16, f17, f17, f16, rmm
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x16, x16
li x9, 2415919034
lwu x19, 5(x9)
fcvt.s.l f19, x18, dyn
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x20, 266
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f14, f16, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x18, f18, f16
csrrs x16, fflags, x0
fence.tso
li x2, 2415919061
c.ldsp x13, 16(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x14, 36
c.lui x17, 0x1b
fcvt.s.lu f17, x18, rup
csrrs x14, fflags, x0
c.sub x15, x14
fence.i
c.lui x13, 0x15
li x8, 2415919045
lwu x17, 11(x8)
c.ebreak
fence.i
fence.i
fence.i
fmv.x.d x18, f19
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x13, x16
fcvt.l.d x18, f19, dyn
csrrs x20, fflags, x0
fcvt.lu.d x16, f13, rne
csrrs x13, fflags, x0
fmaxm.d f19, f14, f14
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f15, f15, f15, f20, rne
csrrs x17, fflags, x0
li x9, 2415919042
c.lw x15, 16(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.li x14, 12
fmsub.d f18, f17, f17, f19, dyn
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x15, x16, x20
srliw x18, x20, 23
slt x13, x14, x19
fminm.d f17, f17, f18
csrrs x13, fflags, x0
fence.i
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x14, x14
fleq.d x13, f20, f18
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x16
mulhsu x16, x15, x16
mulw x18, x19, x13
li x11, 2415919042
lh x13, 8(x11)
c.lui x19, 0xffffe
c.srli x13, 3
fsgnjx.s f20, f19, f13
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x17, x20
fcvtmod.w.d x16, f14, rtz
csrrs x14, fflags, x0
fsgnj.d f18, f16, f20
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fli.s f20, 0x1.0p-4
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x20, x20
fmv.x.d x13, f13
csrrs x17, fflags, x0
fcvt.d.lu f17, x20, dyn
csrrs x19, fflags, x0
feq.s x19, f17, f20
csrrs x16, fflags, x0
flt.d x18, f14, f18
csrrs x17, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
fence.i
li x20, -8745103660339333640
csrrc x15, dscratch1, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f19, f13, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.s x18, f18, rmm
csrrs x18, fflags, x0
c.sub x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f15, f20 # Post data-sensitive cleanup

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