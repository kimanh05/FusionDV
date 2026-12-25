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
li x13, 0xb98f94a84554e6ee
li x14, 0xb556b4071558f202
li x15, 0x6fd6f9c59158d852
li x16, 0xa5e541c19ab025a9
li x17, 0xf85806dd55f2018b
li x18, 0xc8606e205a8c4fd3
li x19, 0x5adf1c2a63ca4187
li x20, 0x230e1bd1d216705a
li x8, 0x1bd72922b163bb2e
fmv.d.x f13, x8
li x8, 0xbddb959d5403f8cb
fmv.d.x f14, x8
li x8, 0xa4560dff3f980807
fmv.d.x f15, x8
li x8, 0x446b7a4f9a2c4609
fmv.d.x f16, x8
li x8, 0xc6ec72ac132f38a5
fmv.d.x f17, x8
li x8, 0x1517ac1534ef6cad
fmv.d.x f18, x8
li x8, 0xa83ba58bd16f8747
fmv.d.x f19, x8
li x8, 0x665c88b14541c9b1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4f6beff6e343ee74
sd x10, 0(x9)
li x10, 0xbeee24ff1be51cf1
sd x10, 8(x9)
li x10, 0x3e6bbe6e5537ecc5
sd x10, 16(x9)
li x10, 0x61794f79ce3b4291
sd x10, 24(x9)
li x10, 0x4c29f7c54b99b6a3
sd x10, 32(x9)
li x10, 0xcab4069cb5ff832f
sd x10, 40(x9)
li x10, 0x11c14860ab5e02eb
sd x10, 48(x9)
li x10, 0x84396b75102987a2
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
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrci x14, time, 24
fminm.s f19, f16, f19
csrrs x18, fflags, x0
fcvt.s.l f13, x13, dyn
csrrs x20, fflags, x0
fltq.s x16, f19, f16
csrrs x19, fflags, x0
fcvt.l.d x19, f15, dyn
csrrs x18, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x18, 1201
fence.i
fcvt.d.s f19, f19
csrrs x20, fflags, x0
fence.i
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x13
fence.i
fmv.x.w x19, f17
csrrs x14, fflags, x0
csrrsi x15, time, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
mul x18, x16, x13
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 7(x9)
fence.i
mulw x18, x15, x16
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x15, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
srli x16, x16, 33
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, -873
fmv.w.x f18, x16
csrrs x16, fflags, x0
rem x13, x19, x15
c.ebreak
fleq.s x15, f13, f15
csrrs x14, fflags, x0
fli.d f17, 1.5
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, rmm
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f19, f14, f14
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
or x18, x18, x16
mulw x15, x13, x16
fli.d f20, 2.5
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, -1861
li x8, 2415919071
fld f15, 1(x8)
csrrs x13, fflags, x0
remu x13, x14, x16
fence.i
fcvt.w.s x18, f19, rup
csrrs x13, fflags, x0
fence.i
li x10, 2415919056
fsd f19, 11(x10)
csrrs x19, fflags, x0
li x2, 2415919070
c.lwsp x14, 16(sp)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltiu x15, x15, -186
fround.d f17, f19, rdn
csrrs x18, fflags, x0
or x16, x19, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 21
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x13
csrrs x18, fflags, x0
c.li x17, 1
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
c.addi x15, 14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, 11
remw x14, x18, x20
fadd.s f17, f20, f16, rmm
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 6(x8)
csrrs x19, fflags, x0
fnmsub.s f13, f20, f18, f13, rne
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
fcvt.d.s f16, f16
csrrs x13, fflags, x0
c.xor x15, x13
addi x20, x17, 61
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f15, f19, f14
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x18, 600
csrrwi x15, mscratch, 28
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 7(x8)
sub x16, x15, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
remuw x14, x19, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
feq.s x17, f13, f14
csrrs x14, fflags, x0
fmv.x.d x20, f16
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x15
divuw x16, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x15, f13, rdn
csrrs x19, fflags, x0
c.sub x13, x13
c.nop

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