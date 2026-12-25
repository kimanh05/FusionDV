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
li x13, 0x77fc47019753281c
li x14, 0x28835ff21f816e53
li x15, 0xc75407b4d9b31547
li x16, 0x130a023fd320ffad
li x17, 0x9eec9c9d1f597dba
li x18, 0x5fec654c98abf015
li x19, 0x94b3b57999ae1f66
li x20, 0xed61cf1400ea0262
li x8, 0xfca51644f783dfd9
fmv.d.x f13, x8
li x8, 0xb47f5b13798c1f5d
fmv.d.x f14, x8
li x8, 0x8f1aa43cf5bdae62
fmv.d.x f15, x8
li x8, 0x1f534e0fa19a6528
fmv.d.x f16, x8
li x8, 0x9fa0a428029f0e17
fmv.d.x f17, x8
li x8, 0xd594fd28da199d7
fmv.d.x f18, x8
li x8, 0x677199957a2ce01e
fmv.d.x f19, x8
li x8, 0x89d52f0a6d87bcaa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x908c3445e0c7557d
sd x10, 0(x9)
li x10, 0x15c5c073377e6498
sd x10, 8(x9)
li x10, 0x5e702c756ba97ace
sd x10, 16(x9)
li x10, 0x4aff2329fed5d7ff
sd x10, 24(x9)
li x10, 0x918bf9ac8c624b9c
sd x10, 32(x9)
li x10, 0xae9489f97a2492ac
sd x10, 40(x9)
li x10, 0x64e5ddad43dee062
sd x10, 48(x9)
li x10, 0xeb05aebffd3084c9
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
fsgnjn.d f14, f14, f14
csrrs x16, fflags, x0
c.or x13, x14
c.subw x13, x14
li x8, 2415919062
lbu x19, 13(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 10
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f19, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x18, x17
fcvt.d.lu f18, x18, rup
csrrs x17, fflags, x0
fence.tso
c.nop
fcvt.d.wu f15, x14
csrrs x17, fflags, x0
c.addiw x16, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x13, dcsr, 30
fsgnj.s f19, f16, f17
csrrs x18, fflags, x0
fcvt.d.l f14, x13, rmm
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, 7
fminm.s f14, f15, f18
csrrs x16, fflags, x0
feq.d x18, f15, f15
csrrs x15, fflags, x0
mulhu x14, x17, x13
fence.i
li x11, 2415919034
lbu x15, 10(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, rdn
csrrs x18, fflags, x0
fleq.s x18, f13, f17
csrrs x16, fflags, x0
fence.i
fcvt.lu.d x20, f13, dyn
csrrs x18, fflags, x0
fround.s f15, f15, rmm
csrrs x19, fflags, x0
fclass.s x14, f13
csrrs x18, fflags, x0
mulhu x18, x17, x15
divuw x18, x18, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 25
fleq.s x19, f17, f20
csrrs x19, fflags, x0
fsgnj.d f13, f19, f20
csrrs x17, fflags, x0
fcvt.lu.s x16, f13, rne
csrrs x19, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 1(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x17, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x19, 135168
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 8612532541878573061
csrrw x17, dscratch1, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x19, x18
fence.i
fle.d x18, f16, f13
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x17
fence.i
fmv.x.d x13, f19
csrrs x14, fflags, x0
c.lui x18, 0xc
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 10(x12)
c.srai x14, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x16
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
add x17, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1346892034667717999
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch1, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 22
li x9, 2415919053
c.sw x13, 12(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 57
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 7(x11)
remuw x16, x15, x17
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x18, f17, f19
csrrs x20, fflags, x0
fmax.s f20, f14, f14
csrrs x17, fflags, x0
fminm.s f14, f13, f14
csrrs x20, fflags, x0
fence i, w
csrrwi x17, fcsr, 17
fminm.d f17, f19, f15
csrrs x17, fflags, x0
li x8, 2415919067
ld x18, 1(x8)
fminm.s f20, f18, f16
csrrs x20, fflags, x0
fmul.d f15, f14, f16, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.d x17, f17, rne
csrrs x18, fflags, x0
c.addiw x15, -19
fence.i
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f20, f13, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0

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