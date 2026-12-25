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
li x13, 0x2c1f6fbef662bfe8
li x14, 0x6f5db82371bd37d5
li x15, 0xb9a92ec9722ebf6
li x16, 0x9d468df7815b3f9
li x17, 0x9888be33625e8c8a
li x18, 0x14e16f748285ce04
li x19, 0x53f4becc6b0e0bae
li x20, 0x13b368ebca9d7186
li x8, 0xcf27731d9042d42
fmv.d.x f13, x8
li x8, 0x2fdcbc3d0c4a9aa1
fmv.d.x f14, x8
li x8, 0xe4d9c3faea87d89e
fmv.d.x f15, x8
li x8, 0xc1924a9c3e3bb206
fmv.d.x f16, x8
li x8, 0x22bf13c9e5218833
fmv.d.x f17, x8
li x8, 0xfd327c720ba0d4f2
fmv.d.x f18, x8
li x8, 0x3f3b098277a600
fmv.d.x f19, x8
li x8, 0x40f575ae5d23fe86
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7de26ffc1682f6a9
sd x10, 0(x9)
li x10, 0x503955e733530c09
sd x10, 8(x9)
li x10, 0x110ad276aef9444f
sd x10, 16(x9)
li x10, 0xd326480632073687
sd x10, 24(x9)
li x10, 0x16a6b0b40d771830
sd x10, 32(x9)
li x10, 0xc666c68114867270
sd x10, 40(x9)
li x10, 0xec00082a462f7a65
sd x10, 48(x9)
li x10, 0xf423cfa850c3e85e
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
remuw x20, x18, x15
li x10, 2415919066
lh x19, 0(x10)
c.add x13, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x15
sra x19, x19, x20
fcvt.s.lu f15, x16, dyn
csrrs x15, fflags, x0
slliw x20, x15, 28
fcvt.w.d x19, f19, rup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 25
fence.i
fcvtmod.w.d x16, f16, rtz
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x20, x18, 43
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f17, f13, rmm
csrrs x20, fflags, x0
c.nop
li x12, 2415919058
sh x14, 12(x12)
fclass.s x13, f20
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
csrrci x17, fflags, 18
fmin.s f16, f20, f16
csrrs x13, fflags, x0
fcvt.s.d f13, f17, dyn
csrrs x13, fflags, x0
li x18, 844523853111427350
csrrw x15, mscratch, x18
li x11, 2415919070
lbu x20, 12(x11)
fmax.d f15, f16, f18
csrrs x15, fflags, x0
fcvt.l.d x19, f13, rup
csrrs x14, fflags, x0
remu x19, x16, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x18, x15, x20
fsgnjn.s f16, f14, f15
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x18, x13
fcvt.lu.s x15, f18, rne
csrrs x14, fflags, x0
fcvt.w.s x19, f16, dyn
csrrs x14, fflags, x0
fmax.d f18, f16, f20
csrrs x18, fflags, x0
csrrci x15, dcsr, 18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x14, -4652798723964342328
csrrw x16, time, x14
fli.s f17, 2.0
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
flt.d x16, f18, f15
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, 438
mulhu x17, x19, x14
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2189887422 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4262149683 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x14, f16, f15
csrrs x16, fflags, x0
fcvt.d.l f20, x13, rdn
csrrs x17, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 5(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fcvt.d.s f18, f16
csrrs x13, fflags, x0
fnmsub.s f13, f13, f15, f16, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x12)
fence.i
andi x19, x15, -881
fmax.d f15, f13, f15
csrrs x14, fflags, x0
fnmsub.d f19, f18, f16, f13, dyn
csrrs x20, fflags, x0
c.lui x19, 0xa
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sub x16, x18, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x17
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x17
li x17, 894470443830566310
csrrc x17, dscratch0, x17
fmax.d f13, f18, f16
csrrs x16, fflags, x0
xor x14, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f16, f14, f15, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x12, 2415919039
lb x16, 4(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f20, f13, f15
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f20, 2.0
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x19
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, -21
fmv.x.w x15, f14
csrrs x19, fflags, x0
li x15, -1964104675284798840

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