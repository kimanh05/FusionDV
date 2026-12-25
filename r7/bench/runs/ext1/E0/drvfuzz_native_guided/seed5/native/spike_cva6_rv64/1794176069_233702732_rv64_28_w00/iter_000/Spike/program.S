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
li x13, 0x8e4551a9a8f47bca
li x14, 0x8764d24fe15c864e
li x15, 0x774dcf607d06f7a1
li x16, 0x187073ef35f1869e
li x17, 0xb594b145a13d588e
li x18, 0x1a8d45a0a4e6fcb4
li x19, 0xdebd50ab23094d58
li x20, 0xf163f1bb532660e2
li x8, 0x27084669d88562f0
fmv.d.x f13, x8
li x8, 0x71fb38f90946fe90
fmv.d.x f14, x8
li x8, 0x1923d3724f458d3b
fmv.d.x f15, x8
li x8, 0x565d02028a236523
fmv.d.x f16, x8
li x8, 0xec72fa1b10ca68e
fmv.d.x f17, x8
li x8, 0x70014359da4125c4
fmv.d.x f18, x8
li x8, 0x88e9782056ce3a67
fmv.d.x f19, x8
li x8, 0x70924cdde79ab328
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x26227970d73c55d2
sd x10, 0(x9)
li x10, 0x854fededc7c0ae58
sd x10, 8(x9)
li x10, 0x3a3d01bdab79555
sd x10, 16(x9)
li x10, 0x9cfa1688edaeae41
sd x10, 24(x9)
li x10, 0xb37d999fa76ab7c2
sd x10, 32(x9)
li x10, 0x9ee74839baab8d0a
sd x10, 40(x9)
li x10, 0xa69e2f477157302b
sd x10, 48(x9)
li x10, 0x35158c71403ecfde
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
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f14, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919065
c.sw x14, 12(x12)
fnmadd.s f19, f18, f14, f13, dyn
csrrs x16, fflags, x0
rem x17, x16, x14
fence.i
fmax.d f16, f18, f16
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x20
fmv.x.w x20, f15
csrrs x16, fflags, x0
fmul.s f20, f20, f18, rne
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x15, x19, -476
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x17, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x17
c.nop
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 16(x10)
mulw x14, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 3
csrrc x20, frm, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x14, f20, f13
csrrs x14, fflags, x0
fence.i
fence.i
fle.d x16, f20, f16
csrrs x17, fflags, x0
fence.i
li x12, 2415919059
lw x16, 11(x12)
li x16, 91
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrc x18, fcsr, x16
addw x16, x18, x20
c.li x20, 22
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 3
fence.i
li x11, 2415919036
fld f20, 10(x11)
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x17
fence.i
fmadd.s f18, f13, f16, f16, dyn
csrrs x14, fflags, x0
c.lui x14, 0xffff7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 4(x10)
csrrci x16, dpc, 4
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.d f19, f14, f19
csrrs x18, fflags, x0
fround.s f16, f20, rmm
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fdiv.d f13, f15, f17, rne
csrrs x17, fflags, x0
fcvt.s.d f15, f15, rdn
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, rne
csrrs x14, fflags, x0
fclass.s x13, f15
csrrs x18, fflags, x0
sub x14, x18, x15
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f17, f15, f19, f17, dyn
csrrs x20, fflags, x0
mul x16, x15, x17
rem x14, x17, x17
c.subw x15, x15
slt x18, x17, x15
fli.d f19, 3.0
csrrs x19, fflags, x0
fsgnjx.d f19, f20, f18
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x8)
fminm.s f13, f18, f14
csrrs x18, fflags, x0
fminm.d f17, f13, f18
csrrs x18, fflags, x0
fence.i
fcvt.l.d x18, f20, dyn
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x14
fence.tso
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, -32
fdiv.d f20, f15, f13, rne
csrrs x16, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 11
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f20, f15, f15, f17, rup
csrrs x20, fflags, x0
fcvt.l.s x15, f19, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x17, mcause, 28
fsgnjx.s f20, f15, f13
csrrs x19, fflags, x0
fminm.s f19, f17, f15
csrrs x16, fflags, x0
andi x20, x20, -2003
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x18, x20
li x9, 2415919043
ld x16, 6(x9)
remw x13, x18, x19
li x10, 2415919042
fsd f18, 13(x10)
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x14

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