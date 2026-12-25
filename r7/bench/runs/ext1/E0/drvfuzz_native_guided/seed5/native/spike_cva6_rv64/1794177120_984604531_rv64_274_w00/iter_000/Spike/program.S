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
li x13, 0x8429d04d8f769537
li x14, 0x9cc70708a9e337f3
li x15, 0x4919bc6e36084ea9
li x16, 0x5a470de3dc7dab5e
li x17, 0xfe3008492f8794a7
li x18, 0x37f666c4544718e2
li x19, 0x9ae1201f73b07223
li x20, 0xc76d82026db9e111
li x8, 0x8f5cbff6ffb7f67a
fmv.d.x f13, x8
li x8, 0x50d78b70234a6191
fmv.d.x f14, x8
li x8, 0xbe0c1374f8a52647
fmv.d.x f15, x8
li x8, 0x78fe8dca5724dcf
fmv.d.x f16, x8
li x8, 0x8b8d81e2b3721e31
fmv.d.x f17, x8
li x8, 0xcdd4ea6cfd4081ba
fmv.d.x f18, x8
li x8, 0xe32ef966cdbcacfe
fmv.d.x f19, x8
li x8, 0xf42ae17b7a49472c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe73fd141f5faa78e
sd x10, 0(x9)
li x10, 0x4f2a8c29824af349
sd x10, 8(x9)
li x10, 0x4dc1739f43ac588f
sd x10, 16(x9)
li x10, 0x8675dbcb5e7ccda1
sd x10, 24(x9)
li x10, 0x92e94c25361a25a8
sd x10, 32(x9)
li x10, 0x51f4b2df8c79c1c0
sd x10, 40(x9)
li x10, 0x389d66f5920bccf5
sd x10, 48(x9)
li x10, 0xd1ed985ed82f65ec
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
csrrsi x18, mtval2, 17
c.sub x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f15, f14, f14, f16, rtz
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, rup
csrrs x15, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 15(x12)
csrrs x18, fflags, x0
xor x20, x20, x17
fmax.d f13, f15, f15
csrrs x17, fflags, x0
fleq.s x18, f20, f19
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x13, x20
fround.s f15, f19, rdn
csrrs x13, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 4(x12)
csrrs x15, fflags, x0
c.addi x20, -8
fltq.s x20, f16, f14
csrrs x14, fflags, x0
fmsub.s f19, f20, f13, f20, dyn
csrrs x18, fflags, x0
fence.i
c.slli x20, 58
c.ebreak
csrrsi x15, mtval2, 1
fminm.s f15, f13, f18
csrrs x15, fflags, x0
fence.i
fmaxm.s f17, f18, f13
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x18
c.li x13, -10
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fli.d f20, 16.0
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f17, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x19, x14, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x20, fflags, x0
c.ebreak
c.andi x13, -12
fcvt.d.lu f15, x19, rdn
csrrs x17, fflags, x0
divuw x15, x15, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fcvt.wu.d x17, f20, dyn
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 8(x9)
fcvt.lu.d x17, f19, dyn
csrrs x14, fflags, x0
fence.i
fsgnjn.s f14, f17, f18
csrrs x15, fflags, x0
fsgnjx.d f19, f15, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 11
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x10, 2415919061
fld f18, 1(x10)
csrrs x20, fflags, x0
fence.i
add x16, x17, x18
feq.d x14, f20, f18
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x14
c.nop
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 7(x10)
li x8, 2415919072
sd x13, 11(x8)
fsqrt.s f17, f17, rup
csrrs x17, fflags, x0
fleq.d x19, f20, f17
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 10(x12)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f16, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x13, x20, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, -14
li x12, 2415919042
lw x13, 9(x12)
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fnmadd.s f13, f14, f19, f16, dyn
csrrs x19, fflags, x0
fmax.d f17, f20, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 10
fround.s f15, f14, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x13
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x19, x19
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f20, f20, f18
csrrs x13, fflags, x0
li x2, 2415919069
c.ldsp x18, 0(sp)
fence.i
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 11
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x13
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 8(x10)
csrrs x13, fflags, x0
c.srli x14, 17
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, 1571
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x18, 1870
c.sub x14, x14
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
add x16, x15, x18
fminm.s f18, f17, f20
csrrs x15, fflags, x0
divu x16, x15, x16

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