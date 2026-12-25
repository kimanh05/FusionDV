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
li x13, 0xb6ece5bfa870c472
li x14, 0xb3e83d2de16775f6
li x15, 0x36f2d2b67b5ae3d1
li x16, 0x4d050fa2165c5d8c
li x17, 0x72082cf48fdc1caf
li x18, 0x49c44755326ce81c
li x19, 0x750ea8b03ce39729
li x20, 0x61a6a146bd1d8bb4
li x8, 0x58d9579762f3caef
fmv.d.x f13, x8
li x8, 0x1a2fcd0c7f986dcc
fmv.d.x f14, x8
li x8, 0xbd0ef6a053b25de8
fmv.d.x f15, x8
li x8, 0xa0619040eca57313
fmv.d.x f16, x8
li x8, 0xaf0df69037726523
fmv.d.x f17, x8
li x8, 0x69be909606f6d215
fmv.d.x f18, x8
li x8, 0xaac73b549a435297
fmv.d.x f19, x8
li x8, 0x6286219584eb3a35
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2085ea20bb954d02
sd x10, 0(x9)
li x10, 0x305de7130413f868
sd x10, 8(x9)
li x10, 0x4780a89ee810b758
sd x10, 16(x9)
li x10, 0xc5d2b7c148ee0554
sd x10, 24(x9)
li x10, 0xcf53489926c7c514
sd x10, 32(x9)
li x10, 0x73ee4f595b0043e4
sd x10, 40(x9)
li x10, 0x499c86008524be4e
sd x10, 48(x9)
li x10, 0x4b7234e3596cf0c0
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
remu x19, x20, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2764754164484357617
csrrc x18, mscratch, x14
fmadd.s f14, f15, f20, f16, rup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rdn
csrrs x15, fflags, x0
c.ebreak
remw x19, x18, x17
fence.i
c.mv x14, x20
fence.i
subw x17, x17, x15
c.andi x13, -11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f15, f18, f16, rmm
csrrs x13, fflags, x0
fdiv.s f19, f13, f16, rdn
csrrs x14, fflags, x0
fnmadd.s f17, f16, f20, f13, rne
csrrs x15, fflags, x0
c.addi x19, 12
li x2, 2415919064
c.swsp x18, 16(sp)
mulhu x15, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
srli x20, x14, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x14, x17, x17
fcvt.wu.s x17, f18, dyn
csrrs x14, fflags, x0
fcvt.s.lu f20, x17, dyn
csrrs x14, fflags, x0
fmaxm.d f15, f14, f17
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x19
c.xor x13, x14
fence.i
li x12, 2415919061
c.sd x13, 8(x12)
fsgnjx.d f18, f19, f13
csrrs x19, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x16
lui x13, 929792
c.addw x13, x14
fminm.s f15, f16, f13
csrrs x15, fflags, x0
lui x19, 462848
li x18, 341838180155482722
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x18
fsgnj.d f20, f16, f18
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x18, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x20, x16, -1327
remu x18, x15, x19
fcvt.s.lu f14, x16, dyn
csrrs x17, fflags, x0
sltiu x19, x20, 168
flt.s x19, f16, f19
csrrs x15, fflags, x0
li x2, 2415919060
c.ldsp x16, 16(sp)
fmaxm.d f15, f16, f18
csrrs x17, fflags, x0
c.xor x13, x13
fle.s x16, f20, f20
csrrs x18, fflags, x0
feq.s x13, f18, f15
csrrs x19, fflags, x0
mulhu x13, x15, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.s f15, f15, f16, dyn
csrrs x16, fflags, x0
remuw x18, x19, x19
fence.i
fence.i
fmin.s f16, f14, f14
csrrs x20, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 15(x8)
fli.d f16, 0x1.0p-8
csrrs x13, fflags, x0
and x18, x19, x18
fsub.d f13, f18, f19, dyn
csrrs x13, fflags, x0
mul x19, x16, x20
fmax.s f17, f17, f17
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919072
lbu x13, 16(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x13, fflags, x0
li x14, -8481840969892866790
csrrw x14, mtval2, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x13
remw x18, x13, x13
c.slli x16, 24
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x14, fflags, x0
li x8, 2415919046
c.ld x14, 8(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x16, x16
fmul.d f17, f17, f19, dyn
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, rtz
csrrs x20, fflags, x0
li x9, 2415919046
ld x19, 10(x9)
divuw x15, x19, x14
c.xor x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.add x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, rne
csrrs x16, fflags, x0
fence o, ir
li x2, 2415919041
c.swsp x13, 4(sp)
fence.i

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