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
li x13, 0x596d804bdb1105d1
li x14, 0xfeaac039e73cfdc7
li x15, 0x7b99d8e8d509f0e8
li x16, 0x42113ffd96ec258b
li x17, 0x53131f414fca74d4
li x18, 0xbdc19bbe7818d592
li x19, 0x6dfa76723b5c9318
li x20, 0x7fcfc40c5e1479e5
li x8, 0x1d1a6a50a17b4782
fmv.d.x f13, x8
li x8, 0x794e9ba7b6d8f650
fmv.d.x f14, x8
li x8, 0xe2830297725fda6
fmv.d.x f15, x8
li x8, 0xfabaaeddec842650
fmv.d.x f16, x8
li x8, 0x98376219f4c05f53
fmv.d.x f17, x8
li x8, 0x6171a6cf11690329
fmv.d.x f18, x8
li x8, 0x99b81363e2002d8c
fmv.d.x f19, x8
li x8, 0x1b7b04c24703e71e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x45758fbc3f45de84
sd x10, 0(x9)
li x10, 0x60cca4c160885baf
sd x10, 8(x9)
li x10, 0xfffe7c3b6afb08e2
sd x10, 16(x9)
li x10, 0x362374778089a8e
sd x10, 24(x9)
li x10, 0x3303eedda63325a3
sd x10, 32(x9)
li x10, 0x8144d9578c5d007c
sd x10, 40(x9)
li x10, 0x84a3b92c9232cebe
sd x10, 48(x9)
li x10, 0x635d9570851ac77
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
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x20, x17, x18
mulh x13, x19, x16
fence.i
fmv.d.x f14, x16
csrrs x18, fflags, x0
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
c.li x17, 31
or x19, x16, x13
fltq.d x20, f14, f14
csrrs x15, fflags, x0
li x8, 2415919046
flw f17, 6(x8)
csrrs x14, fflags, x0
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x11)
xori x19, x15, 1067
froundnx.d f14, f16, rtz
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, rmm
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x13, x13, 35
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x15, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 8(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f13, f19, f14, f13, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919065
fsw f14, 3(x11)
csrrs x19, fflags, x0
fmax.d f19, f17, f16
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x10)
feq.d x13, f18, f14
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 6(x12)
c.slli x18, 55
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x18, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f18, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x13
fmv.x.d x18, f20
csrrs x20, fflags, x0
fmax.s f20, f20, f19
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f16, f20, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
slti x17, x19, -608
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775779
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x13, mcause, x14
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x20
fnmsub.d f16, f20, f20, f18, rtz
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.s x20, f15, f18
csrrs x14, fflags, x0
slliw x18, x19, 5
li x11, 2415919069
lb x17, 11(x11)
c.andi x13, 19
c.nop
li x14, -5744771390974220851
csrrs x13, mtval, x14
li x14, 6565194951408777159
csrrc x20, dscratch1, x14
divu x17, x14, x18
c.li x13, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x15, f15, rne
csrrs x16, fflags, x0
fcvt.w.s x14, f20, dyn
csrrs x16, fflags, x0
remu x16, x19, x14
fdiv.s f17, f18, f16, dyn
csrrs x16, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 2(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, -1841
fmv.w.x f18, x18
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
csrrsi x20, dscratch1, 3
mulh x19, x19, x16
fence.i
fsqrt.s f13, f15, dyn
csrrs x16, fflags, x0
c.addi x18, 8
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x14, x19
c.mv x14, x18
fence.i
fcvt.s.wu f15, x19, rdn
csrrs x17, fflags, x0
fence.i
mulw x19, x17, x16
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 15(x9)
csrrs x15, fflags, x0
fltq.d x18, f18, f14
csrrs x17, fflags, x0
fcvt.s.w f13, x16, rne
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
csrrwi x17, time, 23
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x16
fltq.d x18, f13, f19
csrrs x20, fflags, x0
fclass.d x20, f19
csrrs x14, fflags, x0
fround.d f14, f13, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x19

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