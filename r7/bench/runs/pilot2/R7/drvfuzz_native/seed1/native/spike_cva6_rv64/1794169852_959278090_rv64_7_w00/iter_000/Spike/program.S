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
li x13, 0xf1fa322d2e40ec4c
li x14, 0xccbbbe43a6bd36fb
li x15, 0xd340e2df4a997357
li x16, 0x97af83fe96754733
li x17, 0xccc95abf61a084aa
li x18, 0x9c7c66710fce0fd5
li x19, 0x7cf728ef3042bb47
li x20, 0x4a687f2ade1709c2
li x8, 0x46f9fdcfe4d50333
fmv.d.x f13, x8
li x8, 0xc7771125d779b6ca
fmv.d.x f14, x8
li x8, 0x5c074393c46a4c75
fmv.d.x f15, x8
li x8, 0xde5b815d4b1b2aa1
fmv.d.x f16, x8
li x8, 0xd57067419ebe45a9
fmv.d.x f17, x8
li x8, 0xd7c02f0a4d248949
fmv.d.x f18, x8
li x8, 0x35c2b6c61c9528cf
fmv.d.x f19, x8
li x8, 0xdfc8335f297382cc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95e365d3b0bb54ba
sd x10, 0(x9)
li x10, 0xf715e4abce20b928
sd x10, 8(x9)
li x10, 0x7ae923788d8af1d4
sd x10, 16(x9)
li x10, 0xcb7ff29ee71a642e
sd x10, 24(x9)
li x10, 0x152da875bceb4256
sd x10, 32(x9)
li x10, 0xc93b4ac0595617da
sd x10, 40(x9)
li x10, 0x59cf5ba33b69dfd8
sd x10, 48(x9)
li x10, 0x63543880d3008ef4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.addw x14, x13
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 11(x8)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x20, 0x12
fsub.d f13, f19, f15, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x15, x18, x13
li x9, 2415919033
c.lw x14, 8(x9)
c.lui x14, 0x1c
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6996633804866042028 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3873541301099750190 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f14, f14, f13
csrrs x18, fflags, x0
remw x16, x14, x13
fence.i
fence.i
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x15, f16
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
xor x16, x19, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x16, x20, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x19, x18, x17
fminm.s f16, f13, f14
csrrs x13, fflags, x0
fclass.s x19, f13
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.s f19, f14, f13, rdn
csrrs x15, fflags, x0
fmin.s f18, f18, f17
csrrs x19, fflags, x0
li x9, 2415919039
lwu x17, 14(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919071
c.ldsp x16, 16(sp)
c.nop
divu x18, x19, x20
fcvt.s.l f20, x16, rmm
csrrs x20, fflags, x0
fnmsub.s f18, f18, f19, f18, rne
csrrs x16, fflags, x0
fence.i
li x9, 2415919056
c.ld x13, 16(x9)
fence.i
addiw x20, x13, -1417
c.lui x14, 0x12
c.srli x15, 54
fnmsub.s f18, f13, f13, f18, rne
csrrs x15, fflags, x0
remw x18, x16, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 40
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x16, x20
fence.i
li x10, 2415919063
fsw f20, 12(x10)
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 8(x8)
mul x17, x20, x18
li x11, 2415919066
sd x14, 14(x11)
fmax.s f19, f13, f13
csrrs x15, fflags, x0
fround.d f18, f18, rne
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 15(x8)
csrrs x16, fflags, x0
divu x15, x14, x13
csrrsi x16, fcsr, 23
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rne
csrrs x19, fflags, x0
srliw x18, x17, 6
fence.tso
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x15, x19
li x13, 3996009712078099270
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x13, cycle, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x20, dpc, 19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x18, x14, x15
slli x18, x19, 14
fsqrt.s f16, f17, rmm
csrrs x18, fflags, x0
fltq.s x18, f19, f19
csrrs x18, fflags, x0
fli.d f19, 128.0
csrrs x14, fflags, x0
fcvt.w.s x13, f15, dyn
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x19, 40
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x17, x20, x17
li x8, 2415919045
c.ld x14, 16(x8)
li x9, 2415919058
fsw f15, 8(x9)
csrrs x17, fflags, x0
remu x18, x16, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x17, -555
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x15
fclass.d x15, f17
csrrs x14, fflags, x0
fli.s f20, 3.0
csrrs x13, fflags, x0
fadd.d f14, f15, f16, dyn
csrrs x15, fflags, x0
fclass.s x19, f15
csrrs x13, fflags, x0
fsgnjx.s f13, f16, f19
csrrs x19, fflags, x0
fnmadd.s f16, f19, f17, f14, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 4(sp)
c.slli x17, 61
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x15, x20
fle.d x15, f18, f15
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addi x13, 20
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x13
c.addi16sp sp, 16
csrrsi x14, time, 30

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