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
li x13, 0x177bf1dcf0f4e575
li x14, 0xdc1f3e7e72a196b0
li x15, 0x6ef51626130a6611
li x16, 0x5fe24df090c7b625
li x17, 0x7dbf5456c605dacd
li x18, 0xf16f8898863a8130
li x19, 0x1355884db1966468
li x20, 0x73b955e1887ae5af
li x8, 0x84c5fa173aa92dab
fmv.d.x f13, x8
li x8, 0xc1e79f7db671f903
fmv.d.x f14, x8
li x8, 0xfc95503f65985fd9
fmv.d.x f15, x8
li x8, 0x1362170b25443cd3
fmv.d.x f16, x8
li x8, 0xa905a3a9e4cb9dca
fmv.d.x f17, x8
li x8, 0x1f4e970d7d3286f0
fmv.d.x f18, x8
li x8, 0x18b322fcbcff89b3
fmv.d.x f19, x8
li x8, 0x4c4ceed64161ce7e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb3c0ceac06e95698
sd x10, 0(x9)
li x10, 0xc62bd86bfda5683d
sd x10, 8(x9)
li x10, 0xdc718202aa9f6383
sd x10, 16(x9)
li x10, 0x47e14b8c1b1eba0f
sd x10, 24(x9)
li x10, 0x2bb659d2599d32aa
sd x10, 32(x9)
li x10, 0x2c1565d420cfc526
sd x10, 40(x9)
li x10, 0x802d42969522cd23
sd x10, 48(x9)
li x10, 0xc934748d65db96de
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
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x17, x14
fsqrt.s f18, f19, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f16, f18, f18
csrrs x16, fflags, x0
fcvt.s.w f13, x16, rmm
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
fence w, ir
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x16, 11
fminm.d f20, f15, f19
csrrs x13, fflags, x0
sll x14, x14, x20
c.mv x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, dyn
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x17, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x17, x19
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x15, x19
c.lui x15, 0x12
fence.i
fence.i
fli.s f14, nan
csrrs x16, fflags, x0
div x13, x20, x14
sltiu x13, x15, -787
remu x14, x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919059
lw x13, 9(x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x14
li x9, 2415919056
lh x17, 5(x9)
flt.d x16, f17, f19
csrrs x14, fflags, x0
mul x14, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence iorw, rw
fsub.d f15, f19, f14, rup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f15, x16, rup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x19, x19, 31
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.w f14, x18
csrrs x20, fflags, x0
fmaxm.s f17, f15, f15
csrrs x14, fflags, x0
fmv.x.d x17, f14
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 63
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x9)
li x9, 2415919059
fld f14, 16(x9)
csrrs x13, fflags, x0
fence.i
c.subw x13, x15
fcvt.s.d f13, f20, dyn
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f14, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919055
c.lwsp x15, 8(sp)
mulw x14, x13, x16
fcvt.s.d f18, f13, dyn
csrrs x14, fflags, x0
fminm.s f13, f15, f13
csrrs x16, fflags, x0
li x9, 2415919062
c.sd x14, 16(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x19
c.mv x18, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rtz
csrrs x19, fflags, x0
li x9, 2415919041
lw x13, 7(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x14, x13
fmv.w.x f15, x17
csrrs x17, fflags, x0
fmadd.s f15, f13, f15, f18, dyn
csrrs x14, fflags, x0
c.andi x15, -13
c.andi x15, 5
fence.i
fence.tso
fleq.s x15, f18, f13
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x19, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x19, 180224
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x12)
fleq.s x19, f17, f18
csrrs x20, fflags, x0
fence.i
fsgnjx.d f14, f18, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f15, f19, dyn
csrrs x14, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 16(x10)
fence.i
mulh x20, x17, x20
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 7(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8306956391320133745 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -8513988270515064377 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 22
csrrsi x20, cycle, 1
fleq.s x20, f18, f15
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x20, x15, 272
li x15, 1 # SDModel boundary_value: integer boundary operand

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