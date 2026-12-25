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
li x13, 0x4d0948f628952cc
li x14, 0x3bf886e63c93d013
li x15, 0x55893fd9b37e372d
li x16, 0x586999a4eb245b04
li x17, 0xa2ec552f83f3e494
li x18, 0x494ab8c6a468ac80
li x19, 0x5d003ac81d301f64
li x20, 0xce233ca9b6615355
li x8, 0x7e9f578c08c95937
fmv.d.x f13, x8
li x8, 0x13e708af3421c033
fmv.d.x f14, x8
li x8, 0xa048870eec27fb7a
fmv.d.x f15, x8
li x8, 0x367c105dd65bab6a
fmv.d.x f16, x8
li x8, 0xf10111308f9fa87b
fmv.d.x f17, x8
li x8, 0x20f361477bb87d50
fmv.d.x f18, x8
li x8, 0xbb8edc8bda6d635b
fmv.d.x f19, x8
li x8, 0x1fb2d4e327776736
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe0aa1342bea2e854
sd x10, 0(x9)
li x10, 0xffd419d3bb992544
sd x10, 8(x9)
li x10, 0xbcbf8c2624a0f9b3
sd x10, 16(x9)
li x10, 0x1b82c88ffb877714
sd x10, 24(x9)
li x10, 0xf4b7579c1fdd87ec
sd x10, 32(x9)
li x10, 0x394f916d0cb8390a
sd x10, 40(x9)
li x10, 0x7559eede96fb544
sd x10, 48(x9)
li x10, 0x8fab523148d356af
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
fsgnjn.d f13, f15, f15
csrrs x18, fflags, x0
c.addw x15, x14
xori x14, x17, 315
fleq.d x15, f17, f17
csrrs x19, fflags, x0
rem x13, x19, x16
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x13
c.sub x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x13, 33
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
mulw x20, x14, x20
fli.s f14, 2.5
csrrs x14, fflags, x0
fltq.d x19, f19, f20
csrrs x17, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 13(x8)
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x15, x18, 43
fmv.w.x f20, x14
csrrs x15, fflags, x0
c.ebreak
fsub.s f18, f14, f13, dyn
csrrs x18, fflags, x0
fsub.s f18, f20, f20, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x16, 0x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 2415919049
sb x20, 3(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x19, f13, f17
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -22
mulhu x18, x17, x15
fsgnjn.s f13, f17, f13
csrrs x13, fflags, x0
fclass.d x14, f17
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x20
mulhu x13, x15, x17
fround.s f15, f15, dyn
csrrs x15, fflags, x0
fmaxm.s f19, f18, f16
csrrs x13, fflags, x0
li x13, 8739143288776969465
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x15, instret, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 0(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, -9
li x9, 2415919037
c.sd x14, 0(x9)
fence.i
fcvt.s.l f18, x20, rmm
csrrs x18, fflags, x0
remuw x17, x18, x18
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 4(sp)
fence.i
fence.i
or x19, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.wu f15, x20, dyn
csrrs x18, fflags, x0
c.subw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f20, f18, rne
csrrs x16, fflags, x0
fle.s x15, f16, f20
csrrs x15, fflags, x0
fmsub.d f18, f16, f15, f18, dyn
csrrs x14, fflags, x0
flt.d x18, f18, f13
csrrs x19, fflags, x0
li x11, 2415919071
fld f20, 2(x11)
csrrs x17, fflags, x0
fence.i
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 15(x11)
slt x18, x16, x15
fence.i
fsub.d f17, f13, f17, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x18, x13, 469
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.s f16, f17, dyn
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x15, x17, 50
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x15, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x14, x17, 329
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, rdn
csrrs x17, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 11(x12)
froundnx.s f14, f14, rup
csrrs x17, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x11)
divu x18, x16, x18
fmsub.s f14, f14, f18, f13, rne
csrrs x13, fflags, x0
sraw x20, x19, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, dyn
csrrs x20, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 2(x10)
csrrs x13, fflags, x0
fleq.s x15, f19, f17
csrrs x15, fflags, x0
c.nop
divw x14, x17, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x18
li x14, -4830306115076037798
csrrw x18, mtval2, x14
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x14
fence.i
fli.s f19, 0x1.0p-4
csrrs x18, fflags, x0
fltq.d x20, f15, f15
csrrs x20, fflags, x0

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