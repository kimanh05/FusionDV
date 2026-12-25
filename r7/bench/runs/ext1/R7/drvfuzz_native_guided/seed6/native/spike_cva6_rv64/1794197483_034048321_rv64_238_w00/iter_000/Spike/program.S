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
li x13, 0xa5d92f58f392ff9e
li x14, 0x7d78c96e310ef5dc
li x15, 0x52b7c61270bef064
li x16, 0x6d542fa7fc274591
li x17, 0x7378cba71413a340
li x18, 0x9eb3b6cf2ec252e8
li x19, 0x7986ed8c10f63f7b
li x20, 0x32722f402ba2ebb1
li x8, 0x2e220751da4da66e
fmv.d.x f13, x8
li x8, 0xe2c2824fb3c6020d
fmv.d.x f14, x8
li x8, 0x7b0073ce467cb939
fmv.d.x f15, x8
li x8, 0x8fee9ae751db03db
fmv.d.x f16, x8
li x8, 0x1901a1665870b463
fmv.d.x f17, x8
li x8, 0xebfa37239b0d811c
fmv.d.x f18, x8
li x8, 0x5f46fea6c40d871c
fmv.d.x f19, x8
li x8, 0xa8eff5117f987d36
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa30586628a91d8c5
sd x10, 0(x9)
li x10, 0x1f2a59298532c5db
sd x10, 8(x9)
li x10, 0x83176327e8346a69
sd x10, 16(x9)
li x10, 0x8a60ec348025041a
sd x10, 24(x9)
li x10, 0xc91d2c19c6399b68
sd x10, 32(x9)
li x10, 0x54ea2a6094c47c75
sd x10, 40(x9)
li x10, 0xbf6933fd82b90a53
sd x10, 48(x9)
li x10, 0x96b5e65a9f90833b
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 21
csrrc x16, fflags, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x15, -1777
c.add x14, x19
li x10, 2415919068
lbu x20, 3(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, 1587
fmin.s f17, f18, f13
csrrs x14, fflags, x0
fence.i
addiw x13, x20, 1562
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f15, f20, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x15, x15, x14
mulw x13, x20, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f14, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x20
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x13, 847872
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x20
fmax.d f13, f19, f20
csrrs x18, fflags, x0
fltq.d x17, f17, f16
csrrs x14, fflags, x0
li x20, -260879013899551657
csrrw x17, time, x20
fence.i
fence.i
mulhu x16, x15, x14
c.lui x17, 0xe
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 2004
fence r, i
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, -29
flt.d x14, f13, f13
csrrs x19, fflags, x0
li x13, -184274596362075280
csrrw x15, time, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f20, f17, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x20, x18
remu x17, x15, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 0(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x19, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x14
csrrs x18, fflags, x0
fcvt.wu.d x17, f16, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f19, f18, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x16, fflags, x0
fence.i
srl x19, x18, x13
fcvt.l.d x18, f17, rtz
csrrs x17, fflags, x0
flt.s x18, f13, f17
csrrs x18, fflags, x0
mul x19, x13, x18
fence.i
li x2, 2415919036
c.swsp x16, 12(sp)
li x2, 2415919070
c.swsp x13, 12(sp)
fdiv.s f20, f19, f19, dyn
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fence.i
remw x14, x13, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli x14, x15, 15
c.srli x13, 37
c.lui x15, 0x5
c.addi x20, 23
fcvt.d.s f18, f16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919068
lh x19, 5(x10)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x18
xor x15, x20, x17
fmsub.s f15, f16, f15, f16, rne
csrrs x17, fflags, x0
fcvt.wu.s x13, f13, dyn
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, -8
fcvt.w.s x19, f13, rtz
csrrs x15, fflags, x0
fclass.d x20, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x18, -26
fence.i
li x13, -4330411779996194637
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x16, dscratch1, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 16
li x10, 2415919032
c.ld x15, 16(x10)
fle.s x18, f18, f16
csrrs x17, fflags, x0
fli.d f16, min
csrrs x17, fflags, x0
c.addiw x19, 9
rem x16, x15, x13
fmul.s f16, f20, f16, dyn
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x14
mulw x15, x19, x18
fleq.s x15, f17, f16
csrrs x17, fflags, x0
fmin.d f15, f19, f14
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x18, x18, 1370
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919050
lw x18, 2(x8)
fcvt.s.l f19, x13, dyn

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