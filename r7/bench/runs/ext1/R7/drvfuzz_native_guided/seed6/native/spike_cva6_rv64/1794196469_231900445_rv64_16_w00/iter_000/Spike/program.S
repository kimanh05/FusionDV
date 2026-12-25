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
li x13, 0xc7cd446bec946ca3
li x14, 0x46284e90c8b56d99
li x15, 0xe797c1b249bdeade
li x16, 0x65461692ba1178f7
li x17, 0x2234915aa9b538f
li x18, 0x84402f7ea9d1598d
li x19, 0x9a496cc22c8a4d85
li x20, 0xf20f66ac6d9c9a44
li x8, 0xf4e38ec0bb489a6c
fmv.d.x f13, x8
li x8, 0x98c2cb4791feeb86
fmv.d.x f14, x8
li x8, 0x5c00441d7d17d7c2
fmv.d.x f15, x8
li x8, 0x908b097deb0b2420
fmv.d.x f16, x8
li x8, 0x9214eab7548e1de
fmv.d.x f17, x8
li x8, 0x5d53b04dea7e9a61
fmv.d.x f18, x8
li x8, 0x3bee62efc38279e2
fmv.d.x f19, x8
li x8, 0xc70ab48da7315dea
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x90739552c762663c
sd x10, 0(x9)
li x10, 0x7f9499223bc2f09e
sd x10, 8(x9)
li x10, 0xcd5b0e0d79122a6f
sd x10, 16(x9)
li x10, 0x2f05785383ede092
sd x10, 24(x9)
li x10, 0x6ddc7ac530fbc2e0
sd x10, 32(x9)
li x10, 0x3c99115e4615c603
sd x10, 40(x9)
li x10, 0x7b39f0ae5e8c580f
sd x10, 48(x9)
li x10, 0xdb6feedaff879d0f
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
c.mv x15, x16
xori x13, x19, -1604
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 15(x9)
csrrs x16, fflags, x0
fmax.s f15, f13, f18
csrrs x14, fflags, x0
fli.s f13, 0.3125
csrrs x13, fflags, x0
fmaxm.d f16, f15, f16
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x16, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x14
c.srai x14, 30
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 59
li x11, 2415919069
lhu x14, 5(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x18, f15, rmm
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 1(x12)
csrrs x13, fflags, x0
csrrci x19, instret, 0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence or, orw
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x13, x17, x20
li x2, 2415919071
c.sdsp x18, 16(sp)
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, rmm
csrrs x19, fflags, x0
c.mv x15, x18
div x16, x13, x16
fmax.d f14, f13, f13
csrrs x16, fflags, x0
fence.i
divuw x14, x15, x14
fmadd.d f15, f17, f20, f20, rne
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 632944507 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2216603004 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x17
fsgnj.s f16, f17, f19
csrrs x18, fflags, x0
c.addi x19, 21
sll x19, x17, x18
flt.d x14, f20, f13
csrrs x16, fflags, x0
fsgnjx.s f20, f17, f15
csrrs x19, fflags, x0
fence.i
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x15, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x14, -1951
sll x16, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x13, fcsr, 29
csrrci x19, mscratch, 31
fcvt.l.d x19, f18, rmm
csrrs x13, fflags, x0
fsqrt.d f16, f18, rdn
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x17, x17, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x18, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x16, x18, x16
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919058
c.sd x15, 0(x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f15, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f15, f13, f13, f20, rtz
csrrs x15, fflags, x0
fcvt.d.lu f15, x13, dyn
csrrs x18, fflags, x0
fence.i
c.sub x14, x13
fmsub.d f16, f17, f16, f17, rup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 31
fence.i
fmin.s f16, f20, f13
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x13, 36
fcvt.d.s f17, f20
csrrs x16, fflags, x0
c.lui x20, 0x12
srli x17, x17, 52
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 3
sraw x19, x20, x20
froundnx.d f16, f13, rmm
csrrs x17, fflags, x0
fsub.d f18, f18, f20, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.ebreak
c.and x13, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fmax.d f16, f13, f17
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 3(x11)
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919071
sd x15, 15(x8)
mulw x14, x18, x13
li x8, 2415919060
c.ld x15, 16(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, dyn
csrrs x16, fflags, x0
c.li x18, -26
srl x13, x18, x16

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