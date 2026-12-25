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
li x13, 0xab4a8ddabef091be
li x14, 0x1b9d4d60fab25644
li x15, 0xb2861862abb3ab4
li x16, 0x5ccd2ddd0373d7de
li x17, 0xe3b0c6cd898a2297
li x18, 0x64827ea401d2b195
li x19, 0x21b292f535483d84
li x20, 0xa3c7accb07666578
li x8, 0xb20f1fe0f9cad6ab
fmv.d.x f13, x8
li x8, 0x443eec341ae0ed3
fmv.d.x f14, x8
li x8, 0xf13f5c93241104e2
fmv.d.x f15, x8
li x8, 0x97a71636c9e4265c
fmv.d.x f16, x8
li x8, 0x649e48852e3cb9f3
fmv.d.x f17, x8
li x8, 0xd591e8a1234f2b4a
fmv.d.x f18, x8
li x8, 0x75e4eb50d2d8f279
fmv.d.x f19, x8
li x8, 0x5e26db91b52b9295
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x727ab0070374538b
sd x10, 0(x9)
li x10, 0xd62590a2eefc3350
sd x10, 8(x9)
li x10, 0x19e8cda4c5dd7c7
sd x10, 16(x9)
li x10, 0x54f1ffa3b2760331
sd x10, 24(x9)
li x10, 0x7426b480832be8e6
sd x10, 32(x9)
li x10, 0xfa61be32579ef60b
sd x10, 40(x9)
li x10, 0x992790dd928effd4
sd x10, 48(x9)
li x10, 0x6d51139ce4316cd8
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
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x14, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, 1
fence.i
li x9, 2415919068
c.sw x15, 0(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x18, x17
slti x13, x18, -34
fcvt.w.s x19, f15, rup
csrrs x19, fflags, x0
fsqrt.s f15, f16, dyn
csrrs x15, fflags, x0
fence w, w
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, -27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f16, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, rup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x19, x13
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x16, fflags, x0
li x9, 2415919068
lb x14, 15(x9)
rem x13, x13, x17
fence.i
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 58
csrrs x14, fcsr, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x15, x14, x18
li x12, 2415919038
sh x19, 13(x12)
li x8, 2415919034
flw f19, 0(x8)
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 14(x8)
c.ebreak
li x9, 2415919046
lwu x18, 14(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x13, fflags, x0
fence.i
remu x15, x20, x15
csrrci x20, dpc, 17
fdiv.d f17, f15, f17, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.d x20, f18, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x15, x13
sraw x20, x14, x16
addi x14, x19, 1618
fadd.d f17, f13, f15, dyn
csrrs x17, fflags, x0
feq.d x17, f19, f16
csrrs x17, fflags, x0
fcvt.s.w f18, x20, rmm
csrrs x13, fflags, x0
fmsub.s f19, f18, f16, f20, rne
csrrs x20, fflags, x0
fli.s f18, 2.0
csrrs x20, fflags, x0
addw x20, x17, x19
c.add x16, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1871993757 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 577392781 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919069
fsw f14, 3(x9)
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 3(x12)
li x2, 2415919070
c.lwsp x14, 0(sp)
fsgnj.d f14, f18, f18
csrrs x14, fflags, x0
li x13, 2
csrrs x14, frm, x13
c.lui x14, 0x3
divu x15, x17, x13
li x19, 1
csrrc x15, mcause, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x16, 58
fleq.d x13, f18, f13
csrrs x16, fflags, x0
fmsub.d f16, f16, f16, f15, rtz
csrrs x16, fflags, x0
fmv.d.x f17, x14
csrrs x13, fflags, x0
fence.i
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 6(x9)
csrrs x16, fflags, x0
sraiw x20, x13, 9
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, rdn
csrrs x13, fflags, x0
fmin.s f14, f20, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.d f13, f13, f17, f13, dyn
csrrs x18, fflags, x0
fcvt.d.s f15, f15
csrrs x17, fflags, x0
fmaxm.s f13, f20, f14
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f14, f20, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x15, x20, x18
fle.d x13, f16, f18
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x18, x17
divw x19, x17, x18
fleq.d x14, f17, f19
csrrs x19, fflags, x0
divw x16, x14, x16
c.li x20, -2
fence.i
fnmsub.s f19, f15, f20, f20, rup
csrrs x17, fflags, x0
c.ebreak
fence.i
mulh x13, x19, x18
srai x14, x16, 34
csrrci x18, fflags, 22
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 753498597 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2420978850 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x14, x18
fmaxm.d f15, f13, f15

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