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
li x13, 0xbbcb0433c4c47954
li x14, 0x8cdd8b8c44522f03
li x15, 0x85325f8f49ad0bd1
li x16, 0x9a0f526130b8d273
li x17, 0x833bb2da4d5d1f7c
li x18, 0x6507ca6515d50d28
li x19, 0x8373535e83c605ff
li x20, 0xb61af65c491046f1
li x8, 0xfbc65b5f20ba1411
fmv.d.x f13, x8
li x8, 0x95a0cde7f5421777
fmv.d.x f14, x8
li x8, 0xb4af6854e308f56e
fmv.d.x f15, x8
li x8, 0x7606e18b788e5576
fmv.d.x f16, x8
li x8, 0x373ccb50d17974c9
fmv.d.x f17, x8
li x8, 0x2fd4c3f8c1b2ce9e
fmv.d.x f18, x8
li x8, 0xb01275d460f6943b
fmv.d.x f19, x8
li x8, 0x9694a1998f9b2c92
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb1fc2c4593c1c122
sd x10, 0(x9)
li x10, 0x578caf2e9bb7f4ff
sd x10, 8(x9)
li x10, 0xef7eb978f48733cc
sd x10, 16(x9)
li x10, 0x1cf31f21f8c25f71
sd x10, 24(x9)
li x10, 0xb6fc641baed6ebe0
sd x10, 32(x9)
li x10, 0x84f7f7b1682d51bb
sd x10, 40(x9)
li x10, 0xdbb0b1cd06edcde4
sd x10, 48(x9)
li x10, 0x70fb97ea845cb3fc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmaxm.s f13, f17, f19
csrrs x18, fflags, x0
fle.d x17, f17, f16
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 6(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f14, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.d x13, f13, rup
csrrs x17, fflags, x0
fsub.s f14, f13, f17, rtz
csrrs x16, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 13(x10)
csrrs x16, fflags, x0
li x12, 2415919063
c.sw x13, 8(x12)
fmv.d.x f19, x17
csrrs x18, fflags, x0
fcvt.s.lu f16, x16, rtz
csrrs x17, fflags, x0
csrrci x17, dpc, 24
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fsgnj.d f20, f17, f19
csrrs x20, fflags, x0
fence.i
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 13(x12)
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 11(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x15, x20
li x11, 2415919034
fsd f17, 0(x11)
csrrs x14, fflags, x0
mulw x19, x18, x20
fence.i
mulh x15, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x15, 0xe
li x12, 2415919033
c.lw x14, 0(x12)
fsub.d f17, f16, f18, dyn
csrrs x18, fflags, x0
sllw x14, x18, x15
li x10, 2415919065
c.ld x13, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rup
csrrs x18, fflags, x0
li x2, 2415919036
c.lwsp x19, 4(sp)
fence irw, iow
c.nop
divw x16, x13, x19
slti x13, x15, 498
fcvt.s.w f15, x14, rup
csrrs x16, fflags, x0
fence.i
fcvt.lu.d x13, f13, rup
csrrs x14, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 13(x9)
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 16(x9)
csrrs x20, fflags, x0
mulhu x13, x13, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2415919062
lwu x17, 11(x8)
c.andi x13, 23
li x10, 2415919061
lh x15, 6(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x19, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.d x15, f20, dyn
csrrs x17, fflags, x0
c.srli x15, 44
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x14, 62
fence irw, iw
fcvt.d.s f19, f14
csrrs x15, fflags, x0
c.sub x14, x13
fadd.d f14, f17, f19, rdn
csrrs x19, fflags, x0
li x12, 2415919037
lhu x16, 4(x12)
li x18, 5
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x14, mcause, x18
fence.i
fleq.d x16, f13, f20
csrrs x19, fflags, x0
c.srli x15, 15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x9)
li x12, 2415919068
fsw f16, 5(x12)
csrrs x15, fflags, x0
c.addiw x17, -21
li x13, 3900169757774200696
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch1, x13
fcvt.wu.s x20, f13, rne
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x14, 53
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f19, f20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x17, f14, f15
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x13, x15, x15
andi x19, x19, 1959
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919051
lw x19, 16(x12)
fsgnj.d f15, f16, f18
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f15, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
c.addw x14, x13
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x20
rem x17, x17, x17
c.li x20, -29
ori x17, x17, 1044
fli.s f16, 1.5
csrrs x20, fflags, x0
srai x18, x14, 60
fmv.d.x f17, x18
csrrs x19, fflags, x0
li x8, 2415919051
flw f19, 10(x8)
csrrs x14, fflags, x0
fence.i
li x8, 2415919057
lw x17, 4(x8)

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