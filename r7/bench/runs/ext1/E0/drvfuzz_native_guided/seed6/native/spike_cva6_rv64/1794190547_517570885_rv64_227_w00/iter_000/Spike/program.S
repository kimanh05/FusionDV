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
li x13, 0x582707c031d9e9f4
li x14, 0x3369222ed5a7754a
li x15, 0x137f6b86e6e61ddd
li x16, 0x37fbd54aff0ea768
li x17, 0x2353d839fbb2848d
li x18, 0x95d24e63f4f6f0cc
li x19, 0x1084b7b8d037c893
li x20, 0x90002a6898f1113a
li x8, 0x87b92de5cca6a88
fmv.d.x f13, x8
li x8, 0x30d47ba2db00fdd9
fmv.d.x f14, x8
li x8, 0xe8441ccbebe68fa1
fmv.d.x f15, x8
li x8, 0x9aa75b4daefc6b76
fmv.d.x f16, x8
li x8, 0x5c0028e834e0c39d
fmv.d.x f17, x8
li x8, 0x84c133707f36787d
fmv.d.x f18, x8
li x8, 0xe146b335447acb8
fmv.d.x f19, x8
li x8, 0x14a660d5cc597416
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc4099975962bb932
sd x10, 0(x9)
li x10, 0x5ee8992134d0a3bb
sd x10, 8(x9)
li x10, 0x38dd29dd153e6ec9
sd x10, 16(x9)
li x10, 0x1545958885b36660
sd x10, 24(x9)
li x10, 0x6ff1c550602ea84f
sd x10, 32(x9)
li x10, 0x824e26cda81d2f36
sd x10, 40(x9)
li x10, 0x6a962098158d6144
sd x10, 48(x9)
li x10, 0x2f3370f99e2fc7ff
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
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x19, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x16, x15, x14
fleq.s x13, f13, f13
csrrs x19, fflags, x0
fence.i
feq.s x15, f15, f13
csrrs x14, fflags, x0
flt.d x15, f14, f18
csrrs x19, fflags, x0
fnmadd.d f17, f14, f14, f17, dyn
csrrs x13, fflags, x0
fminm.d f16, f15, f14
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x20
li x19, -6951288447249070453
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x13, instret, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sra x16, x17, x14
fnmsub.s f14, f14, f13, f15, dyn
csrrs x20, fflags, x0
xor x15, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f13, x18, rne
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x15
divuw x18, x14, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x16
fence.i
c.add x18, x16
or x13, x17, x14
fence.i
flt.d x15, f19, f19
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919071
c.lw x14, 0(x10)
c.addi x17, -31
fle.d x16, f14, f16
csrrs x13, fflags, x0
fcvtmod.w.d x14, f20, rtz
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
fclass.d x17, f20
csrrs x14, fflags, x0
li x10, 2415919033
flw f14, 11(x10)
csrrs x15, fflags, x0
mulhsu x17, x16, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x15, fflags, x0
fmaxm.s f20, f15, f20
csrrs x14, fflags, x0
c.ebreak
fsub.s f13, f17, f14, dyn
csrrs x15, fflags, x0
divw x13, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
or x17, x14, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x18
fence.i
addi x15, x17, -381
srl x17, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919055
lwu x19, 9(x10)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x19, f15
csrrs x16, fflags, x0
fence.i
fltq.s x20, f13, f13
csrrs x18, fflags, x0
c.add x16, x14
c.or x13, x13
fsgnjx.s f17, f13, f14
csrrs x14, fflags, x0
fcvt.d.wu f18, x14
csrrs x14, fflags, x0
fsgnjn.d f20, f20, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.d f15, f15, f18, dyn
csrrs x19, fflags, x0
c.mv x15, x18
divuw x17, x19, x18
c.addi x19, 17
fmul.s f20, f14, f13, dyn
csrrs x13, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, dyn
csrrs x17, fflags, x0
addi x14, x13, -1698
fltq.s x16, f15, f20
csrrs x19, fflags, x0
srai x15, x13, 2
c.xor x15, x14
fence.i
fence.tso
srli x13, x18, 45
fli.d f18, inf
csrrs x17, fflags, x0
li x9, 2415919051
flw f17, 3(x9)
csrrs x16, fflags, x0
fence.i
li x19, -3256719751910362179
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x13, -1372
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x16, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x13, fflags, x0
li x11, 2415919063
c.ld x15, 0(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fclass.s x13, f14
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x16, x18
sub x18, x15, x17
fence io, iorw
c.lui x16, 0xffff9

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