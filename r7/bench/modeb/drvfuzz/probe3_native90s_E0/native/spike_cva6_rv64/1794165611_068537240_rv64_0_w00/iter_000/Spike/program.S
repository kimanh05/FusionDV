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
li x13, 0xa920a3aa74e526fa
li x14, 0x7b223dd434a7d14f
li x15, 0xe2fdee132bc6bbbc
li x16, 0xe49cc4b5685a3447
li x17, 0x6a29429826569a3f
li x18, 0x3485215e026acc5e
li x19, 0x6e959bdfb92ea1a0
li x20, 0x621e3c3199e73f5c
li x8, 0xe849046c68955684
fmv.d.x f13, x8
li x8, 0xc1077543ab47422
fmv.d.x f14, x8
li x8, 0xfc92accb87c8e7dc
fmv.d.x f15, x8
li x8, 0x249af7bf5d4e5a17
fmv.d.x f16, x8
li x8, 0x208ba248c032b190
fmv.d.x f17, x8
li x8, 0x394091ed33105234
fmv.d.x f18, x8
li x8, 0x8d86aacef2d2abe5
fmv.d.x f19, x8
li x8, 0xe54516245684ae1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xec633f6133f0a7d4
sd x10, 0(x9)
li x10, 0xd0c12af1d1481993
sd x10, 8(x9)
li x10, 0x57ba2922dd3dc06c
sd x10, 16(x9)
li x10, 0x50dae01574dbee82
sd x10, 24(x9)
li x10, 0x1b956785b520ec11
sd x10, 32(x9)
li x10, 0x18e420c685daeb1d
sd x10, 40(x9)
li x10, 0xadce67cc4c0b1941
sd x10, 48(x9)
li x10, 0x305185d2e7be3a8d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 6(x8)
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x13, x17
fmax.s f20, f19, f14
csrrs x15, fflags, x0
fmul.s f19, f15, f15, rup
csrrs x14, fflags, x0
li x8, 2415919038
fsw f14, 12(x8)
csrrs x19, fflags, x0
fence.i
c.and x13, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 44
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f20, f14, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f20, 2.5
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fence.i
fcvt.s.wu f18, x14, rtz
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f13, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmadd.d f15, f15, f20, f20, rmm
csrrs x20, fflags, x0
fleq.d x13, f17, f19
csrrs x18, fflags, x0
c.srai x13, 44
fclass.d x14, f15
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x19, x17
fence.i
sraw x17, x14, x19
fence.i
fltq.s x18, f15, f16
csrrs x17, fflags, x0
li x11, 2415919037
c.ld x15, 8(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3386245720 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 238395479 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f17, f14, f14, f16, rdn
csrrs x16, fflags, x0
mulhu x15, x18, x16
fnmsub.d f17, f14, f18, f15, rdn
csrrs x15, fflags, x0
flt.d x15, f18, f18
csrrs x17, fflags, x0
mulw x16, x15, x20
li x19, 149
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, fcsr, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x15
subw x13, x18, x17
fmul.s f15, f14, f13, rup
csrrs x20, fflags, x0
li x2, 2415919064
c.lwsp x15, 4(sp)
c.mv x19, x15
fcvt.wu.s x14, f18, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f15, f13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x20, x16, x20
fence.i
li x10, 2415919071
lh x15, 5(x10)
fmaxm.s f15, f14, f15
csrrs x17, fflags, x0
fmv.x.w x14, f13
csrrs x16, fflags, x0
li x10, 2415919044
lwu x18, 2(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x20, 61
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x17, -104
fcvt.s.l f16, x15, rmm
csrrs x13, fflags, x0
csrrwi x19, fcsr, 29
fsqrt.d f14, f13, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8624877488827623463 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3297110100701560528 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.s x17, f18, rtz
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x16
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x8)
fmsub.d f17, f14, f20, f18, rdn
csrrs x15, fflags, x0
fence.i
li x11, 2415919068
lb x19, 13(x11)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 13(x10)
fence.i
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x14, x17
fsqrt.d f18, f18, rdn
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sra x15, x17, x16
fmaxm.s f14, f15, f16
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f13, f13, f14
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, 8
mulhu x16, x15, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x20, x16, x15
fcvt.d.lu f19, x19, rdn
csrrs x14, fflags, x0
c.add x13, x19
div x20, x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x14, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 1
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x16, x14
li x15, 1074373836
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrw x13, dcsr, x15
fmaxm.d f17, f18, f18
csrrs x14, fflags, x0
fcvt.d.w f19, x13
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, dyn
csrrs x13, fflags, x0
feq.s x14, f14, f14
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x15
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 6(x10)
c.mv x20, x16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
c.add x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
xor x17, x16, x20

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