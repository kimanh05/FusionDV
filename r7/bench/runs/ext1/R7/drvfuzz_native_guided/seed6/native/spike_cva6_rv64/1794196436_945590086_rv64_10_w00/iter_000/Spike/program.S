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
li x13, 0x7df03b07b800e39e
li x14, 0xe6976b68e1c0710
li x15, 0x73ffbd1827b8acff
li x16, 0xd6cc59fd1f37d90b
li x17, 0xc49612e5662b0186
li x18, 0x39b85885ea13ecce
li x19, 0x5e3eb1536b50ff9d
li x20, 0x54b7558e7a115fe2
li x8, 0xc8b111c82dffba92
fmv.d.x f13, x8
li x8, 0xc6a4cdd4e24256c3
fmv.d.x f14, x8
li x8, 0xbcfcb08e337fd93d
fmv.d.x f15, x8
li x8, 0xc67d12c3cf03e94b
fmv.d.x f16, x8
li x8, 0xa1ec3d6d3297210a
fmv.d.x f17, x8
li x8, 0xfce0b561da76138f
fmv.d.x f18, x8
li x8, 0x37a14cc5ec7f4497
fmv.d.x f19, x8
li x8, 0xdb122447c35dff2d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc485649ac2b04b49
sd x10, 0(x9)
li x10, 0xd05b65bb6fd77598
sd x10, 8(x9)
li x10, 0x2d4e8c61fcd44524
sd x10, 16(x9)
li x10, 0xe2ecf0999f061968
sd x10, 24(x9)
li x10, 0xc1bc2705ccd8b16a
sd x10, 32(x9)
li x10, 0x1642e6c60bb01202
sd x10, 40(x9)
li x10, 0x3ca256598dce4d35
sd x10, 48(x9)
li x10, 0xa3f426e29e2067ca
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
fclass.s x15, f17
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
or x17, x19, x19
fsgnjn.s f15, f20, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
xori x13, x18, 1591
fcvt.l.s x14, f15, dyn
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x14, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f17, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 22
mul x17, x17, x19
csrrwi x19, dcsr, 19
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
fmaxm.s f17, f20, f17
csrrs x20, fflags, x0
c.li x14, -11
fcvtmod.w.d x17, f14, rtz
csrrs x18, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fence.i
fcvt.s.wu f18, x19, rdn
csrrs x20, fflags, x0
c.li x16, -3
fmaxm.d f17, f18, f18
csrrs x13, fflags, x0
fmsub.d f13, f19, f14, f19, rtz
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x13, dyn
csrrs x14, fflags, x0
fli.d f17, 0x1.0p-8
csrrs x20, fflags, x0
slti x13, x18, -592
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x2, 2415919070
c.ldsp x20, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x20, x18
csrrwi x20, mtval2, 27
fdiv.d f19, f15, f15, dyn
csrrs x19, fflags, x0
c.slli x15, 46
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 15(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 14(x8)
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x13, x18, x18
remw x20, x14, x20
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x14, x18, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x18, x16
fmv.x.d x18, f19
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x16, x19
fmaxm.d f20, f14, f19
csrrs x14, fflags, x0
li x11, 2415919037
fsd f16, 5(x11)
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x16
fmin.d f20, f14, f14
csrrs x18, fflags, x0
csrrci x17, dscratch0, 11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fsqrt.s f14, f13, rmm
csrrs x17, fflags, x0
srai x13, x19, 36
c.ebreak
fsqrt.d f20, f16, rup
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x19
fcvt.s.l f13, x16, dyn
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addw x15, x18, x16
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x17
li x9, 2415919062
sd x13, 12(x9)
fmin.s f20, f15, f18
csrrs x15, fflags, x0
c.srli x14, 33
li x12, 2415919048
lwu x16, 6(x12)
fmax.s f18, f18, f13
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x14, x20, x20
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x15
c.addi x15, 15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x16, x19, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x18, x18
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 16(x12)
csrrs x20, fflags, x0
fence.i
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 30
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7004411888554073502 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2993370228521351425 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f19 # Post data-sensitive cleanup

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