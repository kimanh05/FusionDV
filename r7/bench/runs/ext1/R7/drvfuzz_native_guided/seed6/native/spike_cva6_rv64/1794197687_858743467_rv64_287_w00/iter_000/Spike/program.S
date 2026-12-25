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
li x13, 0x71b77fcff351e42
li x14, 0xc6bc5d6497f6b50e
li x15, 0x8fec1edbd5a0f159
li x16, 0x8cedd1b402a3004
li x17, 0x85825981a7f51ae2
li x18, 0x4d7eac68b008f363
li x19, 0x5e8d73091b16f459
li x20, 0x3b25b8a1de3a5fd5
li x8, 0x79f1f382d54bb19f
fmv.d.x f13, x8
li x8, 0x346c170063971f91
fmv.d.x f14, x8
li x8, 0x3e31d3abe002fc9f
fmv.d.x f15, x8
li x8, 0xf8fa31200268163c
fmv.d.x f16, x8
li x8, 0x3f1207484decfb57
fmv.d.x f17, x8
li x8, 0xe20b6a4918669c6d
fmv.d.x f18, x8
li x8, 0x8f4878b944807a4a
fmv.d.x f19, x8
li x8, 0xd2eca9f55274b0b5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8d7785392e3c34ab
sd x10, 0(x9)
li x10, 0x9296272dcb67aa
sd x10, 8(x9)
li x10, 0xc7d40a90e72d8888
sd x10, 16(x9)
li x10, 0x175da2690919cc07
sd x10, 24(x9)
li x10, 0x913b4b68b04de448
sd x10, 32(x9)
li x10, 0xf81bd99382020897
sd x10, 40(x9)
li x10, 0x4d2a8a48d5ee9856
sd x10, 48(x9)
li x10, 0xa6edd750f0889b51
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919067
lh x20, 8(x10)
fmsub.d f19, f13, f13, f18, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, dyn
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x20
fence.i
fence.i
fence.i
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 7(x11)
c.addi16sp sp, 16
fsgnjn.d f13, f20, f19
csrrs x16, fflags, x0
fence.i
c.and x14, x15
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x19
fcvt.d.l f14, x18, dyn
csrrs x17, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 5(x8)
csrrs x18, fflags, x0
c.lui x19, 0xffff1
add x19, x14, x14
rem x17, x19, x17
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 7(x9)
fmadd.d f14, f20, f15, f15, rup
csrrs x17, fflags, x0
srl x17, x16, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x17, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x18, x16, 898
fmin.s f20, f20, f18
csrrs x19, fflags, x0
fmv.x.w x20, f13
csrrs x16, fflags, x0
sll x16, x17, x14
fltq.d x15, f13, f18
csrrs x19, fflags, x0
fcvt.wu.s x16, f18, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.s x18, f14, rtz
csrrs x14, fflags, x0
c.ebreak
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 12(x11)
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x14, x17
fence.i
div x17, x13, x19
rem x13, x16, x18
fadd.s f19, f15, f19, dyn
csrrs x16, fflags, x0
fli.s f15, 4.0
csrrs x19, fflags, x0
fround.s f14, f16, rmm
csrrs x16, fflags, x0
mulhsu x20, x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919067
c.sw x15, 4(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x17, fflags, x0
fence.i
fmadd.d f15, f17, f16, f20, rdn
csrrs x15, fflags, x0
fltq.s x14, f17, f20
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f13, x19, rdn
csrrs x13, fflags, x0
remuw x15, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x19, x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1995063623058282628 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 7936737645598172915 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x20, dpc, 13
or x14, x15, x13
fsqrt.d f15, f20, rup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x11)
fence.i
li x9, 2415919033
sw x15, 11(x9)
slliw x13, x15, 28
c.addw x13, x15
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 9(x10)
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x15
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x16
fmax.d f13, f17, f17
csrrs x18, fflags, x0
li x16, 4163955453607313436
csrrw x18, dpc, x16
feq.d x14, f17, f15
csrrs x13, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 16(x12)
fence.i
c.subw x15, x15
fence.i
fcvt.d.l f19, x19, rup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.lu f16, x14, rtz
csrrs x13, fflags, x0
fcvt.s.d f18, f20, rtz
csrrs x20, fflags, x0
c.addi x14, 11
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x14
li x8, 2415919034
ld x16, 10(x8)
sraw x13, x15, x16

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