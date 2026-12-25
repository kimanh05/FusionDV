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
li x13, 0x2c63787d09f147d2
li x14, 0x5bc82399975bb2dc
li x15, 0x1f2a2d00b16630df
li x16, 0xce3c4312dea06aab
li x17, 0xbcf4300f110e92a5
li x18, 0x62fc2e71fb334192
li x19, 0x8c584bf6895e0039
li x20, 0xd6795c4869ed069e
li x8, 0x4c1e9bc5d7306c2a
fmv.d.x f13, x8
li x8, 0x1fe72ab1ad3483cd
fmv.d.x f14, x8
li x8, 0x55ae297c795ae253
fmv.d.x f15, x8
li x8, 0x8e4dae227f186f43
fmv.d.x f16, x8
li x8, 0x214d82c13489e07a
fmv.d.x f17, x8
li x8, 0x1eb01b820312c54e
fmv.d.x f18, x8
li x8, 0x144f596905dafc05
fmv.d.x f19, x8
li x8, 0x9f67d66c7e99d7aa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe377a7fdf756f0c1
sd x10, 0(x9)
li x10, 0x5899e4359a9cda40
sd x10, 8(x9)
li x10, 0xec82a2fed4a2bdc5
sd x10, 16(x9)
li x10, 0xe73c9aaeac1a1646
sd x10, 24(x9)
li x10, 0xe5b43703ec7bc96a
sd x10, 32(x9)
li x10, 0xaf9e4cd91983d114
sd x10, 40(x9)
li x10, 0xa7f4f80d0470156d
sd x10, 48(x9)
li x10, 0xac11c3add4dafc0b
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
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x19
fsgnj.s f19, f16, f16
csrrs x13, fflags, x0
fence.i
c.li x20, -17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919034
flw f18, 13(x11)
csrrs x17, fflags, x0
lui x15, 241664
fcvt.s.w f15, x18, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -24
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
divuw x20, x15, x17
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, rdn
csrrs x19, fflags, x0
li x2, 2415919043
c.sdsp x18, 8(sp)
remuw x19, x17, x16
fmaxm.s f15, f18, f16
csrrs x20, fflags, x0
fadd.d f19, f15, f13, dyn
csrrs x16, fflags, x0
srlw x17, x15, x15
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x17
froundnx.s f18, f13, rdn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltu x13, x15, x16
csrrwi x13, dscratch1, 17
fsgnj.d f16, f18, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x13
fmax.s f18, f19, f14
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x18, x15, 7
fminm.s f14, f20, f19
csrrs x17, fflags, x0
fence.i
c.xor x15, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x18, x18
li x11, 2415919052
lh x17, 14(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x18, f20, f19
csrrs x16, fflags, x0
li x13, 6329724167294740390
csrrw x20, instret, x13
fcvt.lu.d x19, f19, rdn
csrrs x19, fflags, x0
remuw x15, x20, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.wu f19, x13, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x18
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f17, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 30
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f20, f17, f14, f15, rup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x17, fflags, x0
fadd.d f17, f18, f20, rtz
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
xori x19, x15, 612
c.nop
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, dyn
csrrs x16, fflags, x0
fence.i
fsub.d f16, f14, f15, dyn
csrrs x15, fflags, x0
fltq.d x19, f18, f18
csrrs x14, fflags, x0
mulhsu x15, x13, x20
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 15(x9)
remu x14, x18, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rtz
csrrs x13, fflags, x0
divuw x17, x17, x14
fmax.s f16, f17, f18
csrrs x13, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
fmul.d f17, f20, f19, rmm
csrrs x19, fflags, x0
rem x19, x20, x20
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x13
ori x18, x17, 388
sraw x15, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3638502500795354356 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5745703528545058263 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
xor x14, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 48
fence.i
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 8(x9)
fminm.s f17, f17, f19
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x18, x14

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