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
li x13, 0x1886a47444554f5d
li x14, 0x8ba6342c0f57a8b0
li x15, 0xb8526d8ccf1f86a
li x16, 0x289f456890ec7c6a
li x17, 0x476972ed83b5623e
li x18, 0xc8d09e61c3b0a37e
li x19, 0x7c966c2c82d068f5
li x20, 0xff89fb0ca7c38269
li x8, 0xea0d4048b6fcc6e8
fmv.d.x f13, x8
li x8, 0xd649a3cce22486fc
fmv.d.x f14, x8
li x8, 0xb0a5656d64382199
fmv.d.x f15, x8
li x8, 0xd0543d1e29737e0b
fmv.d.x f16, x8
li x8, 0x95aa2d5733d1569d
fmv.d.x f17, x8
li x8, 0x255b007ee708bfa6
fmv.d.x f18, x8
li x8, 0x470f129143d74b09
fmv.d.x f19, x8
li x8, 0xc7f08946bc5ee296
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9fdbb65197b14651
sd x10, 0(x9)
li x10, 0xca93e7f2fa44f5cc
sd x10, 8(x9)
li x10, 0xff2bcfec86c1a183
sd x10, 16(x9)
li x10, 0xe1a2d4d4090152c2
sd x10, 24(x9)
li x10, 0x40b78d28229a126b
sd x10, 32(x9)
li x10, 0xf45a9a0186b9a911
sd x10, 40(x9)
li x10, 0xa73af8078f3848f7
sd x10, 48(x9)
li x10, 0x7a2c685fdcea12dd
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
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
mulhsu x20, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
sub x20, x18, x15
subw x15, x15, x20
fnmadd.s f17, f18, f19, f13, rup
csrrs x19, fflags, x0
fcvtmod.w.d x15, f16, rtz
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 0(x11)
fcvt.d.wu f18, x17
csrrs x13, fflags, x0
div x19, x17, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
fmin.d f17, f17, f14
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.d f13, f14, f16
csrrs x17, fflags, x0
mulhu x14, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, dyn
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x15, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f14, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmul.s f19, f19, f18, rne
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fcvt.s.wu f20, x20, rne
csrrs x18, fflags, x0
li x9, 2415919064
ld x19, 7(x9)
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fmul.s f18, f14, f17, rup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fleq.s x17, f15, f13
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x15, x19, -1991
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x20, x17, x16
c.mv x19, x13
c.or x13, x14
fmadd.d f15, f13, f17, f16, dyn
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, -26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 27
li x12, 2415919037
sh x17, 3(x12)
fcvt.d.s f16, f19
csrrs x20, fflags, x0
csrrsi x18, instret, 9
fmax.s f17, f16, f15
csrrs x15, fflags, x0
fcvt.wu.s x18, f15, rup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x13, x19, 39
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fence.i
fcvtmod.w.d x14, f16, rtz
csrrs x18, fflags, x0
c.or x14, x14
li x12, 2415919062
fsd f17, 4(x12)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f15, f19, f16, f14, rup
csrrs x14, fflags, x0
c.lui x19, 0xe
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x19, 626322551204092329
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x20, cycle, x19
fcvt.l.s x18, f20, dyn
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x20, x15, 0
mulhu x16, x13, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x20, 1289
fence r, iow
fence.i
fnmadd.s f15, f16, f17, f14, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x14, x15
fcvt.s.w f17, x14, rup
csrrs x13, fflags, x0
csrrci x17, mtval2, 15
fence.i
remuw x20, x16, x19
rem x16, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x19
li x12, 2415919059
fsd f20, 9(x12)
csrrs x13, fflags, x0
fmin.s f14, f17, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f15, dyn # Post data-sensitive cleanup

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