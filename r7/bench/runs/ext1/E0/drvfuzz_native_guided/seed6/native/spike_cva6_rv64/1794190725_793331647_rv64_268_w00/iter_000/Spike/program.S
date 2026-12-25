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
li x13, 0xf9c89cfb2114b774
li x14, 0xfe1634ebe60c217c
li x15, 0x146bfb2bfbad9d87
li x16, 0x699e917dd90b594f
li x17, 0x187241adef9dd812
li x18, 0xe9ef45411bde73ee
li x19, 0x48f55bc7eddbfc02
li x20, 0xe708b18a097b91cc
li x8, 0x3c6eb5e48751caea
fmv.d.x f13, x8
li x8, 0x6e294f397e2c671a
fmv.d.x f14, x8
li x8, 0x8d832fb4c5a10790
fmv.d.x f15, x8
li x8, 0x4fd0eb11a209e845
fmv.d.x f16, x8
li x8, 0x4ddb2aaf182fe3e6
fmv.d.x f17, x8
li x8, 0x938f4e65d6bb452b
fmv.d.x f18, x8
li x8, 0xf7ca3642c4298f0e
fmv.d.x f19, x8
li x8, 0xc9a0036bf15d29e6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x28391f772cb952eb
sd x10, 0(x9)
li x10, 0xd0593bdef63f87c6
sd x10, 8(x9)
li x10, 0xfa1003421305b3f7
sd x10, 16(x9)
li x10, 0x57c4223a8e150cc4
sd x10, 24(x9)
li x10, 0x74574f16c0d2f33e
sd x10, 32(x9)
li x10, 0x4e1231c590745cdf
sd x10, 40(x9)
li x10, 0xf6fabe531813c674
sd x10, 48(x9)
li x10, 0x2810d4ff50e7c84d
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
divu x13, x15, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x13, 29
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 10(x12)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 14(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x18, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x13, cycle, 22
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x10)
mul x14, x15, x15
fence.i
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x17, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f13, f15, f16, f16, dyn
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, rne
csrrs x14, fflags, x0
fcvt.s.l f13, x13, rtz
csrrs x15, fflags, x0
fence.tso
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f20, f15, f18, f17, rmm
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x14, x17
c.addi16sp sp, 16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x17, 12
fence.i
fltq.s x15, f16, f16
csrrs x14, fflags, x0
fmadd.s f19, f14, f19, f16, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.d f13, f17, f17, f18, rup
csrrs x16, fflags, x0
fmadd.s f18, f16, f19, f17, rtz
csrrs x13, fflags, x0
fleq.s x14, f15, f14
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x16, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x20, x16, x18
fleq.d x16, f19, f16
csrrs x19, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fsgnj.d f14, f20, f16
csrrs x19, fflags, x0
li x15, 1877602092877254800
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch0, x15
fltq.d x19, f14, f13
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1689169695859919256 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8788788507965331248 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x17, x15
fmadd.s f16, f17, f16, f13, dyn
csrrs x19, fflags, x0
li x8, 2415919072
sw x13, 13(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x19, x20, x19
mulhu x19, x18, x18
fsqrt.d f17, f20, rdn
csrrs x17, fflags, x0
li x9, 2415919055
fsw f15, 7(x9)
csrrs x19, fflags, x0
li x12, 2415919047
c.lw x13, 0(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
mulw x17, x14, x19
fadd.d f15, f14, f13, dyn
csrrs x14, fflags, x0
fmv.w.x f20, x19
csrrs x15, fflags, x0
mul x16, x20, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)
fcvtmod.w.d x19, f15, rtz
csrrs x17, fflags, x0
fli.d f19, 0.4375
csrrs x16, fflags, x0
fli.d f13, 8.0
csrrs x16, fflags, x0
fmaxm.s f15, f18, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x18, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fdiv.d f17, f16, f20, rtz
csrrs x13, fflags, x0
fli.s f15, 0x1.0p-4
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x15
fence.i
fsub.s f13, f18, f19, dyn
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fmsub.s f18, f15, f15, f16, rdn
csrrs x14, fflags, x0
c.li x13, -14
fence.i
fle.d x17, f13, f13
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x19, x17
c.subw x14, x15
remw x17, x13, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup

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