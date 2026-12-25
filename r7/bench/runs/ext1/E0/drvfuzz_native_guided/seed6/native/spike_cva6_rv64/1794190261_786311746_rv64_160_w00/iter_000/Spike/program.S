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
li x13, 0xb9e18ae7f2e275ac
li x14, 0xa734ff2e6bcc04f0
li x15, 0x8993746101bcd34e
li x16, 0xe9db2b9e15222b1a
li x17, 0x183a5c57caf6df04
li x18, 0xaadae2d4f7455567
li x19, 0xf69335f4aeea49f7
li x20, 0x8718856db2b3206d
li x8, 0x7658240bab6ada4c
fmv.d.x f13, x8
li x8, 0x10415c7e833bab3d
fmv.d.x f14, x8
li x8, 0x5215bcbf8eba82f0
fmv.d.x f15, x8
li x8, 0x805448dc63bd364b
fmv.d.x f16, x8
li x8, 0x348aa7c6a83ce18b
fmv.d.x f17, x8
li x8, 0x75ab61f46d0236ef
fmv.d.x f18, x8
li x8, 0xbbdee0eef3a9d364
fmv.d.x f19, x8
li x8, 0xb9d21985804f3d9f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2b9477fa69d5a64b
sd x10, 0(x9)
li x10, 0xcb179a399f5859d0
sd x10, 8(x9)
li x10, 0xf5b6ac7f9c1432c8
sd x10, 16(x9)
li x10, 0x2df7f399708832cb
sd x10, 24(x9)
li x10, 0x642b3a41802c2763
sd x10, 32(x9)
li x10, 0xe1a36a0a86d8d2ed
sd x10, 40(x9)
li x10, 0x84f8412b1c64159f
sd x10, 48(x9)
li x10, 0x9a3ff86bbcc26cef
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
fsgnjn.d f18, f18, f17
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x17
c.addi x13, 5
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x17
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 1(x10)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.d f20, f15, f19
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 6
fcvt.s.lu f20, x20, rmm
csrrs x16, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 7(x8)
fcvt.s.l f18, x19, rdn
csrrs x14, fflags, x0
c.xor x14, x14
fcvt.lu.s x19, f16, rdn
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 0(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f18, f18, f17
csrrs x18, fflags, x0
fmul.d f19, f13, f20, dyn
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
addi x15, x20, 444
flt.d x15, f20, f15
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x19
feq.s x20, f19, f20
csrrs x16, fflags, x0
li x9, 2415919036
c.sd x13, 16(x9)
csrrsi x13, fflags, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x13, x20, x19
remuw x13, x19, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x18, fflags, x0
fcvtmod.w.d x17, f20, rtz
csrrs x14, fflags, x0
fmv.x.w x20, f16
csrrs x14, fflags, x0
and x13, x13, x14
fence.i
fence.i
li x20, -9223372036854775777
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrw x14, mcause, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x19, f19, f18
csrrs x18, fflags, x0
fcvt.d.w f20, x13
csrrs x15, fflags, x0
li x9, 2415919070
sb x18, 13(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x14, x18
or x20, x16, x17
c.ebreak
fleq.d x19, f16, f13
csrrs x17, fflags, x0
fence.i
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 3(x9)
csrrs x19, fflags, x0
fcvt.s.l f16, x17, rup
csrrs x13, fflags, x0
c.subw x15, x15
fence.i
li x2, 2415919051
c.sdsp x19, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x19, -1042
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x20, -13
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x17
fcvt.d.w f17, x18
csrrs x14, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x20
li x10, 2415919037
c.sd x15, 8(x10)
srl x14, x16, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, -4
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x20, x18, 1683
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f16, f16, f19, dyn
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x18
fminm.s f17, f17, f16
csrrs x17, fflags, x0
remw x19, x15, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, rmm
csrrs x13, fflags, x0
fli.d f14, 32768.0
csrrs x17, fflags, x0
fmadd.s f16, f13, f18, f20, dyn
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand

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