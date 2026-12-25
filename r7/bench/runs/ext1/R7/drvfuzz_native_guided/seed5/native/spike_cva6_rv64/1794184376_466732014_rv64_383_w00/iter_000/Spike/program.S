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
li x13, 0xa792f80cf195b144
li x14, 0x39fed59e589b4b19
li x15, 0xd4d09986f34b721f
li x16, 0x46d171d4496cf461
li x17, 0xd9b2b90aab723683
li x18, 0x4d3c903d8855f5d8
li x19, 0x6b0a35900a721d23
li x20, 0xf767cef1f6e7fc44
li x8, 0xf4e22a37b8bf17da
fmv.d.x f13, x8
li x8, 0xa7ce3f5018c9015f
fmv.d.x f14, x8
li x8, 0xd8519b10c951815a
fmv.d.x f15, x8
li x8, 0x4ea20543cd850d28
fmv.d.x f16, x8
li x8, 0x6f440cebf7432e3b
fmv.d.x f17, x8
li x8, 0xd366e5170fbd4ef3
fmv.d.x f18, x8
li x8, 0xa76dc10e363097f0
fmv.d.x f19, x8
li x8, 0xde9cf2ac0498e7d4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4f8b73998a32e84e
sd x10, 0(x9)
li x10, 0xb2faef4d1c20e45e
sd x10, 8(x9)
li x10, 0x9b01c0ebe50d1e02
sd x10, 16(x9)
li x10, 0xa5282ddf0aee0b4b
sd x10, 24(x9)
li x10, 0xe4d70f9b0daac491
sd x10, 32(x9)
li x10, 0xe966f5d10bccfcda
sd x10, 40(x9)
li x10, 0x4b43704a27499238
sd x10, 48(x9)
li x10, 0xfdff8b04b65d622e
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
rem x15, x16, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 0(sp)
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919068
flw f17, 14(x10)
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f18, f19, f15, rtz
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fence.i
fmadd.s f17, f20, f20, f20, dyn
csrrs x16, fflags, x0
li x20, 1073971840
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, dcsr, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, dyn
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x18
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x20, x14, x20
sraw x20, x20, x15
fle.s x20, f17, f18
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x15
fminm.s f19, f15, f15
csrrs x17, fflags, x0
li x9, 2415919072
fsd f20, 0(x9)
csrrs x15, fflags, x0
fmul.s f17, f15, f14, rdn
csrrs x18, fflags, x0
c.xor x13, x14
li x2, 2415919036
c.sdsp x17, 0(sp)
li x11, 2415919053
sd x13, 16(x11)
c.addi16sp sp, 16
mul x18, x18, x18
remuw x15, x20, x14
fminm.d f17, f17, f17
csrrs x17, fflags, x0
li x12, 2415919061
sh x14, 10(x12)
li x2, 2415919061
c.sdsp x15, 16(sp)
fcvtmod.w.d x20, f16, rtz
csrrs x17, fflags, x0
sra x18, x13, x13
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6051186714104359907 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -2962682292860246512 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.d f14, f15, f17, rne
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x13, 565
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x14, fflags, x0
fcvt.d.lu f17, x16, rdn
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x13, x15, -1269
fmaxm.d f16, f15, f19
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x19, x16, x13
fsgnjx.s f18, f14, f18
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 24
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 28
fsgnjx.d f16, f18, f13
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x14, f20, f18
csrrs x14, fflags, x0
froundnx.s f19, f14, rmm
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 22
fence.i
rem x18, x16, x15
fadd.s f19, f17, f20, rmm
csrrs x16, fflags, x0
fence.i
fminm.s f14, f16, f20
csrrs x15, fflags, x0
fround.s f18, f13, dyn
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fnmsub.s f17, f16, f14, f16, rmm
csrrs x16, fflags, x0
fence.i
mulhu x19, x18, x14
c.nop
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x18, x13, 1044
fli.d f18, 3.0
csrrs x17, fflags, x0
slt x20, x17, x19
mulh x14, x17, x18
li x14, 5374307894720238018
csrrc x20, mtval2, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x18, x18
fence.i
fsub.s f17, f19, f18, rne
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 6(x12)
fmv.x.w x18, f15
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 15(x10)
fmaxm.s f19, f20, f13
csrrs x16, fflags, x0
c.li x15, 0
c.addiw x20, -17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
fleq.d x14, f19, f15
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x19, fflags, x0
fcvt.d.lu f15, x14, rdn
csrrs x19, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x14, x17, 5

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