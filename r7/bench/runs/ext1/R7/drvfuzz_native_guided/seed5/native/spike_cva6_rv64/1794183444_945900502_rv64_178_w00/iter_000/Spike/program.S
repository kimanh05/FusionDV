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
li x13, 0xf6316fc19e65e90e
li x14, 0xb638186375ba2434
li x15, 0xd430cb863f72eda9
li x16, 0x3b6663d052a076c2
li x17, 0xad98a5c26e19d52c
li x18, 0xb3d61da0097f90a7
li x19, 0x94cfb81c38ca11d9
li x20, 0x8ffa8bc0ca943d4e
li x8, 0xeba8713231e45445
fmv.d.x f13, x8
li x8, 0xb038c3117962dc7c
fmv.d.x f14, x8
li x8, 0x8e1026c1b7baa03e
fmv.d.x f15, x8
li x8, 0x4154404520ff206f
fmv.d.x f16, x8
li x8, 0xfc1f96983575b82e
fmv.d.x f17, x8
li x8, 0x76344bc58ee53609
fmv.d.x f18, x8
li x8, 0xadb28c3426ab815d
fmv.d.x f19, x8
li x8, 0xce8ed02ce950c35f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe0311df22df6bda1
sd x10, 0(x9)
li x10, 0x933ae5e75266fa90
sd x10, 8(x9)
li x10, 0x711a6148734f839b
sd x10, 16(x9)
li x10, 0x5c9e4faf356b3808
sd x10, 24(x9)
li x10, 0xf90bb17dfa11f7c2
sd x10, 32(x9)
li x10, 0xa779830379a04970
sd x10, 40(x9)
li x10, 0x38f59b98e440250a
sd x10, 48(x9)
li x10, 0x262f9f6b98945745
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
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x18
li x8, 2415919036
lh x14, 16(x8)
addw x17, x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f19, f19, f20
csrrs x16, fflags, x0
fli.s f13, 0.625
csrrs x14, fflags, x0
fmin.d f17, f17, f19
csrrs x17, fflags, x0
fli.d f15, 16.0
csrrs x14, fflags, x0
fcvt.lu.s x14, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919049
fld f14, 8(x10)
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, -32
divw x15, x18, x20
fltq.d x20, f15, f13
csrrs x20, fflags, x0
fence.i
fence.i
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x19, 24
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
mul x16, x15, x19
fcvt.s.d f17, f16, dyn
csrrs x16, fflags, x0
sltu x13, x20, x16
fcvt.d.w f19, x17
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x14
c.srli x14, 35
fsub.d f15, f19, f18, rup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x13, x18
divu x18, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -3315295757418576419
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, cycle, x15
fround.s f15, f17, dyn
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x19, x16, -68
slli x18, x17, 15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
div x19, x19, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
sub x15, x15, x18
flt.s x14, f17, f13
csrrs x19, fflags, x0
rem x19, x14, x13
fle.s x17, f20, f16
csrrs x16, fflags, x0
c.subw x15, x15
fence.i
c.or x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
srli x20, x14, 47
fcvt.l.s x17, f13, rtz
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, 28
li x19, 1091153240
csrrw x20, dcsr, x19
fence.i
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4621735809321731141 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 7602525850778348420 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 7
csrrw x19, fflags, x13
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x8)
fclass.s x20, f19
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 10
fnmadd.d f16, f16, f16, f14, dyn
csrrs x13, fflags, x0
mulhsu x14, x15, x13
fmsub.s f14, f19, f13, f20, rmm
csrrs x14, fflags, x0
fminm.s f15, f14, f18
csrrs x15, fflags, x0
sllw x13, x13, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x19
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x16
csrrs x15, fflags, x0
fence.i
fcvt.d.w f13, x17
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x20
fmsub.s f19, f16, f17, f17, rne
csrrs x17, fflags, x0
divuw x17, x15, x15
divuw x18, x17, x13
fmv.x.d x18, f15
csrrs x20, fflags, x0
fmin.d f17, f13, f18
csrrs x13, fflags, x0
li x12, 2415919045
fsw f18, 12(x12)
csrrs x18, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 12(sp)
c.lui x15, 0x1c
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
li x8, 2415919065
c.sd x14, 0(x8)
fnmadd.d f20, f18, f19, f20, rdn
csrrs x14, fflags, x0
sraiw x14, x18, 17
fence.i
c.mv x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x14, x15, x17
li x17, 34
csrrc x14, fcsr, x17
fround.d f15, f20, dyn
csrrs x18, fflags, x0
addi x19, x20, 1456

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