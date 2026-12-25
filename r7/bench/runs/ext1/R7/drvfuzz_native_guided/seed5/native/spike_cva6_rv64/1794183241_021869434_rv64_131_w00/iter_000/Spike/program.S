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
li x13, 0x952eb78015bf1f39
li x14, 0x73a8d3d0ffb4d919
li x15, 0x78a99be07ed82602
li x16, 0x77e3ee449e917ad4
li x17, 0x5452b46298b51854
li x18, 0x636944377db6ef3a
li x19, 0xc546a95d9406d277
li x20, 0x90080947cff4f33b
li x8, 0xaa3c8a59fc8b96c
fmv.d.x f13, x8
li x8, 0x4a69baffa9d4e6c
fmv.d.x f14, x8
li x8, 0x9bb23955c2f4dd1c
fmv.d.x f15, x8
li x8, 0x3997f3c3657c7ee3
fmv.d.x f16, x8
li x8, 0x40e257ca74094f5f
fmv.d.x f17, x8
li x8, 0x2d12354916e36cdc
fmv.d.x f18, x8
li x8, 0x4d82a288e7eb961f
fmv.d.x f19, x8
li x8, 0x7a3942cb72ced08b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf5fd78fba66ff7b0
sd x10, 0(x9)
li x10, 0x7fd261e620e37c63
sd x10, 8(x9)
li x10, 0x5a704f026431b696
sd x10, 16(x9)
li x10, 0xd2bae686c54ef0c4
sd x10, 24(x9)
li x10, 0x585b3db863445d26
sd x10, 32(x9)
li x10, 0xec9deb17b6da62cb
sd x10, 40(x9)
li x10, 0x17867f3ccd996782
sd x10, 48(x9)
li x10, 0x6c69ca4d9fbdf3ca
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
feq.s x20, f15, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, dyn
csrrs x20, fflags, x0
fmin.d f14, f17, f17
csrrs x16, fflags, x0
c.mv x14, x13
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x19, x20
li x2, 2415919071
c.sdsp x14, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x17, f18, f18
csrrs x14, fflags, x0
li x2, 2415919038
c.sdsp x15, 0(sp)
fnmadd.s f16, f20, f16, f17, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
sllw x20, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x17, fflags, x0
fcvt.l.d x13, f15, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 7048086783905022716 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.d f14, f16, f18
csrrs x14, fflags, x0
li x10, 2415919044
sw x15, 2(x10)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x13, x17
fence.i
sraw x18, x18, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x17
fmax.d f16, f16, f14
csrrs x17, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 13(x8)
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x16
fltq.s x20, f18, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 6
c.lui x17, 0xfffeb
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
csrrci x14, dcsr, 31
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 13(x9)
csrrs x18, fflags, x0
fence.i
fence.tso
fence.i
fli.s f15, 0x1.0p-8
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f19, f20, f18
csrrs x18, fflags, x0
fleq.d x16, f14, f15
csrrs x18, fflags, x0
fence.i
c.srli x15, 57
li x14, -9223372036854775807
csrrw x14, mcause, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x15, x13, x18
divu x13, x14, x19
li x8, 2415919057
ld x18, 5(x8)
fsgnjx.s f20, f16, f19
csrrs x16, fflags, x0
li x19, 2
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrw x18, frm, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.nop
fence.i
fmv.w.x f15, x15
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 9
fence.i
li x12, 2415919064
c.sd x15, 0(x12)
fence.i
fence.i
fminm.d f18, f14, f14
csrrs x15, fflags, x0
li x12, 2415919054
lw x19, 2(x12)
c.slli x17, 19
divu x13, x14, x17
lui x14, 376832
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, rdn
csrrs x15, fflags, x0
fcvt.s.d f14, f20, dyn
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 49
fltq.d x19, f17, f15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x14, x18, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 14
li x17, 7599931149967515752
csrrs x14, dpc, x17
fcvt.s.lu f15, x14, rup
csrrs x18, fflags, x0
fmsub.d f13, f19, f19, f14, rtz
csrrs x15, fflags, x0
li x11, 2415919066
c.lw x13, 12(x11)
feq.d x15, f19, f19
csrrs x20, fflags, x0
c.and x13, x15
addiw x16, x19, -188
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x17, x20
li x14, 1
csrrw x20, frm, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3039784504 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 539846912 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x14
csrrwi x15, dpc, 18
fcvt.s.d f14, f20, rmm
csrrs x19, fflags, x0
fence.i
c.li x18, -30
fleq.s x17, f16, f14
csrrs x16, fflags, x0
div x19, x13, x15
c.mv x17, x15
rem x18, x15, x16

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