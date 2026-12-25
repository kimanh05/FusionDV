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
li x13, 0x95c0f0fd9206ac7f
li x14, 0x2839b4f21d8e73bb
li x15, 0xd182086b48d79858
li x16, 0xe569821af341368
li x17, 0xbdec109c41cda521
li x18, 0x8fc61334d080febe
li x19, 0x99a3abfd8e827b7a
li x20, 0x7aa8b8e7b6c53bce
li x8, 0x146c5b266414f40
fmv.d.x f13, x8
li x8, 0xe862c75c4ca198ce
fmv.d.x f14, x8
li x8, 0x6a139b7c096f6576
fmv.d.x f15, x8
li x8, 0x217e98d5919c91b2
fmv.d.x f16, x8
li x8, 0x1fe1f1b0d42f2f36
fmv.d.x f17, x8
li x8, 0x5542e88c303270fd
fmv.d.x f18, x8
li x8, 0xd4da9def5bec7748
fmv.d.x f19, x8
li x8, 0x42daf4098a3cf4bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3d5791285797b6f8
sd x10, 0(x9)
li x10, 0x77793052d700c64f
sd x10, 8(x9)
li x10, 0x215b0707eeb8a5ca
sd x10, 16(x9)
li x10, 0xea2f8c3c078cdb3e
sd x10, 24(x9)
li x10, 0xac81c83f43d095ba
sd x10, 32(x9)
li x10, 0xa42f02a78bb15917
sd x10, 40(x9)
li x10, 0x9c6f1f97897b21
sd x10, 48(x9)
li x10, 0xbda7e3cbd88f593e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f20, f20, f20, rmm
csrrs x14, fflags, x0
fdiv.d f14, f14, f19, rmm
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 16(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x20
c.lui x20, 0x16
c.sub x13, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 47
fence.i
fcvt.wu.s x13, f19, rup
csrrs x13, fflags, x0
li x2, 2415919043
c.lwsp x15, 0(sp)
feq.d x17, f18, f18
csrrs x20, fflags, x0
flt.s x19, f19, f15
csrrs x15, fflags, x0
li x14, 5373639088303802779
csrrw x14, dscratch0, x14
li x19, 1090693588
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, dcsr, x19
li x16, -5799691476017718851
csrrs x15, mtval2, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, dyn
csrrs x20, fflags, x0
fli.d f14, 0.25
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rup
csrrs x19, fflags, x0
flt.s x17, f18, f15
csrrs x17, fflags, x0
c.subw x15, x13
li x10, 2415919032
sb x13, 12(x10)
fmul.s f17, f19, f15, rne
csrrs x17, fflags, x0
fsqrt.d f15, f16, dyn
csrrs x19, fflags, x0
fmax.s f20, f16, f14
csrrs x13, fflags, x0
fmsub.d f15, f15, f16, f14, dyn
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 26
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 12(x8)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fltq.s x15, f20, f14
csrrs x14, fflags, x0
divu x16, x16, x13
fmaxm.d f18, f17, f18
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sll x20, x16, x13
fcvt.wu.s x16, f15, rup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
fence.i
fadd.s f17, f17, f17, rup
csrrs x16, fflags, x0
li x11, 2415919035
fsd f20, 3(x11)
csrrs x16, fflags, x0
fence.i
fltq.d x13, f20, f17
csrrs x19, fflags, x0
fsgnjx.d f15, f20, f13
csrrs x14, fflags, x0
fli.s f17, 0.5
csrrs x20, fflags, x0
remu x13, x13, x17
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x13
fmaxm.s f13, f20, f20
csrrs x19, fflags, x0
srlw x17, x17, x19
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x13, 222
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 10(x9)
csrrwi x13, mtval, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f15, f16, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919057
c.sw x15, 4(x12)
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 59
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x17
remw x17, x20, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x15, -806
csrrci x13, mtval2, 18
addw x13, x15, x15
fence.i
subw x14, x17, x19
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x16, x13
c.mv x20, x18
remu x19, x17, x20
li x9, 2415919059
ld x14, 6(x9)
li x8, 2415919033
c.ld x15, 16(x8)
fmul.d f15, f20, f16, rne
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x15
mulh x16, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, 16
fcvt.w.s x15, f14, dyn
csrrs x13, fflags, x0
fcvt.d.w f13, x13
csrrs x14, fflags, x0
c.li x14, -2
sraw x14, x18, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
srli x18, x20, 56
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2874306726 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1727577554 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x14, x17, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x18
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 6
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1292108750270628604 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 7280880545254090580 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fcvt.d.lu f19, x20, rtz
csrrs x16, fflags, x0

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