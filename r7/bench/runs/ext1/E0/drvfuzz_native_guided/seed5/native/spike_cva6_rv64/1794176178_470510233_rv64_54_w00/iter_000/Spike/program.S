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
li x13, 0xe5cc9dea8872c434
li x14, 0x925d645c1e7ecca4
li x15, 0x42bf9326f3c5601a
li x16, 0xb41eed25905f9975
li x17, 0xc83fab3bfbaffac
li x18, 0x51c0d2cae79f4699
li x19, 0x17b28d5d537bfe3c
li x20, 0x8f72704718112e07
li x8, 0x195b1534d36b507d
fmv.d.x f13, x8
li x8, 0x34e86a15975837b
fmv.d.x f14, x8
li x8, 0xfacb8b1cc0f4f104
fmv.d.x f15, x8
li x8, 0x1130de09d5068d04
fmv.d.x f16, x8
li x8, 0x777545520120077c
fmv.d.x f17, x8
li x8, 0xc6c493a8d2a913fa
fmv.d.x f18, x8
li x8, 0x1c83599fdbb2bab2
fmv.d.x f19, x8
li x8, 0xe066d84c4767685b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x827205558b7f3752
sd x10, 0(x9)
li x10, 0xd793625e15dc3bd2
sd x10, 8(x9)
li x10, 0x987a5eca29b7a276
sd x10, 16(x9)
li x10, 0x96ddf8cb1bb5ce07
sd x10, 24(x9)
li x10, 0x591488c1ad78396a
sd x10, 32(x9)
li x10, 0x7fdcd231ec876c47
sd x10, 40(x9)
li x10, 0x331480ce5b70796d
sd x10, 48(x9)
li x10, 0x556470ae14a6df55
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
c.andi x13, 23
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rdn
csrrs x20, fflags, x0
fmadd.d f16, f14, f18, f20, rne
csrrs x16, fflags, x0
c.nop
li x11, 2415919054
sb x20, 7(x11)
sltu x20, x17, x18
divw x13, x18, x14
divw x17, x15, x17
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x19, x15, 60
sltiu x19, x19, -1433
fcvtmod.w.d x15, f18, rtz
csrrs x14, fflags, x0
li x11, 2415919056
sb x18, 9(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 14
c.nop
c.lui x18, 0x1e
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919050
c.ldsp x16, 8(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fmsub.d f18, f14, f20, f13, rmm
csrrs x17, fflags, x0
or x16, x15, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x13, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x20, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033
flw f14, 7(x10)
csrrs x14, fflags, x0
li x18, 7
csrrs x15, fflags, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fsgnjx.d f18, f19, f14
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f17, f14, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x17, 6
li x10, 2415919055
sb x20, 3(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
slli x20, x16, 26
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 35
fnmadd.s f17, f14, f15, f19, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
fminm.s f13, f13, f13
csrrs x15, fflags, x0
fcvt.s.wu f17, x16, rmm
csrrs x13, fflags, x0
fmul.s f17, f13, f13, dyn
csrrs x14, fflags, x0
li x12, 2415919072
c.sd x13, 8(x12)
div x15, x18, x17
fleq.d x14, f13, f14
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1115277644 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 577310793 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 8(x8)
csrrs x16, fflags, x0
li x19, -3197512321464299765
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval, x19
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x17, 3669182384191259785
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch1, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x13, x13, x16
divw x16, x19, x13
c.slli x14, 60
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.s x18, f17, rmm
csrrs x14, fflags, x0
feq.d x16, f16, f14
csrrs x17, fflags, x0
divuw x16, x15, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x20, x18, x14
fsgnjx.d f20, f18, f14
csrrs x20, fflags, x0
csrrsi x13, mtval, 14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x13, x18, x13
fltq.d x19, f16, f15
csrrs x19, fflags, x0
fcvt.s.d f18, f20, rtz
csrrs x20, fflags, x0
fence.i
csrrsi x15, mtval, 15
froundnx.s f20, f17, rup
csrrs x13, fflags, x0
csrrci x20, frm, 12
divu x17, x18, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x14, x16, x16
fmul.d f18, f17, f13, dyn
csrrs x16, fflags, x0
sub x17, x14, x16
add x16, x14, x15
mulhsu x14, x13, x15
fmaxm.s f19, f13, f15
csrrs x15, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 6(x10)
csrrs x18, fflags, x0
fence.i
fence.i
fmin.d f19, f13, f13
csrrs x17, fflags, x0
fmul.d f16, f17, f15, rne
csrrs x15, fflags, x0
fmaxm.d f19, f16, f15
csrrs x17, fflags, x0
fence.i
fleq.s x13, f17, f15
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4008727394 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3406266687 # Pseudo instruction for data-sensitive setup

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