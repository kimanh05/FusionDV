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
li x13, 0xf90d58c328bb0c9f
li x14, 0xa7f78a2060e4f9cd
li x15, 0x36105ce72c4bbe8a
li x16, 0x9182b10ad39d07dc
li x17, 0x17a7e5a5ace984ac
li x18, 0xf2c4730a14fcc2b2
li x19, 0x54857143537c9d8f
li x20, 0x390ee21237685d49
li x8, 0x567aa21d495945a
fmv.d.x f13, x8
li x8, 0xc337368a012559d8
fmv.d.x f14, x8
li x8, 0x9f5c2ddda22360a0
fmv.d.x f15, x8
li x8, 0xac27ddfb7c809082
fmv.d.x f16, x8
li x8, 0xb83aa48105e6495b
fmv.d.x f17, x8
li x8, 0x9c122baddf7856e4
fmv.d.x f18, x8
li x8, 0x12235981eb304300
fmv.d.x f19, x8
li x8, 0x97d60f9bb7a822db
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x840d44b1f5dde443
sd x10, 0(x9)
li x10, 0xaf1b5cd7a2d6c23b
sd x10, 8(x9)
li x10, 0x2ad8f31daaa8d778
sd x10, 16(x9)
li x10, 0x8eaf6700991597d5
sd x10, 24(x9)
li x10, 0x36c31c1c1632f2f1
sd x10, 32(x9)
li x10, 0xef11464fb82e9180
sd x10, 40(x9)
li x10, 0xf71ff0b1fc7c851b
sd x10, 48(x9)
li x10, 0xff08f42ea8223d80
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
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x17
fadd.d f13, f18, f19, rne
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x18, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 55
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f15, f13, f19, f17, rmm
csrrs x17, fflags, x0
fmul.s f13, f13, f16, rmm
csrrs x17, fflags, x0
slli x18, x17, 37
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, dyn
csrrs x14, fflags, x0
c.lui x13, 0xfffe7
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rne
csrrs x18, fflags, x0
srlw x20, x13, x17
fmin.d f20, f18, f17
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x11, 2415919042
sd x17, 13(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x13, 91
li x11, 2415919048
sw x19, 1(x11)
fcvt.lu.s x17, f18, rne
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x17, fflags, x0
fence.i
fmax.s f17, f20, f18
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, -23
sltiu x13, x15, -1968
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1189416055730789058 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
fsgnjx.d f19, f13, f19
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919047
fld f13, 13(x10)
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 26
c.addi16sp sp, 16
li x11, 2415919039
lb x15, 6(x11)
sra x18, x19, x14
mulhu x13, x13, x17
fnmadd.d f20, f16, f19, f19, rtz
csrrs x18, fflags, x0
addiw x14, x18, -1606
li x10, 2415919037
flw f17, 9(x10)
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x16, x18, 38
mul x13, x16, x13
li x12, 2415919062
ld x20, 10(x12)
c.ebreak
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x18, x17
c.srli x13, 61
c.or x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4131680868700656329 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3281832684390203605 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
andi x16, x19, -1681
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x17, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x13, fcsr, 26
fminm.s f18, f14, f15
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f20, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.w.x f14, x16
csrrs x20, fflags, x0
sraiw x14, x18, 23
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x13
remw x15, x15, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x14, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x18, x16, x20
c.add x20, x15
fmsub.s f17, f13, f17, f15, rdn
csrrs x15, fflags, x0
fence.i
fli.d f14, nan
csrrs x20, fflags, x0
fence.i
li x16, 4533007503211485023
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrs x19, instret, x16
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mulhsu x14, x15, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x18, mcause, 5
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
fence.i
csrrwi x20, mtval, 0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 57
fence.i
fli.d f16, 0.875
csrrs x14, fflags, x0
c.addw x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup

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