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
li x13, 0xed4fa1b2049db9d8
li x14, 0x478eb11e0d178a2b
li x15, 0xedbc0e6b2baa0473
li x16, 0xdb798d01c94d5736
li x17, 0xb7d48b7e0cc78ccd
li x18, 0x14337d1c3739de60
li x19, 0x810464d6166457ca
li x20, 0x5367dfb50f8f0e9f
li x8, 0x49b008c7960aa88f
fmv.d.x f13, x8
li x8, 0x697936fc42a704b5
fmv.d.x f14, x8
li x8, 0x8a0f8e77c340b7b
fmv.d.x f15, x8
li x8, 0xabc5442503623610
fmv.d.x f16, x8
li x8, 0x50dc070a86f4e8d1
fmv.d.x f17, x8
li x8, 0x7c4a1da37e550104
fmv.d.x f18, x8
li x8, 0xf0d1a80b7172a400
fmv.d.x f19, x8
li x8, 0xe4e5fa675cb6b86a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1bc500625ac6f9c1
sd x10, 0(x9)
li x10, 0xab05e623a272fb08
sd x10, 8(x9)
li x10, 0x6b523be5dd416b16
sd x10, 16(x9)
li x10, 0xfdad1e00b984939c
sd x10, 24(x9)
li x10, 0xe42adcd53e3cebb2
sd x10, 32(x9)
li x10, 0x198cd5799e5974a5
sd x10, 40(x9)
li x10, 0x4f926942e47acf22
sd x10, 48(x9)
li x10, 0x4ebbb49e92fe05fb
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
addw x13, x19, x19
feq.s x18, f14, f14
csrrs x13, fflags, x0
fdiv.s f19, f14, f15, dyn
csrrs x17, fflags, x0
fadd.d f20, f16, f15, rtz
csrrs x20, fflags, x0
sllw x13, x19, x15
csrrwi x13, mtval, 25
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x16, x16, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x16, fflags, x0
c.or x13, x15
li x10, 2415919045
c.sd x14, 16(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x14, -773
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x20, x17, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
ori x20, x18, 3
sraw x13, x19, x18
c.lui x19, 0xffff1
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x18, -1150
fence.i
fence.i
addw x19, x20, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
c.or x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x18, x13, x13
fmax.s f17, f16, f17
csrrs x15, fflags, x0
fminm.d f18, f16, f14
csrrs x19, fflags, x0
fence.i
c.srli x13, 2
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 12(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x13, x17, x17
fmul.d f14, f20, f17, dyn
csrrs x15, fflags, x0
remu x13, x18, x18
fleq.d x16, f20, f13
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x16, x15
fmin.s f20, f15, f17
csrrs x17, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, -27
ori x18, x18, 170
c.sub x13, x14
li x13, 7519231821170773804
csrrc x18, dscratch1, x13
c.lui x18, 0xffff5
mul x19, x17, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -23
fmaxm.d f15, f17, f20
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.d f19, f19, rdn
csrrs x20, fflags, x0
fmadd.d f13, f16, f14, f18, dyn
csrrs x13, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4085237410 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x13, x20
fcvt.d.w f17, x15
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 32
mulw x18, x14, x16
fence.i
sltiu x15, x20, -1881
fle.d x13, f19, f17
csrrs x13, fflags, x0
mulw x17, x16, x20
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 15(x12)
li x11, 2415919049
lhu x18, 15(x11)
c.lui x18, 0xfffec
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi x15, 17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f20, f15, f17, dyn
csrrs x15, fflags, x0
divuw x16, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.nop
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f13, f15, f13
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x14, x18, x13
fcvt.d.s f14, f13
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -1968538407714049676 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x14, f19, f15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 30
fnmsub.s f17, f17, f16, f14, rne
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 0(x11)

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