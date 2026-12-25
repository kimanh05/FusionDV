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
li x13, 0x1903985b18dbc16c
li x14, 0xce14880b90db7b34
li x15, 0x2c504d9400d88ec3
li x16, 0x1986e81dab3f8c20
li x17, 0x523b2a91a3f7ef61
li x18, 0x2db3aeabfb403641
li x19, 0xa9fcc26be1f9ed63
li x20, 0x6571742eb3f12b3e
li x8, 0xd174ac79d65da7b6
fmv.d.x f13, x8
li x8, 0xeee868d6cf020fd0
fmv.d.x f14, x8
li x8, 0x916bd9d574bd7ebc
fmv.d.x f15, x8
li x8, 0xa2cc170c4ca5bceb
fmv.d.x f16, x8
li x8, 0x7fac80e62a04201d
fmv.d.x f17, x8
li x8, 0xaacce91029a7a909
fmv.d.x f18, x8
li x8, 0xd6b4bea0717e11cb
fmv.d.x f19, x8
li x8, 0xbff3f524533df186
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xac3ec0809183d078
sd x10, 0(x9)
li x10, 0xe9b7f20b696c5d19
sd x10, 8(x9)
li x10, 0x18ca19352c04598
sd x10, 16(x9)
li x10, 0x26a39f28789f057a
sd x10, 24(x9)
li x10, 0x84dcf6c1cbf538a9
sd x10, 32(x9)
li x10, 0x8976c94dde4b10dc
sd x10, 40(x9)
li x10, 0x8242983054fb510f
sd x10, 48(x9)
li x10, 0x865294f874ea53c2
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
feq.d x17, f17, f19
csrrs x17, fflags, x0
sraw x13, x16, x14
fence.i
mulw x15, x17, x13
fminm.d f16, f16, f20
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x14, 8
fnmadd.s f19, f19, f17, f20, rtz
csrrs x19, fflags, x0
froundnx.s f19, f19, rup
csrrs x16, fflags, x0
c.lui x16, 0x3
fmaxm.s f15, f15, f16
csrrs x13, fflags, x0
fsgnj.s f14, f18, f16
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
remw x19, x16, x19
li x12, 2415919034
lwu x15, 4(x12)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
fence.i
fsub.d f15, f16, f20, dyn
csrrs x16, fflags, x0
fmv.w.x f18, x13
csrrs x15, fflags, x0
fminm.d f19, f14, f15
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x16, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x20, 0xffff5
fminm.d f13, f18, f17
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, -3
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, dyn
csrrs x16, fflags, x0
sltiu x19, x19, -959
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x13
fcvt.d.lu f19, x14, rup
csrrs x14, fflags, x0
csrrci x19, dscratch1, 16
fminm.d f20, f13, f13
csrrs x16, fflags, x0
li x12, 2415919072
lhu x16, 3(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x16, x13
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f14, f15, f15, f19, rmm
csrrs x19, fflags, x0
fcvt.s.d f16, f14, dyn
csrrs x17, fflags, x0
c.addw x15, x13
fmv.d.x f15, x17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 7
flt.s x15, f13, f13
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x18, x15, x17
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x19, x19
fcvt.s.w f18, x13, dyn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
fmaxm.s f17, f16, f20
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
li x19, 1074298948
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, dcsr, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 31
fcvt.l.d x16, f16, rtz
csrrs x18, fflags, x0
rem x16, x18, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.andi x15, 13
li x9, 2415919034
sh x13, 7(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x19, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x16
fence.tso
li x9, 2415919046
c.lw x14, 8(x9)
subw x18, x19, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f16, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
fcvt.l.d x17, f15, dyn
csrrs x18, fflags, x0
fence.i
divu x14, x19, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4558830599522706594 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8758458563164384955 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x14, x18, x20
li x2, 2415919059
c.sdsp x15, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919042
lwu x18, 9(x12)
li x11, 2415919049
c.ld x13, 0(x11)
fmul.s f19, f19, f16, rdn
csrrs x19, fflags, x0
fence irw, ior
fence.i
ori x18, x16, 1309
li x9, 2415919043
flw f18, 15(x9)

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