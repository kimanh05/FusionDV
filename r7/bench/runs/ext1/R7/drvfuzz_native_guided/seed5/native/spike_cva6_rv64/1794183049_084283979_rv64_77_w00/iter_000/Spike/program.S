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
li x13, 0x77e6a5fa2e7ed252
li x14, 0x49bdb2b29db31a17
li x15, 0xd13365353278634
li x16, 0x58bf5f220b9879e7
li x17, 0xa2914886f302d1d1
li x18, 0xdc9ac647f5feb12e
li x19, 0xa598a0ffe35a0f08
li x20, 0xe39e451351ae1da7
li x8, 0xee83914c09684049
fmv.d.x f13, x8
li x8, 0x76a749eb2e14b64d
fmv.d.x f14, x8
li x8, 0xad464757b8455d0b
fmv.d.x f15, x8
li x8, 0xa960ecefc38eac6b
fmv.d.x f16, x8
li x8, 0x401171a14371925
fmv.d.x f17, x8
li x8, 0x99e10cc8c228511c
fmv.d.x f18, x8
li x8, 0x572303abe4a156ef
fmv.d.x f19, x8
li x8, 0xc57e15aad4933e2f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd5d5f1aa5aacee98
sd x10, 0(x9)
li x10, 0x1dbed1bda60c55b9
sd x10, 8(x9)
li x10, 0xc6bf99072d001342
sd x10, 16(x9)
li x10, 0x65c57335e0d26680
sd x10, 24(x9)
li x10, 0x6cdac57260404d73
sd x10, 32(x9)
li x10, 0xcf923fce1dfe311b
sd x10, 40(x9)
li x10, 0xb3652acc26577184
sd x10, 48(x9)
li x10, 0x301a4a2032631b38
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
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, rdn
csrrs x18, fflags, x0
srai x15, x16, 25
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
fmadd.d f19, f17, f14, f14, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 55
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fadd.d f13, f15, f17, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x16, 221184
li x2, 2415919069
c.sdsp x16, 8(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
slli x19, x14, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x13, f13, dyn
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x15
c.ebreak
li x10, 2415919055
c.sw x14, 4(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x20, 1091054364
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, dcsr, x20
fleq.s x18, f16, f20
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
addw x17, x15, x16
sllw x17, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x14, f14, rtz
csrrs x19, fflags, x0
li x8, 2415919033
lh x19, 13(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x19, x15
c.addiw x17, -17
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
fadd.s f14, f20, f16, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.or x14, x14
li x2, 2415919045
c.ldsp x18, 0(sp)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f14, f20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x20, f16, f20
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919064
lw x19, 12(x12)
remw x14, x18, x16
remuw x16, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f16, 65536.0
csrrs x17, fflags, x0
li x16, -9223372036854775800
csrrc x19, mcause, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x20, 90112
fsgnjx.s f17, f17, f19
csrrs x13, fflags, x0
fcvt.s.w f19, x19, dyn
csrrs x13, fflags, x0
mulh x14, x17, x18
fli.s f13, 0.625
csrrs x14, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 5(x12)
remw x16, x20, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f20, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
addiw x20, x20, 395
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f20, f13, f20, f20, dyn
csrrs x14, fflags, x0
feq.d x16, f17, f15
csrrs x18, fflags, x0
fsgnjn.d f18, f14, f18
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 3(x11)
csrrs x15, fflags, x0
fence.i
fcvt.w.d x20, f13, rup
csrrs x14, fflags, x0
fence.i
feq.d x18, f18, f17
csrrs x17, fflags, x0
srl x16, x19, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence.i
mulhu x13, x17, x13
c.addi16sp sp, 16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x18, x15
fltq.d x19, f15, f16
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x18, x15
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x16, x14
li x2, 2415919068
c.sdsp x15, 0(sp)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x16
fle.s x13, f13, f18
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x19, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, -888
fle.d x14, f20, f16
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 4
c.subw x14, x13
fence.i
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x14
li x8, 2415919061
flw f15, 14(x8)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f20 # Post data-sensitive cleanup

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