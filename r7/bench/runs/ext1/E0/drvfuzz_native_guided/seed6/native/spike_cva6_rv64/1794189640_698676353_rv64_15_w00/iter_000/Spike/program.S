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
li x13, 0x6d14c024f531d9d8
li x14, 0x734311f9c9910556
li x15, 0x61c246cc0a2493da
li x16, 0x456e402c57969a3a
li x17, 0x6ad0c30516de7c38
li x18, 0xac1a931ed863afdf
li x19, 0xc07d48c721a3e8d5
li x20, 0xbcab0d7e2d5c8505
li x8, 0x8daa51bfa34e6579
fmv.d.x f13, x8
li x8, 0xae85873a45154513
fmv.d.x f14, x8
li x8, 0x160a2e370dc08632
fmv.d.x f15, x8
li x8, 0x469c92d092ba68e8
fmv.d.x f16, x8
li x8, 0xdbd8392d3fa7792f
fmv.d.x f17, x8
li x8, 0xea5280582637bf54
fmv.d.x f18, x8
li x8, 0x2dade729e1e77a6a
fmv.d.x f19, x8
li x8, 0xcb5f3749929c536e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf5b19741747d997b
sd x10, 0(x9)
li x10, 0x7e4ce6bf3fd5531e
sd x10, 8(x9)
li x10, 0xec462fcbb55ece99
sd x10, 16(x9)
li x10, 0xa9bfca464bd0b5d4
sd x10, 24(x9)
li x10, 0x27c4d75cc5e16d8a
sd x10, 32(x9)
li x10, 0x4e1fdabe970af971
sd x10, 40(x9)
li x10, 0x3b8c140a0ffc8c92
sd x10, 48(x9)
li x10, 0xfbdedf9b714c78a1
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
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
sub x15, x15, x19
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 15(x11)
fmv.d.x f16, x15
csrrs x19, fflags, x0
fcvt.wu.s x20, f17, dyn
csrrs x13, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 24
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rne
csrrs x17, fflags, x0
c.slli x20, 39
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.andi x14, -21
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 6(x8)
fnmsub.s f13, f20, f15, f18, dyn
csrrs x16, fflags, x0
li x10, 2415919048
c.ld x13, 16(x10)
addw x17, x15, x16
flt.d x15, f19, f14
csrrs x13, fflags, x0
li x2, 2415919043
c.swsp x20, 16(sp)
sra x13, x14, x15
fminm.s f16, f14, f16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x14, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, dyn
csrrs x18, fflags, x0
c.or x13, x15
fcvt.l.d x19, f15, rne
csrrs x13, fflags, x0
c.subw x15, x14
div x13, x19, x19
c.mv x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srai x13, 3
fle.d x19, f20, f20
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x16
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x20, f18, dyn
csrrs x18, fflags, x0
fence.i
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 2(x11)
fnmadd.s f17, f18, f19, f14, rdn
csrrs x14, fflags, x0
sraw x17, x17, x13
fsqrt.s f19, f20, rdn
csrrs x16, fflags, x0
flt.s x17, f13, f13
csrrs x17, fflags, x0
fli.d f20, 128.0
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 18
fence.i
fminm.s f19, f16, f19
csrrs x17, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x13, fflags, x0
c.add x18, x19
fence.i
fence.i
fence.i
li x2, 2415919059
c.ldsp x15, 16(sp)
fcvt.s.l f15, x17, dyn
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x13, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rdn
csrrs x18, fflags, x0
div x16, x16, x20
fcvt.d.lu f20, x18, rtz
csrrs x14, fflags, x0
li x16, 1
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x16, frm, x16
fence.i
remuw x14, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x20, x13
mulhu x17, x16, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x15
li x9, 2415919047
sd x16, 1(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fleq.d x14, f17, f17
csrrs x13, fflags, x0
fltq.d x13, f20, f17
csrrs x17, fflags, x0
fdiv.s f19, f19, f13, dyn
csrrs x13, fflags, x0
mulhu x13, x13, x14
c.ebreak
fsqrt.s f20, f20, rmm
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x20
fmv.x.w x20, f14
csrrs x16, fflags, x0
fli.d f15, 1.25
csrrs x16, fflags, x0
fcvt.l.s x19, f15, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 11(x10)
mulhsu x17, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1195620248 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x20, x18, x18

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