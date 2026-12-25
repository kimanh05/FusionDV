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
li x13, 0x7889d51319cea9d8
li x14, 0xad64672bc9e404eb
li x15, 0x56287d0695b78556
li x16, 0xc3753e191e1c6b64
li x17, 0x1d499c66c2581770
li x18, 0xc514a72abd9af4ec
li x19, 0x6c2d805f78eec56
li x20, 0x9f41fe95c88f23d2
li x8, 0xdb48588517dee3a
fmv.d.x f13, x8
li x8, 0xfaa3f0a36fc13d7a
fmv.d.x f14, x8
li x8, 0x9ac18bfee048de58
fmv.d.x f15, x8
li x8, 0x7f4f452d1b629971
fmv.d.x f16, x8
li x8, 0x795e42c76965b14e
fmv.d.x f17, x8
li x8, 0x19b4e76e5240f5f
fmv.d.x f18, x8
li x8, 0xe2eabdcf114fb557
fmv.d.x f19, x8
li x8, 0x32664a9b205d4e4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xacb446000983f25f
sd x10, 0(x9)
li x10, 0x28196b88d6c45b6c
sd x10, 8(x9)
li x10, 0xadc13ab6923379d8
sd x10, 16(x9)
li x10, 0x15dbb36371ba7de8
sd x10, 24(x9)
li x10, 0x532683dd4f863c74
sd x10, 32(x9)
li x10, 0x5cccf80865c8b6b5
sd x10, 40(x9)
li x10, 0xe19aed72849c176d
sd x10, 48(x9)
li x10, 0xfd843e9c70d2e742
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x20, x17, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x17, x19, x13
lui x14, 503808
c.or x14, x15
fsgnjx.d f17, f19, f16
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x16
fcvt.d.s f15, f16
csrrs x16, fflags, x0
fence.i
fleq.d x15, f13, f15
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x13, 8
fence.i
c.mv x17, x14
fsqrt.s f15, f17, rne
csrrs x17, fflags, x0
froundnx.d f13, f18, dyn
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -1342
fminm.s f19, f18, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, -6500482236384052251
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrc x19, cycle, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x14, x17
fmv.x.w x14, f17
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x13, x14, 52
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
mul x15, x20, x16
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
c.sub x15, x15
fli.d f15, 1.5
csrrs x19, fflags, x0
fcvt.w.d x20, f19, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f18, f14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.s x16, f18
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.andi x14, -24
fcvt.lu.d x18, f20, dyn
csrrs x17, fflags, x0
fnmadd.s f20, f18, f14, f13, rmm
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 43
li x12, 2415919053
c.sw x14, 4(x12)
fence.i
fclass.s x18, f20
csrrs x13, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 15(x11)
csrrs x20, fflags, x0
li x16, 116
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x16, fcsr, x16
or x14, x18, x16
fmaxm.s f16, f14, f15
csrrs x16, fflags, x0
fmv.x.d x16, f16
csrrs x20, fflags, x0
fmul.d f20, f14, f14, rmm
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x16, x13, x18
c.ebreak
fcvt.d.wu f15, x16
csrrs x14, fflags, x0
li x15, -9223372036854775783
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x13, mcause, x15
lui x16, 270336
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x15, x15, 1587
fence irw, or
xor x15, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1989417537 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 23492633 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x15, f18, rne
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x18
fmv.w.x f13, x14
csrrs x17, fflags, x0
li x12, 2415919063
ld x16, 5(x12)
c.nop
srliw x17, x16, 22
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x19, x20, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x15, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rtz
csrrs x20, fflags, x0
flt.s x20, f17, f17
csrrs x17, fflags, x0
fnmsub.d f13, f16, f20, f16, rdn
csrrs x16, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x20
feq.d x15, f17, f19
csrrs x13, fflags, x0
feq.d x14, f18, f18
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x14, x14
fltq.d x18, f17, f19
csrrs x18, fflags, x0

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