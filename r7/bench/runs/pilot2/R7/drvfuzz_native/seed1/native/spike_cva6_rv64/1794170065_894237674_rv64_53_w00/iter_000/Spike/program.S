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
li x13, 0xf557ff7c7da25dc1
li x14, 0x5ec3ada89e01d22
li x15, 0x5b02d81dab944005
li x16, 0xef55e982c530ea86
li x17, 0xefde282da6f0f82a
li x18, 0x94aef5d41c2a1343
li x19, 0xf7692378973dab09
li x20, 0x6c9b1e38cb67eb6e
li x8, 0x70e47d83dba5094e
fmv.d.x f13, x8
li x8, 0x1f52b500b493a9e7
fmv.d.x f14, x8
li x8, 0xbf8daf67e0106e43
fmv.d.x f15, x8
li x8, 0xeb068850555ee59f
fmv.d.x f16, x8
li x8, 0x6a58489b97f9efd6
fmv.d.x f17, x8
li x8, 0xe7cb9f3d33e66944
fmv.d.x f18, x8
li x8, 0xfd704754946aac4b
fmv.d.x f19, x8
li x8, 0x4f529aece389c692
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd8102d5cdbd4045
sd x10, 0(x9)
li x10, 0xc3b875e3378fa25c
sd x10, 8(x9)
li x10, 0xc75bb28beff6db54
sd x10, 16(x9)
li x10, 0x628c087b08029347
sd x10, 24(x9)
li x10, 0xc7f74e04120b0dd0
sd x10, 32(x9)
li x10, 0x6012cb89da9ff9f6
sd x10, 40(x9)
li x10, 0xd0f06da1916e88d1
sd x10, 48(x9)
li x10, 0xa5f8aa1ccc6de47c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.l.s x14, f19, rtz
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x14, 1124729608
csrrs x13, dcsr, x14
or x14, x20, x20
fence.i
fmul.s f16, f20, f18, rtz
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
c.xor x14, x14
fence.i
ori x20, x14, 1822
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3386683701 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2780498246 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919042
c.ldsp x14, 8(sp)
fence.i
fadd.d f17, f16, f18, rmm
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
mulw x15, x18, x15
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f13, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.d f18, f19, f19
csrrs x15, fflags, x0
fmaxm.s f16, f15, f18
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, rup
csrrs x13, fflags, x0
fence.i
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x13, x20, -965
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
slti x14, x17, -278
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x19, 425984
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 31
li x17, 713731460147026055
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x13, instret, x17
li x2, 2415919049
c.swsp x19, 8(sp)
li x11, 2415919062
fsd f15, 16(x11)
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x15, fflags, x0
mulhu x13, x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f14, f15, f14
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x14, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f19, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f20, f17, f20, f13, rup
csrrs x19, fflags, x0
fnmsub.d f18, f14, f14, f15, rup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 37
rem x18, x19, x13
slliw x20, x18, 11
li x15, -3572773643549892624
csrrc x14, mtval, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f16, f14, f15
csrrs x16, fflags, x0
fcvt.s.l f14, x19, dyn
csrrs x15, fflags, x0
fence.i
c.slli x14, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f14, f19, f18
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x13, x20
fence.i
divu x14, x14, x19
fence.tso
fmul.d f14, f13, f13, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x15, x18, x17
sub x19, x16, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x17, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 2
mulw x14, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x16, fflags, x0
c.addiw x19, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 7(x12)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x19, x17, x18
fmv.x.d x18, f17
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
add x19, x17, x19
div x20, x20, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
slli x18, x16, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x13, 59
fcvt.wu.s x16, f17, rmm
csrrs x16, fflags, x0
feq.s x19, f20, f14
csrrs x19, fflags, x0
fmv.d.x f13, x13
csrrs x15, fflags, x0
and x18, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x19, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x13, x16
xor x13, x19, x15
slt x18, x14, x17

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