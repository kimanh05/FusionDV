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
li x13, 0x706930f9f71f06d0
li x14, 0xfcae8a8bec8384eb
li x15, 0x50306468e69ff0a7
li x16, 0x71711f46aa83b8c7
li x17, 0xceca5b0c12b9c543
li x18, 0x62d67c86967c849b
li x19, 0x7adc61d8dce051f9
li x20, 0x1191e2f591a40d09
li x8, 0x4e6664f1e095d135
fmv.d.x f13, x8
li x8, 0xfda7cd08a8fdea0e
fmv.d.x f14, x8
li x8, 0xab8e4800eb175b84
fmv.d.x f15, x8
li x8, 0x4d7029e5c5d6044
fmv.d.x f16, x8
li x8, 0x1cb1d5dd6ac9af15
fmv.d.x f17, x8
li x8, 0x1ff23970a0431f0f
fmv.d.x f18, x8
li x8, 0xb6a53e0680d2a3f9
fmv.d.x f19, x8
li x8, 0xcf7c05aef8ea279
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xea9a447bbda94788
sd x10, 0(x9)
li x10, 0x61afa1badc93e78
sd x10, 8(x9)
li x10, 0x28a22f57bedb1fc8
sd x10, 16(x9)
li x10, 0x7c730ba7b9aeb522
sd x10, 24(x9)
li x10, 0x6e8e061a65b9a175
sd x10, 32(x9)
li x10, 0xe403d2a2a1568852
sd x10, 40(x9)
li x10, 0xac3d2818e6daea21
sd x10, 48(x9)
li x10, 0x34ce79de99fe682a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x2, 2415919047
c.ldsp x14, 8(sp)
mulhu x15, x16, x19
remw x17, x17, x13
fmadd.d f20, f17, f19, f19, rne
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.d x17, f19, rne
csrrs x18, fflags, x0
add x17, x13, x17
fmsub.d f16, f15, f13, f18, dyn
csrrs x16, fflags, x0
fcvt.wu.s x18, f15, dyn
csrrs x15, fflags, x0
fmadd.d f13, f18, f20, f20, rtz
csrrs x20, fflags, x0
fcvt.w.d x16, f15, rup
csrrs x17, fflags, x0
fence.i
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 5(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x18, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 3(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
c.addi16sp sp, 16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x16, f15, f15
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fdiv.s f16, f14, f20, rmm
csrrs x14, fflags, x0
sraiw x17, x20, 5
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3701735511676803969 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -7103912297130413487 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmv.x.d x13, f19
csrrs x13, fflags, x0
fcvt.d.l f20, x16, rdn
csrrs x18, fflags, x0
divw x13, x15, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 16
fsqrt.s f16, f14, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919056
lhu x13, 8(x10)
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rne
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f19, 0.625
csrrs x15, fflags, x0
fmax.s f18, f15, f20
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3028404905 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1871485783 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x14, x13, x18
li x12, 2415919049
flw f13, 6(x12)
csrrs x17, fflags, x0
divu x13, x17, x18
fence.i
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
fmaxm.d f20, f17, f20
csrrs x18, fflags, x0
li x2, 2415919041
c.swsp x15, 8(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x13, 0x1a
srai x13, x20, 29
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 7(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, dyn
csrrs x20, fflags, x0
li x9, 2415919038
sh x16, 15(x9)
srai x19, x20, 49
mulhsu x20, x18, x15
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 11(x8)
fnmadd.d f17, f17, f20, f14, rne
csrrs x19, fflags, x0
c.subw x15, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fence.i
divu x20, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x19, x13, x13
fmv.d.x f13, x14
csrrs x19, fflags, x0
mulhu x13, x19, x16
fsub.s f18, f19, f20, dyn
csrrs x14, fflags, x0
fleq.s x17, f17, f19
csrrs x19, fflags, x0
li x15, -7136713214564639491
csrrs x18, dscratch1, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 0(x9)
csrrs x18, fflags, x0
fsgnjn.d f15, f19, f18
csrrs x17, fflags, x0
fmin.s f17, f18, f20
csrrs x20, fflags, x0
fleq.d x19, f16, f20
csrrs x17, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x16
rem x15, x18, x15
fcvt.s.wu f18, x19, rtz
csrrs x17, fflags, x0
fence.i
and x15, x18, x17
fence.i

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