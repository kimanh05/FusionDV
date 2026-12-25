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
li x13, 0xcda52b52257c18bc
li x14, 0xcf22725c62cf6352
li x15, 0xfb4c5e3bc1eaf761
li x16, 0x6233d8d6bb75e271
li x17, 0xeb1b90924aa3cb0b
li x18, 0x95d23064ea711070
li x19, 0x77ab104a54737dad
li x20, 0x54b04324dbc354db
li x8, 0x6b873d5828bed79d
fmv.d.x f13, x8
li x8, 0xee385b93276072
fmv.d.x f14, x8
li x8, 0x585b555e796ed267
fmv.d.x f15, x8
li x8, 0x112fa4eae0df5f7e
fmv.d.x f16, x8
li x8, 0x4d2999730ca7ab2
fmv.d.x f17, x8
li x8, 0xd80ba6bfbbe8e0ca
fmv.d.x f18, x8
li x8, 0x718d13bf721982bc
fmv.d.x f19, x8
li x8, 0xe14db3bce68ae49c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9519aa951d849a42
sd x10, 0(x9)
li x10, 0xa4d57a7f75d146a2
sd x10, 8(x9)
li x10, 0x21dc75a8c29b3467
sd x10, 16(x9)
li x10, 0x217b6fe4a742f5d5
sd x10, 24(x9)
li x10, 0x97def368c21936fb
sd x10, 32(x9)
li x10, 0x8c6beb06dfa27a56
sd x10, 40(x9)
li x10, 0x982b14e536ef23ea
sd x10, 48(x9)
li x10, 0x471d3da36249933e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x17, 0xffff9
divw x20, x16, x14
fle.s x19, f17, f13
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 0(x12)
fcvt.s.lu f15, x17, rne
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x14, 1353
mulh x14, x15, x18
fleq.s x16, f19, f15
csrrs x17, fflags, x0
mulw x13, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f20, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.andi x13, -11
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addw x16, x17, x19
fcvtmod.w.d x14, f15, rtz
csrrs x17, fflags, x0
fround.d f16, f16, dyn
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 15
fltq.d x19, f14, f13
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, rtz
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x13, x14, x20
fmul.s f16, f15, f13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
remw x15, x18, x15
fsub.s f15, f20, f15, rup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x15
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fleq.s x16, f13, f19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
divuw x15, x17, x14
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x17
fnmadd.d f20, f19, f18, f17, dyn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x19, fflags, x0
sub x17, x20, x14
fdiv.d f14, f16, f16, rtz
csrrs x19, fflags, x0
fsqrt.s f20, f14, dyn
csrrs x15, fflags, x0
fence.i
c.ebreak
mulw x17, x17, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 29
li x16, -1250428582833622557
csrrs x18, mscratch, x16
fence.i
fmin.s f20, f13, f16
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 15
fence.i
mul x18, x15, x18
fmax.d f14, f17, f17
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x16, x17, -16
fnmsub.s f19, f19, f13, f20, rup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x16, f14, f13
csrrs x15, fflags, x0
c.lui x13, 0x19
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x14
fcvt.l.d x19, f20, dyn
csrrs x16, fflags, x0
fence.i
csrrsi x20, fcsr, 30
fround.d f13, f19, rtz
csrrs x16, fflags, x0
c.ebreak
li x8, 2415919037
c.sd x15, 8(x8)
li x10, 2415919067
c.ld x14, 16(x10)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 7(x9)
csrrs x15, fflags, x0
fence.i
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
c.lui x16, 0x1f
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 40
slliw x14, x16, 27
feq.s x19, f15, f17
csrrs x16, fflags, x0
c.addi x15, -21
fence.i
fmax.s f15, f20, f15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f17, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f19, f19, f17, dyn
csrrs x18, fflags, x0
csrrci x13, mtval2, 5
c.add x19, x19
fence.i
remu x20, x16, x14
fence.i
addi x18, x14, 474
li x12, 2415919063
lh x18, 9(x12)
li x9, 2415919060
flw f19, 0(x9)
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x18, -1748
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f19, f20, f15, f15, dyn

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