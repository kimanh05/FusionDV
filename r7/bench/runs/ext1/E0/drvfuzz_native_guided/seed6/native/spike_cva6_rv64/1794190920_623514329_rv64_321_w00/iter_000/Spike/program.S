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
li x13, 0xf5157634f3799b76
li x14, 0xb7b4fe748b039f0b
li x15, 0x7625f8a5ff6d3ddd
li x16, 0xd44205e98460ae1c
li x17, 0x4b60db09fe2c3046
li x18, 0xda4e603c00d4b81b
li x19, 0xd85982f774b78f64
li x20, 0x12c8cf4035ee050
li x8, 0x5827c979d1115cfa
fmv.d.x f13, x8
li x8, 0x678c3e4146c69a33
fmv.d.x f14, x8
li x8, 0x32f4da997810f271
fmv.d.x f15, x8
li x8, 0x42cd1a942957621c
fmv.d.x f16, x8
li x8, 0xf0b4a9877d82ade0
fmv.d.x f17, x8
li x8, 0xf6de40caed7cbaa6
fmv.d.x f18, x8
li x8, 0xb42e1245b144d00
fmv.d.x f19, x8
li x8, 0x8e214d434ce605d2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb226c516ad887fa
sd x10, 0(x9)
li x10, 0xdaf690e442665d6e
sd x10, 8(x9)
li x10, 0x24afdb741efcd8c9
sd x10, 16(x9)
li x10, 0x83c920ad925feab9
sd x10, 24(x9)
li x10, 0xc9ce9b42665fd6ee
sd x10, 32(x9)
li x10, 0x3b864d44a9869ff4
sd x10, 40(x9)
li x10, 0xe89e518ea5858b87
sd x10, 48(x9)
li x10, 0x1e8a9624926e7041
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
divuw x18, x13, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x14, x16
sltu x13, x18, x17
fdiv.s f15, f16, f14, rtz
csrrs x13, fflags, x0
fence.i
sra x14, x15, x14
li x8, 2415919070
c.lw x14, 8(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
and x13, x13, x13
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x13, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 454066437501613124 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 6059744171300328123 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
addw x13, x19, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
slt x20, x14, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x13, x13
csrrci x14, dcsr, 15
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x20, x15, 57
fltq.d x19, f15, f14
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x14
fround.s f14, f19, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
ori x16, x16, -1218
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x18, x15, x17
c.li x20, -28
fmaxm.s f16, f16, f19
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f14, f18, f15, f16, rtz
csrrs x20, fflags, x0
divw x18, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919035
c.ldsp x17, 0(sp)
c.and x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x20, f19, f18
csrrs x15, fflags, x0
fdiv.d f13, f19, f18, rne
csrrs x20, fflags, x0
csrrsi x16, cycle, 1
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.mv x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.or x14, x15
fli.d f16, 0.375
csrrs x17, fflags, x0
fence.i
li x9, 2415919063
flw f19, 10(x9)
csrrs x19, fflags, x0
fmadd.s f20, f14, f18, f14, dyn
csrrs x13, fflags, x0
fltq.s x18, f17, f15
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x19
c.andi x14, -21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f20, f20, f17
csrrs x20, fflags, x0
li x13, 27
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, mcause, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -4746745999349985510 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3688861880110311447 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srlw x14, x19, x18
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 13(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3403533624 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2928797981 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f14, f15, f18, f19, rmm
csrrs x13, fflags, x0
li x8, 2415919051
c.sd x14, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x20
fence.i
fence.i
mul x15, x17, x20
li x11, 2415919054
fsd f14, 10(x11)
csrrs x19, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
ori x15, x13, 1822
li x13, -1 # SDModel boundary_value: integer boundary operand
xor x20, x13, x13
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x20
fnmsub.s f18, f18, f18, f16, dyn
csrrs x18, fflags, x0
fence.i
remw x13, x14, x20
li x20, 4
csrrs x16, frm, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x18, f13, f14
csrrs x14, fflags, x0
li x10, 2415919041
lh x14, 8(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.d x14, f15, f20
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup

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