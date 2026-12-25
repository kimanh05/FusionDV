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
li x13, 0x7be7e8dacda868f6
li x14, 0x93aec7c75def9670
li x15, 0x660386193ef120d7
li x16, 0x9df3194a3b2bb9bd
li x17, 0x68de8b4a5c5f9140
li x18, 0x1a1e0c71bd4b6393
li x19, 0x78c0d7c221194b55
li x20, 0xb47993dda504b4d0
li x8, 0x6d57782ebf2eb05a
fmv.d.x f13, x8
li x8, 0xe3448020b141b0e6
fmv.d.x f14, x8
li x8, 0x5a1e1d67feda3b9a
fmv.d.x f15, x8
li x8, 0xd16cc750c4b2ca1
fmv.d.x f16, x8
li x8, 0x4dcd28c95bd10152
fmv.d.x f17, x8
li x8, 0xa5ac085791b5b30a
fmv.d.x f18, x8
li x8, 0x2d795ed43e91528f
fmv.d.x f19, x8
li x8, 0xa607f3984f0f36ee
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1be22588afe5f85e
sd x10, 0(x9)
li x10, 0x370847a5236974d
sd x10, 8(x9)
li x10, 0x91461516f209a0b1
sd x10, 16(x9)
li x10, 0x2644c4962466fb4a
sd x10, 24(x9)
li x10, 0x80423e97e0de6db
sd x10, 32(x9)
li x10, 0xb1f763f1413004a8
sd x10, 40(x9)
li x10, 0xdaebebcf45443225
sd x10, 48(x9)
li x10, 0x301cf540c584ec45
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
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x13, 28
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
fsub.s f18, f13, f17, rne
csrrs x15, fflags, x0
srliw x17, x20, 8
li x9, 2415919068
sd x18, 16(x9)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8418132855846943790 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4409849388959579617 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919051
lbu x16, 1(x9)
srl x18, x20, x20
fcvt.s.d f18, f14, rmm
csrrs x15, fflags, x0
feq.s x13, f15, f13
csrrs x17, fflags, x0
c.add x13, x19
fmv.x.d x15, f19
csrrs x17, fflags, x0
c.nop
fcvt.wu.d x20, f13, rup
csrrs x14, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fleq.s x16, f17, f13
csrrs x16, fflags, x0
fence.i
c.addw x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.lui x19, 0x14
fmsub.d f17, f18, f20, f14, rup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 16(sp)
c.slli x14, 52
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2522888436 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4012553410 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x14, x17, x17
li x17, 1180866618986260979
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrw x18, time, x17
fmul.d f18, f13, f18, dyn
csrrs x19, fflags, x0
fmaxm.s f18, f15, f13
csrrs x13, fflags, x0
fli.s f16, 16.0
csrrs x14, fflags, x0
fence.i
fdiv.d f16, f19, f13, dyn
csrrs x15, fflags, x0
fminm.d f16, f17, f17
csrrs x16, fflags, x0
fence.i
fcvt.lu.d x18, f14, rne
csrrs x18, fflags, x0
csrrci x15, fflags, 15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919043
flw f18, 0(x12)
csrrs x16, fflags, x0
mulh x20, x14, x13
fnmadd.s f20, f14, f17, f17, dyn
csrrs x18, fflags, x0
mulh x13, x18, x15
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x16, x14
c.li x15, -5
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x16
fmaxm.d f17, f20, f18
csrrs x16, fflags, x0
li x8, 2415919041
c.lw x15, 16(x8)
fmaxm.d f14, f16, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f19, f13, f15, f16, rne
csrrs x20, fflags, x0
fcvt.lu.s x13, f17, dyn
csrrs x17, fflags, x0
feq.s x13, f20, f13
csrrs x20, fflags, x0
divuw x13, x18, x20
sll x15, x17, x13
fmul.s f19, f20, f19, rdn
csrrs x16, fflags, x0
fround.s f14, f17, rup
csrrs x14, fflags, x0
addi x14, x19, 1906
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 8(x10)
csrrs x17, fflags, x0
div x18, x18, x15
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rtz
csrrs x20, fflags, x0
li x2, 2415919046
c.sdsp x19, 0(sp)
fltq.d x20, f13, f18
csrrs x19, fflags, x0
li x9, 2415919054
ld x16, 15(x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x13, x20, 28
c.addiw x18, 21
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 2(x12)
csrrs x20, fflags, x0
sraiw x19, x17, 24
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 60
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x17, x15
fcvt.d.wu f14, x19
csrrs x16, fflags, x0
flt.d x20, f15, f14
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, dyn
csrrs x19, fflags, x0
c.ebreak
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rdn
csrrs x18, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 1(x9)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 9(x8)
fmsub.d f18, f13, f17, f18, rne
csrrs x19, fflags, x0
c.li x16, 26
fence.i
mulhu x17, x18, x19
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x13
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner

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