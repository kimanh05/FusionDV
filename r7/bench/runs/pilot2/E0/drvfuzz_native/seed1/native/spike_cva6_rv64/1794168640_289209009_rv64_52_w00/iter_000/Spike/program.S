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
li x13, 0xe65884133c49831e
li x14, 0x8d643b9c437f400b
li x15, 0x5c1765218462dcd7
li x16, 0x8ceb02e58e66217b
li x17, 0xa923a2560c97954b
li x18, 0x423ff8af59f23f64
li x19, 0xbe6b8194c59171be
li x20, 0xf669b7cb0fd0effd
li x8, 0x246d1ed444250219
fmv.d.x f13, x8
li x8, 0x6488e6c4aa2fdc3b
fmv.d.x f14, x8
li x8, 0xf343a37b956021d3
fmv.d.x f15, x8
li x8, 0x1587cd30872ebfb8
fmv.d.x f16, x8
li x8, 0x64e518fff6e2f954
fmv.d.x f17, x8
li x8, 0x29ce262faaeea289
fmv.d.x f18, x8
li x8, 0x7e76d0849f29ef70
fmv.d.x f19, x8
li x8, 0xc660970a344d0569
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x699692db37033ec0
sd x10, 0(x9)
li x10, 0x84d8215cd95cd4ba
sd x10, 8(x9)
li x10, 0x445aa1f0aacf5d4c
sd x10, 16(x9)
li x10, 0xcbd8a22e95fe0b89
sd x10, 24(x9)
li x10, 0xc934e604e1fc2289
sd x10, 32(x9)
li x10, 0x70ff046a9cb6ac0b
sd x10, 40(x9)
li x10, 0xcaf50ad92ac1f240
sd x10, 48(x9)
li x10, 0xcab4e3667349a4e1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x18, fflags, 29
fsqrt.s f13, f13, rtz
csrrs x17, fflags, x0
sltiu x13, x20, 1111
li x19, -2098729973538808246
csrrc x16, mscratch, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 2
addi x15, x13, 1300
fminm.s f17, f16, f15
csrrs x19, fflags, x0
li x12, 2415919067
sb x13, 3(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x18, x14, 972
li x2, 2415919049
c.ldsp x18, 0(sp)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 4(sp)
div x17, x13, x17
fence.i
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 11(x8)
csrrs x14, fflags, x0
fleq.d x20, f14, f20
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f14, f16, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmadd.d f17, f19, f20, f15, rdn
csrrs x19, fflags, x0
fence.i
c.sub x15, x15
rem x20, x16, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x14, x17, 13
c.subw x13, x13
fence w, iw
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x15, x13, x15
fle.s x15, f15, f20
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x10)
mul x19, x16, x19
fence.i
fmaxm.d f20, f19, f13
csrrs x20, fflags, x0
c.li x16, 30
fmin.d f13, f14, f14
csrrs x19, fflags, x0
mulhu x16, x14, x15
fcvt.w.d x15, f15, rne
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x17, x14, 153
rem x13, x19, x16
li x12, 2415919062
c.sw x15, 0(x12)
li x10, 2415919065
fld f17, 10(x10)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 12(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x13, x15, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x19
fence.i
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 3(x10)
fround.d f19, f17, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, -6
c.ebreak
fence rw, io
mulhu x13, x15, x19
fleq.d x20, f14, f13
csrrs x13, fflags, x0
fence.i
addiw x19, x18, -2043
fsgnjn.s f13, f15, f14
csrrs x16, fflags, x0
sllw x13, x17, x15
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 5(x10)
divuw x17, x17, x13
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, rne
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x13, x14
li x8, 2415919051
lhu x15, 15(x8)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fle.s x14, f19, f15
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f18, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x20, f20, f18
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rne
csrrs x16, fflags, x0
csrrci x19, mtval, 31
remw x20, x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x15, x13, 26
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f14, f16, f16
csrrs x16, fflags, x0
fmaxm.d f14, f18, f13
csrrs x13, fflags, x0
li x12, 2415919034
fsw f20, 3(x12)
csrrs x20, fflags, x0
c.addi x15, -2
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x8)
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnj.s f14, f17, f18
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.s f15, f20, f17, dyn
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f13, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x17, x19, x18
li x9, 2415919058
c.lw x13, 4(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f16, f14, f20
csrrs x16, fflags, x0
remu x14, x15, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, dyn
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