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
li x13, 0x5c2335a0a7da4fc4
li x14, 0xbf1f2975f6138f10
li x15, 0x59aa613a489132f2
li x16, 0x84acf808df22db3e
li x17, 0x3f80e6f6e71b179d
li x18, 0x29ea2de54358a14f
li x19, 0xd5dd48fdacb57164
li x20, 0xd0f01dc659031d8d
li x8, 0xa5fcb1774d75466
fmv.d.x f13, x8
li x8, 0x2ac02fce0809ce17
fmv.d.x f14, x8
li x8, 0x3434f9c05c72300f
fmv.d.x f15, x8
li x8, 0x2af95198ddce7208
fmv.d.x f16, x8
li x8, 0xf909fde15d7d89f
fmv.d.x f17, x8
li x8, 0xd734f7bf8eb15e4d
fmv.d.x f18, x8
li x8, 0x3f480f21ab319cf
fmv.d.x f19, x8
li x8, 0x870a2eda32a97578
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x50ed776d24dcb698
sd x10, 0(x9)
li x10, 0x819a91306b189d6e
sd x10, 8(x9)
li x10, 0xb8e54d85cbd39782
sd x10, 16(x9)
li x10, 0xa0f1c5525f209bd3
sd x10, 24(x9)
li x10, 0x39a51c4fe135f9c2
sd x10, 32(x9)
li x10, 0xc32eb76c9dc97523
sd x10, 40(x9)
li x10, 0x60297b5d08fdf3a
sd x10, 48(x9)
li x10, 0xf3d158a33925d5a9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsgnjn.s f15, f20, f20
csrrs x20, fflags, x0
c.srli x13, 36
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.lu f16, x17, rup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 59
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
fcvt.d.lu f18, x19, rdn
csrrs x17, fflags, x0
fmin.d f14, f14, f20
csrrs x14, fflags, x0
csrrci x13, dscratch0, 11
fmadd.s f13, f18, f13, f14, rmm
csrrs x17, fflags, x0
fminm.d f16, f19, f16
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x13
li x11, 2415919059
fld f17, 3(x11)
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x13, 917
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x16, 1191
remw x14, x13, x13
fmax.d f15, f18, f17
csrrs x14, fflags, x0
mul x19, x18, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, rup
csrrs x15, fflags, x0
fcvt.s.w f14, x14, rtz
csrrs x20, fflags, x0
li x11, 2415919047
lbu x20, 2(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x14, x17
fcvt.lu.s x13, f18, rtz
csrrs x20, fflags, x0
li x11, 2415919036
lh x16, 11(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.ebreak
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x17
mulhu x14, x16, x13
lui x19, 344064
fcvt.s.wu f16, x17, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x15
addiw x16, x15, 129
fsub.s f13, f15, f14, dyn
csrrs x14, fflags, x0
remw x13, x13, x14
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 10(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x14, 53
fsgnjx.d f20, f19, f19
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x15, f18, f19
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fnmsub.s f20, f19, f19, f13, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fsgnj.d f17, f16, f14
csrrs x13, fflags, x0
csrrwi x14, mscratch, 25
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 39
fround.s f17, f18, rdn
csrrs x17, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 0(x8)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f17, f13, f15, dyn
csrrs x19, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x13
fmaxm.s f20, f14, f20
csrrs x14, fflags, x0
fsgnjn.s f20, f17, f16
csrrs x20, fflags, x0
fminm.s f19, f16, f20
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x17, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
srai x17, x17, 63
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
c.addiw x20, -3
fcvtmod.w.d x17, f15, rtz
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x19
fcvt.s.l f14, x20, rup
csrrs x20, fflags, x0
div x18, x17, x18
fence.i
li x10, 2415919041
c.lw x13, 8(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f18, f20, f18, rtz
csrrs x20, fflags, x0
flt.d x18, f18, f14
csrrs x17, fflags, x0
c.nop
c.li x13, 4
fence.i
froundnx.s f18, f18, rup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x18, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -6991857556895194226 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f14, f15, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence irw, iw
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x18
fence.i
fence.i
c.slli x16, 10
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x17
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