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
li x13, 0xe3d8aad8ada37e62
li x14, 0x7d880e958fd3d21e
li x15, 0xe85c3b03d4f3b7bc
li x16, 0x45f81b902afd02c9
li x17, 0xb655fa859d014984
li x18, 0x6ef9f5024ae8ea5
li x19, 0x9b2a25140e0f2ae8
li x20, 0xba0f18d0d5110637
li x8, 0x3090625ac0589a7c
fmv.d.x f13, x8
li x8, 0x6ab0f495d629ad66
fmv.d.x f14, x8
li x8, 0xa3fa0d88b8612e68
fmv.d.x f15, x8
li x8, 0x270b25e78910e737
fmv.d.x f16, x8
li x8, 0xd41310b6c04450e9
fmv.d.x f17, x8
li x8, 0xb2058c708f866259
fmv.d.x f18, x8
li x8, 0xf77125341a7afd88
fmv.d.x f19, x8
li x8, 0x31f713eebb0bfabd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1b8d648c035b2f8f
sd x10, 0(x9)
li x10, 0x105eb715ff706774
sd x10, 8(x9)
li x10, 0x86f96bfde40953eb
sd x10, 16(x9)
li x10, 0x9bb9642abbd130e4
sd x10, 24(x9)
li x10, 0xc2f62e6ce5a22300
sd x10, 32(x9)
li x10, 0xb0bc6343c882a91b
sd x10, 40(x9)
li x10, 0x9791906edcee4d
sd x10, 48(x9)
li x10, 0x5f5647194628c92e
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
fmv.w.x f19, x15
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 7(x8)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 5(x11)
c.nop
fence.i
fsqrt.s f19, f15, dyn
csrrs x14, fflags, x0
fmadd.s f17, f15, f17, f19, dyn
csrrs x19, fflags, x0
c.ebreak
fltq.d x18, f17, f15
csrrs x17, fflags, x0
li x9, 2415919069
sb x14, 7(x9)
li x8, 2415919046
sb x16, 2(x8)
fmadd.s f13, f13, f20, f18, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x14, f13, f17
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f15, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f19, f20, f18, dyn
csrrs x14, fflags, x0
li x13, 4701697260562395642
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x15, instret, x13
li x11, 2415919059
lw x17, 11(x11)
c.addiw x13, 2
fsub.d f16, f20, f19, dyn
csrrs x13, fflags, x0
fsqrt.s f16, f19, rtz
csrrs x17, fflags, x0
mulhu x20, x17, x14
li x9, 2415919069
lbu x16, 12(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 8(x10)
fcvt.d.w f13, x16
csrrs x16, fflags, x0
sltiu x17, x15, -52
c.sub x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
mulhsu x15, x17, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 20
fnmadd.d f19, f14, f15, f15, rne
csrrs x18, fflags, x0
mulw x17, x13, x13
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
remuw x18, x13, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x20
li x11, 2415919043
lb x20, 14(x11)
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
fltq.d x18, f13, f19
csrrs x14, fflags, x0
fmv.x.d x14, f14
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x20
fleq.s x14, f16, f13
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, 20
fclass.s x19, f15
csrrs x19, fflags, x0
li x18, -4044020231366072844
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x19, cycle, x18
fence.i
fcvt.s.l f19, x19, rtz
csrrs x18, fflags, x0
li x10, 2415919062
lwu x19, 10(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x14
csrrsi x20, instret, 11
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -6781520837835496161 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5604273148766884516 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x13, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1743984080 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulh x16, x20, x13
c.srai x15, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.ebreak
remu x14, x19, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x17
fcvt.w.s x20, f16, rmm
csrrs x15, fflags, x0
fence.i
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 5(x10)
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f20, f19, f15
csrrs x14, fflags, x0
divw x19, x18, x17
fadd.d f20, f16, f20, rne
csrrs x20, fflags, x0
fence.i
c.nop
li x10, 2415919051
flw f13, 12(x10)
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919067
fsd f13, 9(x8)
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x17
li x2, 2415919035
c.swsp x20, 16(sp)
fence.i
fence.i
feq.d x14, f17, f19
csrrs x17, fflags, x0
csrrsi x19, dscratch1, 5
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 8(x8)
c.andi x15, 17
fcvt.w.d x20, f19, rne
csrrs x15, fflags, x0
fltq.d x20, f20, f13
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup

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