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
li x13, 0x7bb797462c5fe793
li x14, 0x254bd97ca9aa4f93
li x15, 0xf6764c5eb4d7e8a6
li x16, 0xb76f8fbaf976873b
li x17, 0x39d7dce561ba7bec
li x18, 0x956e4830cd9ee528
li x19, 0xd6a835b69ae66074
li x20, 0x4c53d6a51e2c39ef
li x8, 0xcd4d985cc9b4e01f
fmv.d.x f13, x8
li x8, 0xf0ab59db1be7037d
fmv.d.x f14, x8
li x8, 0xebae8bf6229f9da4
fmv.d.x f15, x8
li x8, 0xac9838724003c526
fmv.d.x f16, x8
li x8, 0x7f7c44a12dc298cb
fmv.d.x f17, x8
li x8, 0x7da5a68e9cd511e6
fmv.d.x f18, x8
li x8, 0x94033010d8fe7b9a
fmv.d.x f19, x8
li x8, 0x764b0716b7e8de69
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcfd21372dc2e9761
sd x10, 0(x9)
li x10, 0xe26392e477308f63
sd x10, 8(x9)
li x10, 0xdcca5e27d04bbe4c
sd x10, 16(x9)
li x10, 0x41c1548ec330934
sd x10, 24(x9)
li x10, 0xa9b40e4681e91247
sd x10, 32(x9)
li x10, 0x64ddb130f0c9c2e5
sd x10, 40(x9)
li x10, 0x5c2f191bd8a2a6
sd x10, 48(x9)
li x10, 0xd0eb947b6d29e9f4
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
and x13, x15, x17
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x13
c.nop
c.lui x19, 0xfffe1
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x19, x15, x20
li x19, -3496209037951681874
csrrc x20, mtval, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f20, f19, f19
csrrs x18, fflags, x0
fence.i
c.srli x15, 7
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rmm
csrrs x16, fflags, x0
fltq.s x19, f15, f16
csrrs x18, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fdiv.s f18, f14, f19, dyn
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x17, fflags, x0
fli.s f14, 1.75
csrrs x15, fflags, x0
fence.i
mulhu x18, x13, x18
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, rup
csrrs x15, fflags, x0
sllw x18, x17, x17
li x15, 6161846775587088864
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, cycle, x15
c.nop
fli.s f19, 0.4375
csrrs x17, fflags, x0
fcvt.d.l f20, x17, dyn
csrrs x14, fflags, x0
fcvt.s.l f19, x16, rup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x18, x18
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 15(x11)
fcvt.d.w f18, x16
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x19, x18, -1030
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x15, fflags, x0
csrrci x19, cycle, 23
c.add x20, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x20
fence.i
li x12, 2415919051
fsw f16, 4(x12)
csrrs x15, fflags, x0
fleq.s x17, f20, f19
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 33
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
fcvt.w.s x18, f20, rtz
csrrs x15, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 5(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -6495225249380064867 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fltq.s x18, f15, f19
csrrs x18, fflags, x0
fcvt.s.d f16, f16, rdn
csrrs x14, fflags, x0
mul x13, x14, x16
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 9(x8)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x13
li x8, 2415919065
ld x19, 5(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x13
fence.i
srai x18, x15, 34
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x19, x19
feq.d x16, f16, f16
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.d.x f15, x15
csrrs x14, fflags, x0
fminm.s f14, f17, f17
csrrs x13, fflags, x0
fnmadd.d f18, f19, f13, f13, dyn
csrrs x14, fflags, x0
fclass.s x15, f17
csrrs x17, fflags, x0
li x9, 2415919034
sh x17, 11(x9)
csrrwi x18, fflags, 28
li x2, 2415919061
c.swsp x16, 12(sp)
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x16
fmin.s f18, f13, f14
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x20, x16, x18
fence.tso
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 4(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, dyn
csrrs x20, fflags, x0
fleq.d x20, f19, f19
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rmm
csrrs x15, fflags, x0
fcvt.d.l f18, x20, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x14, x20, x13
li x2, 2415919050
c.sdsp x13, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x16, x17
fclass.s x20, f15
csrrs x14, fflags, x0
c.subw x14, x14
flt.s x15, f14, f13
csrrs x14, fflags, x0
fsgnjx.d f19, f19, f18
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 10(x10)
csrrs x14, fflags, x0
csrrwi x15, dpc, 20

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