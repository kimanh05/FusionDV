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
li x13, 0xf9d542e437c60413
li x14, 0x3155bef4d05ce634
li x15, 0xc7877898e8fc83f9
li x16, 0x432f77f7751ff074
li x17, 0xe1f1b6a1d84d6c56
li x18, 0xb2f290a5b4c10b05
li x19, 0xe4c527f30312018a
li x20, 0xad5bae6f045996d4
li x8, 0xf193088b61499a03
fmv.d.x f13, x8
li x8, 0xc9a0ad9178a0cdb5
fmv.d.x f14, x8
li x8, 0x29c94386ffcd9062
fmv.d.x f15, x8
li x8, 0x1b1300bf40a0c9cd
fmv.d.x f16, x8
li x8, 0xa18c74b04687cd81
fmv.d.x f17, x8
li x8, 0x4df4c6f268e790ab
fmv.d.x f18, x8
li x8, 0xbcc766bd987dfb42
fmv.d.x f19, x8
li x8, 0x929b00ac0461d37c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcec70c2b56772aa
sd x10, 0(x9)
li x10, 0x469b61b5e6fb901a
sd x10, 8(x9)
li x10, 0x167dce13b035dc4a
sd x10, 16(x9)
li x10, 0xbe70a5fa593599c9
sd x10, 24(x9)
li x10, 0x1114c6719c287706
sd x10, 32(x9)
li x10, 0x492c09cfe1b193a3
sd x10, 40(x9)
li x10, 0x993e6f3855e84b3a
sd x10, 48(x9)
li x10, 0x472da59c6c9aeafd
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
c.addi16sp sp, 16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 23
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x18, x15
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x20, x17
froundnx.s f16, f15, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f17, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x16, f19, f20
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x15, fflags, x0
fence.i
fcvt.lu.s x14, f19, dyn
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
sltiu x19, x15, -1591
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4750176807714014906 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6502785453478701385 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmax.s f17, f18, f17
csrrs x16, fflags, x0
addi x14, x14, 1031
fcvt.lu.d x13, f17, rtz
csrrs x16, fflags, x0
fmv.w.x f17, x20
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f17, f13, f20
csrrs x15, fflags, x0
li x12, 2415919046
lhu x16, 9(x12)
fence.i
fltq.s x15, f16, f20
csrrs x14, fflags, x0
fence.i
fmul.s f15, f15, f17, rdn
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x14
li x2, 2415919037
c.lwsp x20, 16(sp)
remu x20, x19, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5719437628615204760 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 5391129219354186942 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1446186815 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 357158795 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x18, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 13(x8)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.li x20, 29
sraiw x20, x15, 23
fsub.d f19, f13, f15, rdn
csrrs x18, fflags, x0
sllw x18, x14, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x14
li x13, -3191666442800354475
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, time, x13
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
c.lui x17, 0x4
fence.i
fclass.s x17, f15
csrrs x13, fflags, x0
sllw x19, x16, x14
mulhsu x17, x18, x19
fsgnjx.s f13, f14, f19
csrrs x19, fflags, x0
fltq.s x20, f15, f20
csrrs x13, fflags, x0
fsgnj.d f18, f18, f19
csrrs x20, fflags, x0
fence.i
mulh x19, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sub x13, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x10)
fcvt.d.wu f18, x14
csrrs x14, fflags, x0
fleq.d x13, f19, f20
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x17
c.ebreak
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rmm
csrrs x16, fflags, x0
fsgnjx.d f20, f14, f17
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x13
csrrsi x18, fcsr, 5
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x17
c.mv x17, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x19, x14
li x11, 2415919044
c.ld x14, 8(x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, dyn
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f13, f19, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x17, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x15
remu x13, x20, x19
fmul.d f18, f19, f18, dyn
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x16
srlw x13, x17, x19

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