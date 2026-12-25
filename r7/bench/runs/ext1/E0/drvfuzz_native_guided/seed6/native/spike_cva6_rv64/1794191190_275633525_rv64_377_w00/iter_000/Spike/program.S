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
li x13, 0x98ddbb8fac7fd2ee
li x14, 0x447552b6cbe982e3
li x15, 0x3f4f614b226b2b28
li x16, 0xe00bd9d75e6f031a
li x17, 0xabe9e55436567d43
li x18, 0xdda483c8d79f685e
li x19, 0xd473d809d468e450
li x20, 0xb988c1adbd0305a1
li x8, 0xbcae50650d0e7cfd
fmv.d.x f13, x8
li x8, 0x9ea3aa11d7800552
fmv.d.x f14, x8
li x8, 0x8d66a641312c55a1
fmv.d.x f15, x8
li x8, 0xcad39c6a338a725e
fmv.d.x f16, x8
li x8, 0xa0a436acb8fa8a3e
fmv.d.x f17, x8
li x8, 0x7c1b9c27755b75df
fmv.d.x f18, x8
li x8, 0xa4bba55e787344f5
fmv.d.x f19, x8
li x8, 0xa99dcd7bbbbee6e8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xaf862d173b5131f1
sd x10, 0(x9)
li x10, 0xf3d4e5a7a3c00c04
sd x10, 8(x9)
li x10, 0x44591520a7dca0b4
sd x10, 16(x9)
li x10, 0xbb4edd6a958d1ce5
sd x10, 24(x9)
li x10, 0x1cbb2d4b3b8888bb
sd x10, 32(x9)
li x10, 0x8172ea3f0797bea1
sd x10, 40(x9)
li x10, 0xd1f2b115cbb70ccd
sd x10, 48(x9)
li x10, 0xc578a2012452343a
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
fsqrt.s f20, f20, dyn
csrrs x16, fflags, x0
c.mv x16, x20
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x13
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 10(x10)
csrrs x14, fflags, x0
fmaxm.s f17, f19, f18
csrrs x18, fflags, x0
fmax.s f16, f19, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x15, f17, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 25
fence.i
fence.i
c.slli x15, 52
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x17, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x17
sltu x18, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraiw x19, x20, 11
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x20
fence.i
li x11, 2415919060
fld f19, 9(x11)
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3925999980051616241 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -7643784223513583491 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x15, x16, 61
mulw x14, x16, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x20
fence.i
c.addw x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x18, f17, rmm
csrrs x17, fflags, x0
c.addi16sp sp, 16
fcvt.d.l f13, x16, rtz
csrrs x19, fflags, x0
addiw x19, x20, -1252
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
c.ebreak
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rmm
csrrs x15, fflags, x0
fcvt.lu.s x20, f20, rmm
csrrs x18, fflags, x0
mul x15, x16, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -5796025759553135975
csrrs x16, mscratch, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, dyn
csrrs x20, fflags, x0
fence.i
sltu x17, x16, x17
remw x13, x15, x20
srl x14, x18, x13
csrrwi x16, dscratch0, 16
csrrwi x16, dcsr, 0
li x11, 2415919051
c.ld x14, 8(x11)
lui x18, 917504
c.ebreak
fclass.d x14, f19
csrrs x15, fflags, x0
fence.i
c.addiw x14, -19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.wu f15, x20, dyn
csrrs x13, fflags, x0
fcvt.lu.s x20, f14, rup
csrrs x19, fflags, x0
divw x18, x14, x17
li x2, 2415919036
c.swsp x19, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fence.i
fcvt.l.d x14, f13, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f13, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x13, x13, x13
lui x19, 512000
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 8(x12)
fmax.d f15, f18, f17
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x15
mulh x15, x15, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
fcvt.l.s x17, f19, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x20, x17, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x13, x19, x20
fence io, or
c.lui x18, 0xfffec
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2312522887 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 835417312 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x19, x19, x14
csrrwi x15, dscratch0, 24
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, rdn
csrrs x20, fflags, x0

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