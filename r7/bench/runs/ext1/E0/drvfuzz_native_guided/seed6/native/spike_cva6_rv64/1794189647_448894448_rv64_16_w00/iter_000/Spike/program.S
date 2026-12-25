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
li x13, 0x764833b3a43ef804
li x14, 0xc0a43f0d04151a37
li x15, 0x8e90ee32191543c6
li x16, 0x929e7395f7bab441
li x17, 0x93e8a538f319e9f1
li x18, 0x4d4b0772aec179bd
li x19, 0xc9fe84a080ba57ff
li x20, 0xf830a7a046376d48
li x8, 0xc6083ed29f40fb98
fmv.d.x f13, x8
li x8, 0x2efc2f333da67f46
fmv.d.x f14, x8
li x8, 0xa9077f56fdb20033
fmv.d.x f15, x8
li x8, 0xe56b871189cdb473
fmv.d.x f16, x8
li x8, 0x687ad9f7dbc99d44
fmv.d.x f17, x8
li x8, 0xfcf9acbd10cfe540
fmv.d.x f18, x8
li x8, 0xf04d8f60851b798c
fmv.d.x f19, x8
li x8, 0xa30cbbaf95384b82
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6a417cdc343ce1aa
sd x10, 0(x9)
li x10, 0xb7109803aedc25b9
sd x10, 8(x9)
li x10, 0x8aaae64016991fa8
sd x10, 16(x9)
li x10, 0x22363d743d79e85d
sd x10, 24(x9)
li x10, 0x587c961ea16d893d
sd x10, 32(x9)
li x10, 0xc3b678018051795e
sd x10, 40(x9)
li x10, 0xbd09074299869399
sd x10, 48(x9)
li x10, 0xf64287cceca5c796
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
fsgnjn.s f14, f17, f15
csrrs x16, fflags, x0
fcvt.s.lu f16, x18, dyn
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
fence.i
fcvt.l.s x17, f17, rmm
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 5(x9)
csrrs x17, fflags, x0
c.ebreak
c.xor x15, x13
flt.s x17, f14, f19
csrrs x20, fflags, x0
li x19, -3962948335472002875
csrrs x15, mscratch, x19
divu x18, x18, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x18
csrrs x17, fflags, x0
csrrci x16, mtval2, 9
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f14, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033
lb x15, 13(x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
fmul.d f15, f20, f16, rdn
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919036
ld x18, 6(x10)
fminm.s f13, f15, f13
csrrs x14, fflags, x0
add x14, x15, x18
csrrci x19, cycle, 5
fmax.s f17, f19, f17
csrrs x13, fflags, x0
rem x20, x14, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x14, x15
fnmsub.d f13, f17, f16, f18, rup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fence.i
mulhu x17, x17, x14
fence ow, ir
li x20, 4651002924630409019
csrrc x17, dscratch1, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x14
fence.i
csrrci x20, mtval2, 24
fltq.s x13, f20, f16
csrrs x19, fflags, x0
csrrwi x19, dscratch1, 8
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x16, x17, x14
c.xor x15, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x19
slli x16, x19, 5
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 8(x9)
csrrs x15, fflags, x0
fcvt.s.w f15, x13, rdn
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x14, x19, 29
fadd.d f13, f16, f20, rne
csrrs x14, fflags, x0
c.subw x14, x13
addiw x14, x17, -341
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x15
c.lui x17, 0xfffea
fleq.d x17, f15, f20
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x15, -428
c.addi16sp sp, 16
xor x13, x16, x13
div x17, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.s f19, f16, dyn
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x13, x18
fsgnjn.s f17, f16, f20
csrrs x17, fflags, x0
fence.i
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x20, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x17, x16
sllw x19, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919052
fsd f16, 13(x9)
csrrs x14, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8203927401989388250 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2571057020056095878 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x15
fence.i
sub x14, x14, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
fsqrt.d f14, f18, rmm
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x20, 46
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, dyn
csrrs x19, fflags, x0
fminm.d f16, f18, f14
csrrs x14, fflags, x0
lui x16, 270336
fmin.s f16, f20, f20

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