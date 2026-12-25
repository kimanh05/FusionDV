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
li x13, 0xd0f5f2a8a5aacd3a
li x14, 0x865da37d69e12c6f
li x15, 0x457286e149cf4e5e
li x16, 0xc4fbd06177c3bdaf
li x17, 0x2f0f519605c3f76d
li x18, 0xef529e30e46c4735
li x19, 0x39a667cb25fc6824
li x20, 0x200f69f9c4c3d5fd
li x8, 0xde53a5ba6b70ec3a
fmv.d.x f13, x8
li x8, 0x759576f951ad49ad
fmv.d.x f14, x8
li x8, 0xd750c1265e273424
fmv.d.x f15, x8
li x8, 0xfe445fa5896f87a0
fmv.d.x f16, x8
li x8, 0x76d20dca8f247b73
fmv.d.x f17, x8
li x8, 0xdc8c58e21fc57caf
fmv.d.x f18, x8
li x8, 0x3f8c58ce9ad014c7
fmv.d.x f19, x8
li x8, 0xf957498d98bb04d4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x21224926560cf9e7
sd x10, 0(x9)
li x10, 0x5e78dea7ba6d3fd2
sd x10, 8(x9)
li x10, 0xd5d624f9a87d8503
sd x10, 16(x9)
li x10, 0x618d0c851d5a4650
sd x10, 24(x9)
li x10, 0x561d83df0edab6f3
sd x10, 32(x9)
li x10, 0xbf08af1485b12e4a
sd x10, 40(x9)
li x10, 0xc62559fefb8b2c23
sd x10, 48(x9)
li x10, 0x741af4f3d4f2f2b5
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
addw x20, x18, x15
c.and x15, x14
fle.s x20, f13, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
xori x20, x15, -1408
div x16, x17, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, dyn
csrrs x16, fflags, x0
fltq.d x18, f19, f16
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f17, f16, f16, f19, dyn
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, dyn
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x16, x15
li x2, 2415919038
c.sdsp x19, 0(sp)
mulhsu x15, x16, x14
li x9, 2415919033
c.ld x13, 0(x9)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrsi x15, fflags, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2339152921 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
or x19, x13, x17
slliw x19, x20, 2
li x2, 2415919070
c.swsp x16, 12(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 37
li x13, 20
csrrw x15, fcsr, x13
fnmsub.s f19, f17, f16, f17, rup
csrrs x19, fflags, x0
fnmsub.d f15, f16, f16, f18, rmm
csrrs x18, fflags, x0
li x9, 2415919050
lw x20, 1(x9)
srl x14, x19, x16
fnmsub.d f18, f18, f16, f15, rdn
csrrs x15, fflags, x0
fence.i
divuw x18, x18, x18
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
flt.d x18, f18, f18
csrrs x16, fflags, x0
fcvt.d.w f17, x13
csrrs x16, fflags, x0
c.srai x15, 17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x17, x13, x18
sra x18, x14, x15
feq.s x17, f16, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi x14, -7
fence.i
ori x17, x14, 375
li x2, 2415919050
c.sdsp x13, 0(sp)
divu x16, x14, x13
fleq.s x13, f15, f19
csrrs x14, fflags, x0
sll x14, x15, x17
c.li x14, -29
fminm.s f15, f13, f20
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x18, x17
fence.i
fcvt.lu.s x14, f17, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f19, f20, f19, f16, rdn
csrrs x16, fflags, x0
csrrwi x16, dpc, 10
divu x14, x17, x18
mulhsu x16, x19, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x16, fflags, x0
fmax.s f17, f16, f16
csrrs x17, fflags, x0
li x19, 3352884608311621036
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval2, x19
fcvt.s.d f15, f17, rdn
csrrs x20, fflags, x0
li x19, 8029535624710990484
csrrs x13, mtval, x19
fmaxm.s f15, f16, f16
csrrs x16, fflags, x0
fcvt.lu.d x20, f14, rne
csrrs x16, fflags, x0
fle.s x17, f19, f20
csrrs x13, fflags, x0
fle.d x18, f16, f14
csrrs x14, fflags, x0
divuw x20, x18, x18
fmin.s f15, f18, f18
csrrs x13, fflags, x0
remw x20, x17, x16
c.srli x14, 62
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f15, f20, f15, rne
csrrs x19, fflags, x0
fence.i
c.addi x16, -30
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x17, x16, 1459
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rup
csrrs x16, fflags, x0
fadd.d f18, f18, f16, rtz
csrrs x17, fflags, x0
sub x16, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x18
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 15(x9)
c.ebreak
fcvtmod.w.d x19, f15, rtz
csrrs x13, fflags, x0
fence.i
c.andi x13, 30
c.lui x16, 0xfffec
fmv.x.d x20, f17
csrrs x14, fflags, x0
fence.i
srlw x20, x16, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup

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