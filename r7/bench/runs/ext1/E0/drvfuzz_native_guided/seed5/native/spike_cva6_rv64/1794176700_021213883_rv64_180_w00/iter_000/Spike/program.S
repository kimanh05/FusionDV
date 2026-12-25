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
li x13, 0xd7589b36ab44b29c
li x14, 0x6c9f08a455785252
li x15, 0x61585097c46837a6
li x16, 0xb76906a60883dad7
li x17, 0x83eeb9e24ba5e278
li x18, 0xec25b11e924670ac
li x19, 0xc8bcd980d84c6470
li x20, 0xe95817f8eecc6d12
li x8, 0x1b382a1f963fc54c
fmv.d.x f13, x8
li x8, 0x793908a98dec3f35
fmv.d.x f14, x8
li x8, 0x2be2c441e0adc97d
fmv.d.x f15, x8
li x8, 0x754a2064e0fe27f4
fmv.d.x f16, x8
li x8, 0x70b8531d959a6524
fmv.d.x f17, x8
li x8, 0x2b843eda31c2c5a7
fmv.d.x f18, x8
li x8, 0xa5386107fe6a141f
fmv.d.x f19, x8
li x8, 0x45e8cb7485ab8c68
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6113f609a5f5d929
sd x10, 0(x9)
li x10, 0x6397209c38c7fb28
sd x10, 8(x9)
li x10, 0xad7872cc48cd119e
sd x10, 16(x9)
li x10, 0x8d1f66ca6114d280
sd x10, 24(x9)
li x10, 0x7ba22d3d18146b3a
sd x10, 32(x9)
li x10, 0x3616aeb764a642b2
sd x10, 40(x9)
li x10, 0x225434a7b3ddbcf6
sd x10, 48(x9)
li x10, 0x274a4442e52cff0b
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
fmax.s f17, f16, f20
csrrs x18, fflags, x0
fcvt.w.d x15, f19, dyn
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 9(x12)
fli.d f15, 16.0
csrrs x19, fflags, x0
c.addw x14, x15
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 7(x10)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 4(x11)
fence.i
fleq.s x17, f16, f20
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 8(x9)
csrrs x17, fflags, x0
fence.i
sub x17, x14, x14
addw x15, x17, x16
fmax.s f17, f18, f20
csrrs x20, fflags, x0
c.srli x15, 42
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.andi x13, 10
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, rne
csrrs x14, fflags, x0
addi x16, x15, -1772
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x19, x17
c.subw x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x18, x15
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6627015601174622295 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -5569187603155596489 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f15, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919064
c.sd x15, 16(x9)
fli.d f16, 0x1.0p-7
csrrs x16, fflags, x0
mul x13, x17, x14
li x15, 1124634320
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, dcsr, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
mulh x13, x18, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x19, x16, x18
fsgnj.d f16, f19, f16
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
and x16, x18, x15
fli.s f14, 2.5
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x19
fence.i
srai x16, x20, 54
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
fmsub.d f17, f17, f14, f17, dyn
csrrs x19, fflags, x0
fence.i
divu x20, x15, x13
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x16
c.lui x14, 0x13
csrrwi x17, mscratch, 22
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x18
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x15
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x12)
fltq.s x19, f13, f15
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x17, x19
fcvt.d.s f16, f19
csrrs x20, fflags, x0
fcvt.wu.d x14, f20, dyn
csrrs x18, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x20, 3
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x13, x13
fcvt.s.d f13, f14, dyn
csrrs x16, fflags, x0
c.lui x18, 0x1
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, rmm
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x15, x14
c.ebreak
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, -394
subw x17, x19, x14
fround.d f16, f14, rne
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f16, f19, f19
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.d x20, f14, dyn
csrrs x19, fflags, x0
csrrci x14, mtval, 24
remuw x19, x20, x19
add x19, x13, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x15
c.addi x14, -1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 71
csrrc x20, fcsr, x15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand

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