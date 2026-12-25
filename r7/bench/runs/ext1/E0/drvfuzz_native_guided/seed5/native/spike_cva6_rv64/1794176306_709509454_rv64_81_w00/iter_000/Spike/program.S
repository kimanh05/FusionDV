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
li x13, 0x74a76858babf56b
li x14, 0xd9c8a6d2bf8989a7
li x15, 0x95a47349a483d352
li x16, 0x8fe9f27896e74e10
li x17, 0x720c58b19b112dc5
li x18, 0x6921ed54fefd709f
li x19, 0x333afc3ae3a31912
li x20, 0x3fc30b03bad1e04d
li x8, 0x688f47ccc3c9bc40
fmv.d.x f13, x8
li x8, 0xd1b1a1d3058172ce
fmv.d.x f14, x8
li x8, 0x6c0da6ea75d382d6
fmv.d.x f15, x8
li x8, 0xbcf099850716e34a
fmv.d.x f16, x8
li x8, 0xa5958b4b9a9209da
fmv.d.x f17, x8
li x8, 0xe803dfec82d6fd64
fmv.d.x f18, x8
li x8, 0xd3970f117c37ba0a
fmv.d.x f19, x8
li x8, 0x6c49bc194d1a8507
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdcba47fa89c4ed86
sd x10, 0(x9)
li x10, 0x37d6a9b5815e8660
sd x10, 8(x9)
li x10, 0x49617837d4fe4a4f
sd x10, 16(x9)
li x10, 0x1536a38cb2358059
sd x10, 24(x9)
li x10, 0x80c553c5c419f1d2
sd x10, 32(x9)
li x10, 0x6e7aae68cf379c31
sd x10, 40(x9)
li x10, 0x5a3970645135238a
sd x10, 48(x9)
li x10, 0xe50013936a98ac4b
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
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x18, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
and x19, x17, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
fcvt.l.d x18, f20, rne
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 15
fcvt.lu.s x15, f17, dyn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x16
fence.i
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraw x17, x19, x19
fmaxm.s f18, f14, f19
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919061
sw x16, 2(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -1501
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f18, x17
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x13, x20
c.li x13, -27
fcvt.lu.s x13, f20, rup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x11, 2415919072
c.lw x13, 12(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x17, x16, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 11
fcvt.d.w f15, x18
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f18, f14, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi x13, 15
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x13
li x14, -9223372036854775802
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x18, mcause, x14
c.addi x16, -19
csrrwi x18, dpc, 3
c.or x13, x13
li x18, 1108061320
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, dcsr, x18
mulw x15, x20, x16
fsgnj.s f20, f17, f14
csrrs x14, fflags, x0
fmin.d f13, f19, f20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f16, f20, f14
csrrs x15, fflags, x0
fadd.s f18, f19, f17, dyn
csrrs x16, fflags, x0
fence.i
feq.s x15, f17, f15
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
mulw x17, x14, x16
fsgnj.d f15, f20, f15
csrrs x16, fflags, x0
fcvt.d.lu f18, x19, rup
csrrs x13, fflags, x0
csrrwi x19, dscratch0, 5
fcvt.wu.s x16, f14, rdn
csrrs x17, fflags, x0
fence.i
fcvt.d.s f19, f19
csrrs x13, fflags, x0
c.slli x20, 38
fence.i
li x9, 2415919049
sd x16, 14(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x19, 30
li x2, 2415919067
c.ldsp x19, 16(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x20, x18
csrrwi x16, fcsr, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.d f18, f16, f15
csrrs x14, fflags, x0
c.lui x16, 0xfffe8
fence.i
sraw x19, x13, x17
divw x15, x19, x13
csrrwi x17, mcause, 10
c.and x14, x15
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -29
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 14(x9)
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x17, x17, x17
fmv.x.w x20, f14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x20, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
fence iorw, ow
fmin.s f18, f14, f15
csrrs x16, fflags, x0
li x15, -9223372036854775808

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