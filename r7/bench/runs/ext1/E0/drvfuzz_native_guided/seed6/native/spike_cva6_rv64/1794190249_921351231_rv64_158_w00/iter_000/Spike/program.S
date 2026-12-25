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
li x13, 0xcfc19e420f5b5e03
li x14, 0xc65d4e99f7620c30
li x15, 0xf6f0504d000dda6d
li x16, 0x97fad5942576d3f5
li x17, 0x1076ffd61066235b
li x18, 0xcb208174cca5cbf8
li x19, 0x33627b494d39f90d
li x20, 0xd3490ad8710636ef
li x8, 0x3e4dc8e2b6a2d11a
fmv.d.x f13, x8
li x8, 0xb8eef2767046df3a
fmv.d.x f14, x8
li x8, 0x54476f2a2ead1b94
fmv.d.x f15, x8
li x8, 0x434807ee87a0201e
fmv.d.x f16, x8
li x8, 0x8a116526827c6c98
fmv.d.x f17, x8
li x8, 0x29f0cdb374d3f3e0
fmv.d.x f18, x8
li x8, 0x5762c3aae4ffbea
fmv.d.x f19, x8
li x8, 0xed5e7006113886d9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x195a5c2e3c699806
sd x10, 0(x9)
li x10, 0x6c7cba65ce5fa850
sd x10, 8(x9)
li x10, 0x87f02e5330c414f4
sd x10, 16(x9)
li x10, 0x6f12d559959f5889
sd x10, 24(x9)
li x10, 0x59600650338a3fae
sd x10, 32(x9)
li x10, 0xec8ac9cfee07312a
sd x10, 40(x9)
li x10, 0x82191773b48af649
sd x10, 48(x9)
li x10, 0x3dca306ffe16e61d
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
c.li x13, -28
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, rdn
csrrs x15, fflags, x0
fcvt.s.wu f20, x20, dyn
csrrs x17, fflags, x0
fadd.s f15, f17, f14, rtz
csrrs x13, fflags, x0
sll x18, x18, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x15, x16, x18
fence.i
csrrci x17, cycle, 15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f19, f18, f17, f19, dyn
csrrs x14, fflags, x0
fltq.d x20, f18, f15
csrrs x16, fflags, x0
fnmadd.d f17, f16, f16, f13, dyn
csrrs x20, fflags, x0
divw x13, x20, x17
fence.i
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x12)
remuw x13, x19, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x16, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 61
li x12, 2415919070
flw f19, 2(x12)
csrrs x13, fflags, x0
fcvt.d.s f20, f15
csrrs x18, fflags, x0
fcvt.s.lu f16, x16, dyn
csrrs x14, fflags, x0
fli.d f14, 16.0
csrrs x14, fflags, x0
fsgnjn.d f19, f19, f19
csrrs x14, fflags, x0
c.subw x14, x15
c.xor x15, x13
remuw x16, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrci x14, mtval, 31
fcvt.s.l f15, x17, dyn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 7(x12)
csrrs x16, fflags, x0
fli.s f15, 0x1.0p-3
csrrs x15, fflags, x0
fsub.s f19, f18, f18, rup
csrrs x13, fflags, x0
fence.i
mulhu x19, x16, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3745102831 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3523691660 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f15, f19, f19, f13, rdn
csrrs x19, fflags, x0
csrrwi x18, dcsr, 30
lui x13, 319488
fence.i
fence i, o
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 15
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x15, x16, x18
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 1(x9)
csrrs x15, fflags, x0
c.xor x13, x14
fltq.d x19, f19, f13
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
or x16, x13, x17
fmin.d f20, f17, f18
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, 6
fcvt.s.wu f14, x18, dyn
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x14
fence.i
mul x13, x19, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
and x15, x17, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x19
fli.s f16, 0.5
csrrs x15, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, rup
csrrs x15, fflags, x0
fcvt.d.lu f20, x19, rne
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 15
li x11, 2415919055
c.lw x15, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
srli x20, x13, 51
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
add x19, x17, x18
fcvt.s.wu f16, x17, rup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 58
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 10(x12)
remuw x16, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919066
c.swsp x18, 16(sp)
divu x15, x13, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 62
remuw x17, x14, x20
sltiu x19, x20, 195
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 16(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919039
c.sdsp x15, 16(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 22
li x8, 2139095040 # Pseudo instruction for data-sensitive setup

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