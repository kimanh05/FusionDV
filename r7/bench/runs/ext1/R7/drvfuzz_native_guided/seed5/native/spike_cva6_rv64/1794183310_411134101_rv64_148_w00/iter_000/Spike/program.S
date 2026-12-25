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
li x13, 0xbc201e8de06fcf70
li x14, 0xeabd68f3df484084
li x15, 0xedb228efb802a450
li x16, 0x63e7ea3ba91eaa3f
li x17, 0x8d32ba6aecc53807
li x18, 0x466643424634fee
li x19, 0x722df68671d55240
li x20, 0xda6ccdfc204abebe
li x8, 0x483aaafdcdd3bc10
fmv.d.x f13, x8
li x8, 0x8673b4df654374e1
fmv.d.x f14, x8
li x8, 0xfebf45627f79160d
fmv.d.x f15, x8
li x8, 0x251cec5e4d2fd5c5
fmv.d.x f16, x8
li x8, 0x2c141ea071497ab6
fmv.d.x f17, x8
li x8, 0x156b4e33d3467b27
fmv.d.x f18, x8
li x8, 0x33c055eee3dfd559
fmv.d.x f19, x8
li x8, 0x3086dfd8ac74bbb7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x44a9f609b19e529e
sd x10, 0(x9)
li x10, 0x32081db05deb62f5
sd x10, 8(x9)
li x10, 0xf85477aba98b512d
sd x10, 16(x9)
li x10, 0xddef58b4556437b5
sd x10, 24(x9)
li x10, 0x7c5a96b0dd9428b6
sd x10, 32(x9)
li x10, 0x690e48b733794da9
sd x10, 40(x9)
li x10, 0xa467b3b94839d503
sd x10, 48(x9)
li x10, 0xa602f22f0e7fab40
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
fmax.d f13, f17, f17
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 36
fnmsub.d f14, f17, f19, f19, rne
csrrs x17, fflags, x0
li x10, 2415919057
lhu x19, 8(x10)
ori x13, x19, 883
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 41
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x15
fdiv.d f14, f19, f19, rdn
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
fli.d f16, 1.75
csrrs x15, fflags, x0
fsgnjn.d f15, f15, f19
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 17
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x13, x19, x15
fli.d f20, 0.3125
csrrs x17, fflags, x0
c.nop
remuw x14, x14, x18
andi x14, x14, -1778
fdiv.s f17, f17, f15, dyn
csrrs x15, fflags, x0
fminm.d f14, f18, f14
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1697604430 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919043
lhu x17, 12(x9)
mulhsu x14, x18, x17
lui x18, 45056
fltq.d x19, f13, f17
csrrs x16, fflags, x0
fence.i
fmax.s f16, f16, f16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f13, f18, f16, f19, dyn
csrrs x13, fflags, x0
li x8, 2415919041
c.sd x13, 0(x8)
li x10, 2415919057
sh x17, 10(x10)
fmv.x.w x18, f14
csrrs x15, fflags, x0
fence.i
mulhsu x19, x20, x17
sra x13, x13, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x20, x14, x14
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x15, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 45
c.andi x15, -26
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, dyn
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x13
fsqrt.s f20, f19, dyn
csrrs x13, fflags, x0
froundnx.d f15, f19, dyn
csrrs x19, fflags, x0
c.li x17, -7
c.subw x15, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x14, fflags, x0
remuw x20, x13, x18
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
fence.i
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x20
fmv.d.x f13, x20
csrrs x14, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 12(x9)
csrrs x14, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
and x17, x13, x14
sra x20, x20, x13
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x17, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1631907620 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1853679399 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f14, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
srl x16, x13, x14
fence.i
divu x19, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, dyn
csrrs x13, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x14, x14
fmadd.d f13, f20, f20, f13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 3
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3426225258 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4194471258 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 4(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 5(x10)
sllw x17, x17, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 47
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 3(x8)
csrrs x19, fflags, x0
fnmsub.s f13, f16, f16, f15, rup
csrrs x17, fflags, x0
c.xor x13, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access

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