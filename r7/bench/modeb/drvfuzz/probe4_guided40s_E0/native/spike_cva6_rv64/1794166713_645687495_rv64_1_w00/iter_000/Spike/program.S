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
li x13, 0x2b493d0c09cece1b
li x14, 0x6e81a0aabce0ff76
li x15, 0x939134f94bd8235
li x16, 0x34dcadef5506a707
li x17, 0xee866c43da3af
li x18, 0xc30c631685f69a04
li x19, 0x7bc993a79352eca3
li x20, 0xfa884f5c5566f25b
li x8, 0x6a44b0539eb9e6bb
fmv.d.x f13, x8
li x8, 0x6836984a8c21793c
fmv.d.x f14, x8
li x8, 0xa33868b35ccbeb22
fmv.d.x f15, x8
li x8, 0x96ec348e8b5b8478
fmv.d.x f16, x8
li x8, 0xe73f41900921c1d
fmv.d.x f17, x8
li x8, 0xba435ebea026bd26
fmv.d.x f18, x8
li x8, 0x15c1e0215d1b7b96
fmv.d.x f19, x8
li x8, 0x5bf3661fdecb3beb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2a70b8bed27ca324
sd x10, 0(x9)
li x10, 0x773717258d5a8f01
sd x10, 8(x9)
li x10, 0xbe7532d89c11e145
sd x10, 16(x9)
li x10, 0xb927863a7ce4992f
sd x10, 24(x9)
li x10, 0x55189bcd7d4866c7
sd x10, 32(x9)
li x10, 0x851a385db98050bd
sd x10, 40(x9)
li x10, 0x603964f4a36b7ce8
sd x10, 48(x9)
li x10, 0x22474fcff5b111fe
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
fence.i
divu x19, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmax.d f13, f17, f15
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x16, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 9
c.nop
c.ebreak
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmaxm.s f20, f20, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f17, f19, f19, f16, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, 1738
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x16, x19
fminm.d f13, f20, f19
csrrs x13, fflags, x0
li x2, 2415919048
c.sdsp x14, 8(sp)
fmadd.d f14, f18, f14, f16, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0
csrrc x17, frm, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x13
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x18, x19
fclass.d x19, f17
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
add x17, x20, x17
fmul.s f17, f17, f13, rtz
csrrs x15, fflags, x0
fnmadd.s f20, f17, f16, f18, rdn
csrrs x20, fflags, x0
fmin.s f14, f16, f20
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x18, 36
fadd.d f13, f16, f20, dyn
csrrs x13, fflags, x0
addiw x16, x13, -1198
csrrci x19, instret, 23
c.li x14, -8
fmadd.d f15, f13, f20, f20, rne
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 0(x11)
csrrs x20, fflags, x0
ori x17, x18, 358
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x13
fmv.x.w x19, f14
csrrs x13, fflags, x0
li x18, 3410735276975450787
csrrs x16, mtval2, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
fcvt.s.l f14, x13, rmm
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 8(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x15
fence.i
fdiv.d f13, f15, f20, dyn
csrrs x13, fflags, x0
fsgnjx.d f16, f18, f14
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x17
fence.i
fcvt.s.d f17, f15, rne
csrrs x18, fflags, x0
li x8, 2415919037
sh x19, 10(x8)
li x9, 2415919041
sw x20, 16(x9)
li x2, 2415919059
c.swsp x14, 16(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x14, 973
fle.d x16, f13, f19
csrrs x19, fflags, x0
c.addi x14, 1
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -10
mulhu x17, x20, x20
c.li x17, 27
divu x16, x14, x18
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 2(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.subw x15, x13
li x11, 2415919065
c.ld x14, 16(x11)
fmsub.d f15, f16, f15, f19, rup
csrrs x13, fflags, x0
fmv.x.w x18, f13
csrrs x13, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 12(sp)
fcvt.lu.d x17, f16, dyn
csrrs x19, fflags, x0
fminm.s f19, f14, f13
csrrs x18, fflags, x0
fmsub.s f14, f18, f18, f20, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 522611435 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x18, x17
fence.i
fence.i
divw x14, x14, x20
csrrsi x19, mtval2, 18
addiw x18, x15, 15
fnmsub.s f15, f16, f17, f17, dyn
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x20
fmul.d f17, f15, f20, dyn
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 3(x11)
fcvt.wu.d x16, f20, rtz
csrrs x18, fflags, x0
fence.i
addi x18, x13, -1088
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x15
fleq.s x20, f18, f18
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand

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