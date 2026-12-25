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
li x13, 0xfa1d7c5613caa95e
li x14, 0x9effcfe9fc91f6bc
li x15, 0xd26a86ea9dbaeb70
li x16, 0xcc3dc917c7b54964
li x17, 0xe54d6d78637a8d5
li x18, 0x5fd028c892fe110e
li x19, 0x79a8152605a8504c
li x20, 0x8b571a86d73f8079
li x8, 0xe20b39f4b54d422
fmv.d.x f13, x8
li x8, 0xf0bc0cc7b303b6da
fmv.d.x f14, x8
li x8, 0x606a1a60f44259d
fmv.d.x f15, x8
li x8, 0x838e8c61f560ed89
fmv.d.x f16, x8
li x8, 0xb337975696c14dcb
fmv.d.x f17, x8
li x8, 0x972135ab6e69bd65
fmv.d.x f18, x8
li x8, 0xafc32aec84265b56
fmv.d.x f19, x8
li x8, 0x3be75cf78a4ed386
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x19d291adc9ce5f47
sd x10, 0(x9)
li x10, 0x4a5a0e8f4ece7c98
sd x10, 8(x9)
li x10, 0x8f8e6fa24b2cf2ef
sd x10, 16(x9)
li x10, 0xa723740501ada0fd
sd x10, 24(x9)
li x10, 0x1b1fc9d4dd76f1f9
sd x10, 32(x9)
li x10, 0x85af0f485947551d
sd x10, 40(x9)
li x10, 0x7c6d6b62e9a79b11
sd x10, 48(x9)
li x10, 0x6bb5b2fd73cb709a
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
c.li x13, 29
li x2, 2415919067
c.sdsp x20, 0(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x19, x20
c.xor x15, x13
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 4(x9)
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.or x13, x15
subw x19, x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7237360305014450336 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1336633731414501819 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.wu.s x18, f19, dyn
csrrs x15, fflags, x0
srlw x14, x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f13, f13, f16, rup
csrrs x19, fflags, x0
li x2, 2415919050
c.ldsp x18, 0(sp)
fle.s x15, f18, f18
csrrs x20, fflags, x0
flt.d x18, f20, f19
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, -1056
fle.s x13, f18, f18
csrrs x18, fflags, x0
fmul.d f15, f17, f20, rup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x19, x20
c.addi x17, 30
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x13, x18
fence.i
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x13, x17, x19
fence.i
c.andi x15, 3
li x10, 2415919036
c.sd x13, 0(x10)
fence.i
div x18, x17, x19
fcvt.d.lu f14, x17, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x15, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 0(x8)
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, 30
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x17, -763
fsub.d f15, f17, f15, rmm
csrrs x18, fflags, x0
feq.d x13, f16, f16
csrrs x13, fflags, x0
fcvt.w.s x13, f13, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x18, 202
c.xor x13, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x18, x16
mulhu x16, x17, x16
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x20, -1556
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x17, x20, x13
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x18, x16
fli.s f15, 3.0
csrrs x13, fflags, x0
fence.i
fdiv.s f17, f15, f20, rne
csrrs x15, fflags, x0
flt.d x18, f18, f14
csrrs x15, fflags, x0
srl x16, x15, x19
fence.i
fence.i
li x8, 2415919056
lb x20, 5(x8)
c.srai x13, 14
fsgnj.d f16, f18, f19
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x13, fflags, x0
fmin.s f13, f14, f18
csrrs x20, fflags, x0
li x2, 2415919048
c.swsp x18, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f20, f18
csrrs x13, fflags, x0
rem x18, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sub x15, x19, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 10(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
and x20, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.d f19, f19, f13
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x18, x14, x16
li x12, 2415919036
fsw f14, 3(x12)
csrrs x19, fflags, x0
lui x15, 40960
remuw x13, x18, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f15, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.subw x14, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
slt x19, x16, x20
add x20, x17, x13
li x8, 2415919063
fsd f14, 1(x8)
csrrs x13, fflags, x0
fnmadd.d f19, f19, f16, f16, rmm
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x16
li x17, 867628290945439144
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x14, dpc, x17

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