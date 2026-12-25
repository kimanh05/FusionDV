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
li x13, 0x8d6ddf066f218db6
li x14, 0xb5ae88b51a24437c
li x15, 0x726c541fdb1d6c2b
li x16, 0xf88d99672bfa75bb
li x17, 0x626d26a04875cb63
li x18, 0x5a59a4dd115e5d6e
li x19, 0x7172b53bee25e86
li x20, 0xb5fdcb42d30d4abc
li x8, 0xe70818663e8aeb2c
fmv.d.x f13, x8
li x8, 0xd6290a5b24b0260f
fmv.d.x f14, x8
li x8, 0x1e103642e5b53a27
fmv.d.x f15, x8
li x8, 0x127774c0f4ba6263
fmv.d.x f16, x8
li x8, 0xd50829ada3cb9087
fmv.d.x f17, x8
li x8, 0x1f45a3f559c42c69
fmv.d.x f18, x8
li x8, 0x11063b3976b36fd2
fmv.d.x f19, x8
li x8, 0xf1801674a237a88c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeeb77f02ac9a143
sd x10, 0(x9)
li x10, 0xc9b7086a8548c41
sd x10, 8(x9)
li x10, 0x9866d508972f0695
sd x10, 16(x9)
li x10, 0xe929b173477cb44
sd x10, 24(x9)
li x10, 0xdac95070910deb32
sd x10, 32(x9)
li x10, 0x2af761769936e7b1
sd x10, 40(x9)
li x10, 0xcd3ec176119aeb49
sd x10, 48(x9)
li x10, 0x6c7170bcafe59795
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
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fround.d f16, f17, rup
csrrs x14, fflags, x0
fminm.s f13, f17, f17
csrrs x17, fflags, x0
fence.i
li x2, 2415919062
c.swsp x13, 12(sp)
csrrci x14, instret, 4
srliw x20, x20, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x12)
c.srli x14, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x16, 32
fence.i
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 7(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f16, f20, rne
csrrs x17, fflags, x0
flt.s x16, f17, f16
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 29
li x2, 2415919037
c.sdsp x19, 16(sp)
fence.i
li x12, 2415919057
c.sw x15, 12(x12)
fence.i
rem x19, x20, x13
fmv.w.x f14, x15
csrrs x13, fflags, x0
fleq.s x17, f16, f20
csrrs x17, fflags, x0
slt x19, x16, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f13, f14, f13
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x20, x17
fmadd.s f14, f13, f20, f20, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f18, f20, dyn
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x17
fcvt.d.w f14, x20
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -1952
li x12, 2415919071
lbu x19, 1(x12)
fcvt.s.l f16, x19, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 11
fmul.d f17, f14, f15, dyn
csrrs x20, fflags, x0
fsgnjn.d f15, f18, f16
csrrs x19, fflags, x0
csrrwi x18, fflags, 28
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x17, x18, -645
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 1444
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x17, 20
fence ir, rw
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -5
fsqrt.s f16, f20, rne
csrrs x18, fflags, x0
fminm.d f19, f16, f14
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f14, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.d x20, f15
csrrs x19, fflags, x0
divw x13, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f20, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8947793675167710120 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -689371913854158119 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 12
fnmsub.d f16, f14, f17, f17, dyn
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f16, f15, f19, f19, dyn
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, dyn
csrrs x19, fflags, x0
c.mv x13, x16
fli.d f13, 0x1.0p-16
csrrs x19, fflags, x0
c.or x13, x13
fleq.d x16, f13, f17
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x13, x19
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x2, 2415919072
c.swsp x16, 8(sp)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fence.i
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 0(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x13
c.slli x19, 9
slt x19, x17, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 16
fcvt.l.s x20, f20, rmm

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