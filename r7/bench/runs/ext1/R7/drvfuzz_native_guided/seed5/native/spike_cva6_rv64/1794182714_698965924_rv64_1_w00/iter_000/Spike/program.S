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
li x13, 0xa48782ce934bddd8
li x14, 0x83d69bb74d3ae0f0
li x15, 0x80e03ec7008558ff
li x16, 0x5130439648f557ea
li x17, 0x36b665eeb60117cc
li x18, 0xebe2cbc84f168ea9
li x19, 0x5da750cb5d1b5196
li x20, 0x5f576081433b03c7
li x8, 0xe5566cec7b5fb158
fmv.d.x f13, x8
li x8, 0x4ceaed235e5da702
fmv.d.x f14, x8
li x8, 0xe6e7aea7939dfd66
fmv.d.x f15, x8
li x8, 0xe1d635e668781e8c
fmv.d.x f16, x8
li x8, 0x940ce6e4ed82f76d
fmv.d.x f17, x8
li x8, 0x937207c873c8e0f4
fmv.d.x f18, x8
li x8, 0x21813aecd46ce0ef
fmv.d.x f19, x8
li x8, 0xf5a5bc7aa411fad7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x93bbb88eaffed559
sd x10, 0(x9)
li x10, 0x2af9829796b5e2ae
sd x10, 8(x9)
li x10, 0xc5c0196a36fc6420
sd x10, 16(x9)
li x10, 0x6a800161a5ab2982
sd x10, 24(x9)
li x10, 0xacafaae31209d95d
sd x10, 32(x9)
li x10, 0x6a253efe0bdc274
sd x10, 40(x9)
li x10, 0xacb0d976195c8fc7
sd x10, 48(x9)
li x10, 0x4af683b01d1d97ea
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
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x15
fence.i
srli x13, x18, 57
c.add x13, x20
fcvt.d.s f19, f20
csrrs x13, fflags, x0
fence.i
li x12, 2415919032
c.lw x15, 4(x12)
fnmsub.d f15, f16, f13, f14, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x16, x18, 2032
csrrwi x17, frm, 10
fdiv.s f18, f17, f19, rmm
csrrs x20, fflags, x0
fcvt.d.wu f15, x20
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
and x14, x19, x13
mul x13, x19, x15
fmv.x.d x13, f14
csrrs x19, fflags, x0
fmv.w.x f19, x16
csrrs x16, fflags, x0
fmv.x.w x17, f17
csrrs x14, fflags, x0
c.xor x13, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
and x16, x15, x14
fence.i
fcvtmod.w.d x13, f14, rtz
csrrs x20, fflags, x0
c.andi x15, -9
li x15, 1
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x20, mcause, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.d x20, f13, rtz
csrrs x15, fflags, x0
c.addiw x15, -32
xori x19, x20, -724
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
fence.i
csrrwi x20, dcsr, 21
li x9, 2415919034
lwu x14, 11(x9)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
fence.i
fcvt.s.l f15, x18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrci x13, frm, 21
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 8(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x15
fence.i
fnmadd.d f15, f20, f14, f20, rne
csrrs x13, fflags, x0
divu x17, x18, x15
li x12, 2415919035
fsd f17, 1(x12)
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x11, 2415919056
sh x19, 4(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 8(x12)
c.addi16sp sp, 16
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 3(x12)
fcvt.d.wu f14, x16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
c.lui x15, 0x1b
fmaxm.d f15, f16, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.s x20, f18, f20
csrrs x20, fflags, x0
fsgnjx.s f17, f19, f19
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
mulhsu x20, x16, x16
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x18
slliw x15, x18, 7
fsgnj.s f19, f14, f14
csrrs x16, fflags, x0
mulhu x20, x20, x15
c.xor x13, x14
remw x13, x14, x15
fence.i
fcvt.d.w f15, x19
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x15, x17, -1344
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 11(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rdn
csrrs x18, fflags, x0
slt x17, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.lu f16, x13, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x16, fflags, x0
li x11, 2415919062
fld f15, 2(x11)
csrrs x20, fflags, x0
fsgnjx.s f20, f20, f20
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x17, x20
fclass.s x19, f17
csrrs x17, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x20, x15
remuw x14, x14, x20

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