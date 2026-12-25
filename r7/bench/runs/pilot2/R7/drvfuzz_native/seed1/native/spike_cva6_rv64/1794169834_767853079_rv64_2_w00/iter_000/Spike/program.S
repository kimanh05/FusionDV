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
li x13, 0x2e62b406057d293a
li x14, 0x2f76ec78cae9a01d
li x15, 0x533bbe6905f9e36
li x16, 0xfcb411fe93f36b41
li x17, 0x2015138bad934842
li x18, 0x901c3a64340a8a61
li x19, 0xff6ad9c7a50778ac
li x20, 0xc021c9e9d6616649
li x8, 0xf947234599b6d8a5
fmv.d.x f13, x8
li x8, 0x23969096226cbed0
fmv.d.x f14, x8
li x8, 0xd604aaa6ed2518f9
fmv.d.x f15, x8
li x8, 0x6ee12bcd9ede45f4
fmv.d.x f16, x8
li x8, 0x5b6923a681e3cae0
fmv.d.x f17, x8
li x8, 0xf993b258d12bd3e7
fmv.d.x f18, x8
li x8, 0x7d3e6048261f59a1
fmv.d.x f19, x8
li x8, 0xec8d9c7d590a07bb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5abe69f53baecd0b
sd x10, 0(x9)
li x10, 0xe4d7a5470f92f68c
sd x10, 8(x9)
li x10, 0xc6731a3ec6abf83b
sd x10, 16(x9)
li x10, 0xdf28f66f02ef185f
sd x10, 24(x9)
li x10, 0x45e5d13f185cdba3
sd x10, 32(x9)
li x10, 0x3e9ec574fd464d5d
sd x10, 40(x9)
li x10, 0x149e293901b97122
sd x10, 48(x9)
li x10, 0x14099c39ef9809c2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x17, x14, x16
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, rne
csrrs x16, fflags, x0
feq.d x19, f20, f20
csrrs x19, fflags, x0
fsgnj.d f18, f15, f17
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f19, f14, f17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x20, 1102591898157572183
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval, x20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
divu x20, x20, x14
fmv.d.x f18, x17
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
fmadd.d f14, f13, f14, f14, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x16, -22
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.w.x f13, x17
csrrs x14, fflags, x0
li x12, 2415919062
lb x18, 9(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x20, x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f15, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x14
fmv.d.x f16, x16
csrrs x15, fflags, x0
fence.i
c.mv x17, x18
fmaxm.s f16, f15, f14
csrrs x16, fflags, x0
fence.i
c.slli x13, 5
fli.d f19, 1.25
csrrs x17, fflags, x0
sltiu x13, x16, 796
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x13
csrrsi x13, mtval, 4
fence.i
addi x18, x16, -180
c.li x13, 21
fcvt.s.l f17, x16, rtz
csrrs x13, fflags, x0
li x15, -2362121373366714277
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x18, time, x15
fmaxm.d f14, f13, f14
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x16
ori x13, x16, 885
fsgnjx.d f18, f15, f16
csrrs x13, fflags, x0
fence.i
c.subw x15, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, dyn
csrrs x15, fflags, x0
fminm.d f15, f18, f16
csrrs x18, fflags, x0
sltiu x16, x17, 568
fnmadd.s f16, f18, f13, f18, rne
csrrs x18, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x18, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence or, or
fmsub.d f18, f16, f19, f19, rne
csrrs x17, fflags, x0
fence.i
fcvt.d.l f19, x15, rdn
csrrs x15, fflags, x0
or x20, x17, x18
csrrci x13, mcause, 30
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x16, x20
sllw x13, x18, x16
fmul.d f16, f13, f14, rmm
csrrs x16, fflags, x0
fsgnj.d f15, f16, f13
csrrs x19, fflags, x0
remu x15, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1798635683 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3785104212 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x20, f14, f16
csrrs x16, fflags, x0
remu x13, x15, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x19, rne
csrrs x20, fflags, x0
c.addiw x20, 31
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x14, x18, -2021
li x13, -479764428039238437
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, dscratch0, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, 1880
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x17, x19, x16
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x17, x18
fadd.d f18, f20, f14, rdn
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 8(x11)
li x2, 2415919034
c.sdsp x13, 16(sp)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x17, x13
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 49
li x8, 2415919060
flw f18, 5(x8)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f14, f19, f20, rup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
remw x13, x16, x14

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