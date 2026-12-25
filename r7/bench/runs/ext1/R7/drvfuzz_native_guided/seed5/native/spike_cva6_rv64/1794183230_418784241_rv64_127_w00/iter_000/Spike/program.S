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
li x13, 0x8fa229a025fba126
li x14, 0x3b56cbf72fd10018
li x15, 0xd963cb8001b67a59
li x16, 0x59ac96335aeb023f
li x17, 0xa4019a5cddbddc5
li x18, 0x35a5cc00424f6f6b
li x19, 0x16fc58f722b070bd
li x20, 0xe94a7ded793f9e03
li x8, 0x62e7223cd8540c6a
fmv.d.x f13, x8
li x8, 0x4b65898d95c58ba5
fmv.d.x f14, x8
li x8, 0xf77ae1ebde55aa68
fmv.d.x f15, x8
li x8, 0x9e576b582b170e95
fmv.d.x f16, x8
li x8, 0x65cfdcc840be1f66
fmv.d.x f17, x8
li x8, 0x6396a7809e50e70d
fmv.d.x f18, x8
li x8, 0x9b812e163f2e9845
fmv.d.x f19, x8
li x8, 0x47582ce0dcbf7199
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa90d59677b53377c
sd x10, 0(x9)
li x10, 0x19298a5f3fe9f3e5
sd x10, 8(x9)
li x10, 0xd2cc893fc7c9853c
sd x10, 16(x9)
li x10, 0xa723323d0d463f1b
sd x10, 24(x9)
li x10, 0x82486ebd36728938
sd x10, 32(x9)
li x10, 0x6c11f6cf3e1a614e
sd x10, 40(x9)
li x10, 0x3c24303bf0ce4667
sd x10, 48(x9)
li x10, 0x3312143dc52233c2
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
fclass.d x13, f20
csrrs x20, fflags, x0
fround.s f20, f19, dyn
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rtz
csrrs x15, fflags, x0
c.lui x14, 0x7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x15, fflags, x0
fmaxm.s f15, f20, f17
csrrs x15, fflags, x0
remuw x14, x18, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 15
mulhsu x17, x15, x16
li x20, -7636594237392167774
csrrw x14, mscratch, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
fence.i
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x14, x15
c.mv x19, x13
fmadd.d f18, f17, f18, f19, rmm
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 8(x11)
fmin.s f20, f14, f14
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x16, x13
c.lui x16, 0x1d
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919041
c.ld x13, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x14, f14, f18
csrrs x15, fflags, x0
fround.s f19, f14, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x14, 44
fmadd.d f17, f20, f16, f15, rup
csrrs x17, fflags, x0
fence.i
fence.i
feq.d x15, f18, f14
csrrs x19, fflags, x0
divuw x16, x19, x16
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, dyn
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x20, x19
fmadd.d f16, f20, f16, f16, rmm
csrrs x13, fflags, x0
fminm.s f19, f18, f14
csrrs x14, fflags, x0
c.li x19, -9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x20
c.li x18, -19
fltq.d x16, f14, f15
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 16(x10)
csrrs x19, fflags, x0
li x10, 2415919035
sh x15, 6(x10)
fence.i
srlw x19, x18, x13
c.or x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.s x17, f15, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x13
fsgnjn.d f16, f20, f17
csrrs x17, fflags, x0
fcvt.s.d f19, f18, rmm
csrrs x13, fflags, x0
fence.i
c.addiw x13, -21
divu x15, x18, x15
csrrwi x19, instret, 5
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x10, 2415919064
lwu x20, 9(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x17, 5408927651366844728
csrrw x16, dpc, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x15, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 0(x8)
fmin.d f18, f18, f19
csrrs x19, fflags, x0
mulw x13, x19, x19
and x15, x14, x15
sllw x14, x13, x15
li x8, 2415919067
lb x19, 12(x8)
fminm.s f18, f13, f16
csrrs x14, fflags, x0
fclass.d x15, f15
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x15, x14, x14
li x18, -2545915950907970218
csrrw x19, dscratch1, x18
fence.i
fsub.d f16, f18, f15, rtz
csrrs x18, fflags, x0
fsgnj.d f18, f17, f14
csrrs x17, fflags, x0
fence.i
fsgnjx.s f19, f15, f19
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x16
c.xor x13, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -703624015858801177 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8419589173926979802 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x14
c.xor x14, x14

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