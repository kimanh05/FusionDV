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
li x13, 0x4094a3eb1f5bc7a2
li x14, 0xaff7bcc6720cfcb5
li x15, 0x6b70b972dbdb9376
li x16, 0x756ac87bbc86c017
li x17, 0xf6073e90f884a646
li x18, 0xadd1af94d2126464
li x19, 0xa17eafd2659e949f
li x20, 0x9f5f4230ad0c47c6
li x8, 0x4b9a4ca45d73bd36
fmv.d.x f13, x8
li x8, 0xfd385b8df835961d
fmv.d.x f14, x8
li x8, 0xa2ce1dc24720a53b
fmv.d.x f15, x8
li x8, 0x83345fd975e655b5
fmv.d.x f16, x8
li x8, 0xdfcd064cb47a9f09
fmv.d.x f17, x8
li x8, 0xf445409da917e07
fmv.d.x f18, x8
li x8, 0x5b0ddba1cba4250c
fmv.d.x f19, x8
li x8, 0x544af88c2627f379
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3d0235ea27c2690c
sd x10, 0(x9)
li x10, 0x6bbbb25ef866d5e1
sd x10, 8(x9)
li x10, 0xf226e539f2966267
sd x10, 16(x9)
li x10, 0x3723a7005bc9be9a
sd x10, 24(x9)
li x10, 0x306baf70d104bd02
sd x10, 32(x9)
li x10, 0x6013ec189f67e3ce
sd x10, 40(x9)
li x10, 0xaca73099e1d3061a
sd x10, 48(x9)
li x10, 0x5fba7b90dbfa478a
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
slliw x15, x13, 4
fence.i
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x13, f16, f15
csrrs x15, fflags, x0
fli.s f20, 0.375
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x11)
c.srli x15, 12
csrrci x16, dscratch0, 1
fence.i
c.lui x13, 0xfffef
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 9(x9)
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x14
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 13(x9)
fence.i
mulhu x16, x16, x16
div x19, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x17, x19
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 7(x12)
fleq.d x18, f16, f17
csrrs x16, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x20, x14
divw x18, x15, x17
fleq.d x15, f14, f19
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x13, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x17
froundnx.s f13, f16, rdn
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, 3
fmul.d f20, f20, f16, rne
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f19, f13, f14, f19, dyn
csrrs x18, fflags, x0
li x9, 2415919036
fsw f19, 4(x9)
csrrs x16, fflags, x0
fmin.d f15, f16, f14
csrrs x14, fflags, x0
li x2, 2415919058
c.sdsp x15, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2156023734 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3168856270 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919063
lb x13, 16(x12)
li x10, 2415919066
c.sw x15, 4(x10)
fcvt.s.l f16, x13, rup
csrrs x19, fflags, x0
feq.d x18, f16, f18
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x16
li x2, 2415919040
c.swsp x16, 4(sp)
xor x18, x17, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
srli x13, x16, 5
fence.i
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x20
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.s.wu f19, x14, dyn
csrrs x16, fflags, x0
froundnx.d f19, f20, dyn
csrrs x17, fflags, x0
fle.d x17, f17, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, dyn
csrrs x19, fflags, x0
li x19, 8342013169932589785
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x18, mscratch, x19
csrrci x17, dcsr, 4
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4237318950101879266 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 5406513956611919672 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x16, f14, rdn
csrrs x13, fflags, x0
fcvt.d.l f15, x16, rtz
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x15
fence.i
fmadd.s f15, f15, f13, f20, dyn
csrrs x17, fflags, x0
fence.i
fcvt.d.wu f15, x14
csrrs x16, fflags, x0
divw x20, x13, x18
fsub.s f15, f20, f14, dyn
csrrs x20, fflags, x0
li x2, 2415919035
c.swsp x20, 16(sp)
divw x17, x19, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
csrrwi x18, frm, 4
fmadd.s f14, f13, f17, f18, rmm
csrrs x14, fflags, x0
fcvt.lu.s x20, f16, rne
csrrs x17, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1837129368 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1488491920 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919072
fsw f17, 10(x10)
csrrs x19, fflags, x0
csrrsi x16, mcause, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f15, f13, f20
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x15, x18
fence.tso
andi x19, x18, 1097
csrrsi x17, frm, 19
c.addi x15, -19
fence.i
fence.i
li x9, 2415919034
fsw f16, 14(x9)
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x15
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 1(x11)
remu x18, x16, x20
li x2, 2415919042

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