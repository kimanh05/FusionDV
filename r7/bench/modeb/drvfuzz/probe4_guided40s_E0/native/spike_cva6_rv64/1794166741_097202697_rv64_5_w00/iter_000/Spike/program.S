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
li x13, 0x950765f7dbd53f8
li x14, 0x8f618fff1be23967
li x15, 0xf82e69c8868cd571
li x16, 0x2475fc73ccfdc461
li x17, 0xd060ca58a76705a8
li x18, 0x2056b89370c8ad8b
li x19, 0x3a886b8287859588
li x20, 0xb15dcf5971347419
li x8, 0x188a6f97d3570fd9
fmv.d.x f13, x8
li x8, 0x1a116ee1d99308f7
fmv.d.x f14, x8
li x8, 0xb1da58beb3e756fd
fmv.d.x f15, x8
li x8, 0xc84f8c1b9d7595e6
fmv.d.x f16, x8
li x8, 0x711b1df5925db23e
fmv.d.x f17, x8
li x8, 0xfe5f835104a10512
fmv.d.x f18, x8
li x8, 0xc0267ce76b70c71f
fmv.d.x f19, x8
li x8, 0xecc2925eb657fe56
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa69c32da3e027412
sd x10, 0(x9)
li x10, 0xe405f75ce70ef2ba
sd x10, 8(x9)
li x10, 0xd330eed901bafeea
sd x10, 16(x9)
li x10, 0xb642a3ebe9d729a1
sd x10, 24(x9)
li x10, 0xae96c0fdf3ec3a60
sd x10, 32(x9)
li x10, 0xaa19554410f78e40
sd x10, 40(x9)
li x10, 0x5fc76a85d881cb4c
sd x10, 48(x9)
li x10, 0x4701178b189fe24c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, -5993465014147685669
csrrs x18, dscratch1, x18
fence.i
li x8, 2415919064
lb x16, 6(x8)
c.lui x20, 0x1e
mulhsu x19, x13, x13
fcvt.d.w f20, x15
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
fdiv.d f16, f17, f13, rtz
csrrs x17, fflags, x0
fence.i
fmin.s f18, f18, f15
csrrs x14, fflags, x0
flt.d x20, f15, f14
csrrs x13, fflags, x0
li x11, 2415919055
flw f18, 10(x11)
csrrs x15, fflags, x0
fadd.d f19, f14, f18, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919042
fsw f16, 6(x11)
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x17
fence.i
csrrwi x19, fflags, 22
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, -1928
csrrsi x17, instret, 13
fnmadd.s f15, f19, f14, f19, rtz
csrrs x14, fflags, x0
li x2, 2415919034
c.sdsp x18, 0(sp)
c.add x13, x18
fcvtmod.w.d x18, f20, rtz
csrrs x19, fflags, x0
div x13, x15, x13
sraiw x18, x17, 12
fminm.s f17, f14, f19
csrrs x18, fflags, x0
fltq.s x19, f16, f20
csrrs x13, fflags, x0
mulw x15, x13, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x20, x16
fclass.d x14, f16
csrrs x15, fflags, x0
fence.i
fminm.d f14, f16, f15
csrrs x14, fflags, x0
c.and x15, x13
fnmadd.s f14, f16, f19, f15, rne
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x19, fflags, x0
fsqrt.s f13, f17, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919044
c.sdsp x15, 0(sp)
mulhu x19, x15, x16
fadd.s f17, f17, f17, rup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x15
c.lui x18, 0xffffb
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
xori x15, x13, 325
fnmsub.d f13, f20, f16, f20, rup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x18
csrrci x20, mcause, 5
fmsub.s f18, f20, f18, f17, dyn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 4
fmaxm.d f15, f13, f19
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x18, 432
fence.i
fleq.s x16, f19, f17
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x14
c.nop
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x15
fence.tso
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 4(x12)
fence.i
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 1(x8)
csrrs x16, fflags, x0
fence.i
lui x15, 684032
fmin.d f16, f15, f18
csrrs x16, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 14(x12)
csrrs x17, fflags, x0
c.subw x14, x13
fcvt.s.lu f15, x14, rup
csrrs x15, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 3(x10)
li x13, 2
csrrc x15, frm, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919054
fsd f17, 14(x12)
csrrs x13, fflags, x0
rem x20, x20, x14
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x19, x13
c.lui x14, 0xfffe3
fdiv.s f19, f19, f17, rup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x15, fflags, x0
fminm.d f19, f14, f20
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x15
fli.d f16, 0x1.0p-15
csrrs x14, fflags, x0
fmaxm.d f20, f19, f14
csrrs x14, fflags, x0
sllw x19, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.d f18, f13, f13
csrrs x20, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -1 # SDModel boundary_value: integer boundary operand
or x17, x15, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
csrrwi x18, mcause, 10
csrrci x18, mcause, 8
li x16, 0 # SDModel boundary_value: integer boundary operand
srli x13, x16, 2
slt x20, x19, x20
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
li x9, 2415919040
sb x17, 15(x9)
or x14, x16, x13
fence.i
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x14
fcvt.s.d f16, f13, dyn
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 21
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, dyn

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