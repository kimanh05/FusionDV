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
li x13, 0x5db532d70c554bd1
li x14, 0xc4a4bac3379dafcc
li x15, 0x195e3d2f324496ae
li x16, 0x2dd62ceeaf1c97ed
li x17, 0x137b58bd92e4af94
li x18, 0xfd88f24e7888ab02
li x19, 0x35e33e9b7f37d051
li x20, 0xcd86d4f4742ff679
li x8, 0x2c020138163b07ca
fmv.d.x f13, x8
li x8, 0xf5934955fb491a83
fmv.d.x f14, x8
li x8, 0xdfcb89d51b2f3bf8
fmv.d.x f15, x8
li x8, 0x7e1b17494fee051f
fmv.d.x f16, x8
li x8, 0x921b1275a0a8c24
fmv.d.x f17, x8
li x8, 0x2c299d6d6f8ca0e8
fmv.d.x f18, x8
li x8, 0xb9fd29d8945b070c
fmv.d.x f19, x8
li x8, 0xdc8752284f811a72
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfcf6d602b356ca05
sd x10, 0(x9)
li x10, 0x1d60641ce4a30d09
sd x10, 8(x9)
li x10, 0x5474430c70df78be
sd x10, 16(x9)
li x10, 0xe5f9f6839755e8b3
sd x10, 24(x9)
li x10, 0x9681629bec696579
sd x10, 32(x9)
li x10, 0x91b0797e253ab235
sd x10, 40(x9)
li x10, 0x4c14719220627177
sd x10, 48(x9)
li x10, 0xd5cd6d034b23144e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fsqrt.s f20, f18, dyn
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rne
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x17
c.slli x16, 44
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
fltq.s x18, f19, f13
csrrs x20, fflags, x0
c.addw x13, x14
fmul.s f17, f16, f16, rdn
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x17, x18
fence.i
fmaxm.s f14, f19, f14
csrrs x19, fflags, x0
srliw x18, x18, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f19, f17, f17, f18, rdn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 3(x9)
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x17, x13, x13
mulh x20, x20, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x19, fflags, x0
fcvt.s.w f15, x19, dyn
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x20, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x20
fltq.d x13, f16, f16
csrrs x20, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -7124804439312825156
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, dpc, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x15, x15
fnmsub.d f16, f19, f19, f20, rtz
csrrs x17, fflags, x0
or x13, x17, x15
li x8, 2415919061
lwu x13, 1(x8)
fle.s x16, f16, f17
csrrs x14, fflags, x0
fdiv.s f20, f14, f18, rtz
csrrs x14, fflags, x0
fence r, r
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x20, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f19, x13, rdn
csrrs x15, fflags, x0
c.li x13, 6
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x20, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x16, x14
fcvtmod.w.d x14, f13, rtz
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x13, x19, x16
c.nop
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, rne
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
lui x19, 274432
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x19
srli x16, x14, 6
remu x18, x16, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x15, x16, x19
fence.i
froundnx.d f19, f15, rdn
csrrs x19, fflags, x0
c.mv x14, x20
fli.s f13, 32768.0
csrrs x17, fflags, x0
fmaxm.d f17, f15, f18
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x14, x15
li x9, 2415919040
c.sd x15, 8(x9)
fence.i
c.xor x13, x15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 4(sp)
fcvt.w.d x15, f13, rdn
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x17, 37
fcvt.w.s x14, f20, dyn
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x18, f18, f17
csrrs x14, fflags, x0
li x12, 2415919036
c.lw x13, 4(x12)
xori x14, x14, -1323
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x18, 2002
fence.i
fence.i
c.addi16sp sp, 16
sll x19, x14, x19
subw x17, x17, x18
fcvt.wu.s x16, f19, rne
csrrs x19, fflags, x0
fnmsub.d f18, f18, f18, f13, rtz
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x14, 19
fence.tso
fleq.d x18, f13, f19
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4015268145824916314 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2700998292065217995 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.d f14, f15, f19
csrrs x18, fflags, x0
c.add x18, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x20, x18
xori x18, x15, -1305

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