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
li x13, 0xc06daeba12939b37
li x14, 0x62194633c2528d68
li x15, 0x8095ae9b9e65bc9d
li x16, 0x52518f2f3c2e6f58
li x17, 0x2763e703e80670e8
li x18, 0x112b1563d3f80062
li x19, 0x2b07f544d042b3e9
li x20, 0x6d3e482f366016d9
li x8, 0x52934e9e9bb751bb
fmv.d.x f13, x8
li x8, 0xe28a2a01f30eec4
fmv.d.x f14, x8
li x8, 0x71f962260c6c9b05
fmv.d.x f15, x8
li x8, 0xf74c31195908882
fmv.d.x f16, x8
li x8, 0x6877e081d5bf897b
fmv.d.x f17, x8
li x8, 0x279592be14664627
fmv.d.x f18, x8
li x8, 0x2e6359cfcc95f522
fmv.d.x f19, x8
li x8, 0x6e3ec30f31460fcb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7492787ae39e6c9
sd x10, 0(x9)
li x10, 0x4a9481b1100e3048
sd x10, 8(x9)
li x10, 0x35b6d5fc2bbf075c
sd x10, 16(x9)
li x10, 0x91f2834874662259
sd x10, 24(x9)
li x10, 0x79fa4d020bda7593
sd x10, 32(x9)
li x10, 0x1927af16277022d3
sd x10, 40(x9)
li x10, 0x4f900206869b27f3
sd x10, 48(x9)
li x10, 0x548995da8116e35f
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
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x14, x17, -1323
fround.s f15, f15, rup
csrrs x16, fflags, x0
li x10, 2415919048
fsw f17, 13(x10)
csrrs x16, fflags, x0
add x16, x17, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
or x20, x17, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.d.x f14, x19
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x16, -1407
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x18
srai x18, x17, 21
feq.d x17, f18, f18
csrrs x16, fflags, x0
c.addw x14, x13
fsgnjx.d f14, f16, f17
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x14, cycle, 23
li x11, 2415919051
lw x16, 13(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x13
slti x19, x13, -679
ori x16, x15, -1637
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f17, f17, f15, f17, rne
csrrs x20, fflags, x0
fsgnjx.s f16, f14, f14
csrrs x19, fflags, x0
remuw x15, x20, x20
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x15, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f13, f14, f18
csrrs x16, fflags, x0
mulh x17, x18, x13
c.mv x14, x14
rem x17, x16, x18
c.and x13, x13
fcvtmod.w.d x17, f18, rtz
csrrs x18, fflags, x0
fence.i
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f18, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
fdiv.s f13, f18, f16, rne
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 1
fleq.s x13, f18, f15
csrrs x14, fflags, x0
c.addw x14, x15
csrrsi x20, mcause, 13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919038
fsd f19, 4(x12)
csrrs x14, fflags, x0
csrrwi x14, mscratch, 25
mulhu x18, x20, x14
fsqrt.d f18, f19, rup
csrrs x15, fflags, x0
divu x14, x17, x20
lui x17, 323584
fmaxm.d f20, f19, f20
csrrs x16, fflags, x0
li x2, 2415919050
c.lwsp x13, 12(sp)
fence.i
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 3(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x19, x20
feq.d x20, f20, f13
csrrs x14, fflags, x0
fmv.d.x f16, x19
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x18, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 7
flt.d x15, f13, f20
csrrs x18, fflags, x0
c.slli x14, 62
li x2, 2415919061
c.swsp x20, 16(sp)
fcvt.l.s x19, f16, rdn
csrrs x17, fflags, x0
lui x13, 221184
fdiv.d f13, f16, f15, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
xori x20, x15, -1829
li x8, 2415919043
sh x20, 8(x8)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 31
remuw x19, x14, x19
c.ebreak
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f15, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x15, f17, f15
csrrs x18, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x16, 29
li x9, 2415919060
lb x14, 16(x9)
c.andi x13, 15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fli.s f18, 8.0
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup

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