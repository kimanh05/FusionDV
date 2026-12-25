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
li x13, 0x6425fdc9cd87e4a9
li x14, 0x80e3e958ba587c18
li x15, 0x23e5eca6325b1d0b
li x16, 0x6d6a0b2f311c6e7f
li x17, 0x8e94104cb0d15f8e
li x18, 0x76bb81cc4ad96723
li x19, 0x6a873125f8ada3df
li x20, 0xcb71ab44b96e99f2
li x8, 0x138f52528aa6ed7e
fmv.d.x f13, x8
li x8, 0x4f4c4c4af1b94af6
fmv.d.x f14, x8
li x8, 0x22c59a06ad9ee9be
fmv.d.x f15, x8
li x8, 0x6b2f332b04de8adf
fmv.d.x f16, x8
li x8, 0xb4f19a2a6131fd46
fmv.d.x f17, x8
li x8, 0x9e0d2971e68b6d83
fmv.d.x f18, x8
li x8, 0x5d0fb9d0bace5a2d
fmv.d.x f19, x8
li x8, 0x787898cc0a1d3340
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x240a33b19a2d0fbb
sd x10, 0(x9)
li x10, 0x388e5daecedaf013
sd x10, 8(x9)
li x10, 0xb333694a3f7de28f
sd x10, 16(x9)
li x10, 0x4bbf6fa7d05b5989
sd x10, 24(x9)
li x10, 0x63e7cf04615341ab
sd x10, 32(x9)
li x10, 0xc6f484a2ac7ad381
sd x10, 40(x9)
li x10, 0xf525d059b18baa64
sd x10, 48(x9)
li x10, 0x8b4ce25906c447e9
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
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x13, 31
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x16, f19, f20
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x11)
fnmsub.s f16, f17, f14, f19, rup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x20
divw x15, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919061
c.lwsp x20, 4(sp)
fence.i
fmax.d f13, f14, f17
csrrs x19, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x9)
csrrs x19, fflags, x0
csrrci x16, dscratch0, 7
fltq.s x15, f14, f17
csrrs x15, fflags, x0
fence r, r
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 3(x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919055
flw f13, 6(x9)
csrrs x15, fflags, x0
fminm.d f18, f20, f17
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x16
fleq.d x16, f19, f13
csrrs x20, fflags, x0
li x10, 2415919035
c.sd x14, 0(x10)
fence.i
fence.i
fmul.s f16, f18, f17, dyn
csrrs x15, fflags, x0
fltq.s x13, f19, f18
csrrs x17, fflags, x0
mulhu x14, x15, x17
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 8(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x15
sll x14, x16, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f20, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 16
fcvt.l.d x13, f20, rtz
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remu x14, x14, x20
fcvt.w.d x17, f14, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4742117977947839223 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -8163489043576694026 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x19
fence.i
fsqrt.d f13, f13, rne
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x14, x16
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mul x15, x18, x16
csrrwi x20, dscratch0, 29
sraw x14, x14, x14
fleq.d x18, f17, f15
csrrs x13, fflags, x0
fminm.s f19, f14, f18
csrrs x19, fflags, x0
sllw x19, x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f19, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919058
sw x15, 15(x8)
fnmsub.d f18, f13, f19, f20, dyn
csrrs x16, fflags, x0
li x9, 2415919065
c.ld x14, 8(x9)
fcvt.d.lu f17, x20, rdn
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x15, 48
fence.i
c.slli x14, 43
fli.d f16, 8.0
csrrs x13, fflags, x0
c.srai x14, 25
fclass.d x20, f18
csrrs x15, fflags, x0
fence.i
flt.d x20, f13, f19
csrrs x15, fflags, x0
fcvt.s.l f17, x20, dyn
csrrs x18, fflags, x0
li x8, 2415919050
sw x15, 8(x8)
c.srli x15, 13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f15, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f16, f16, f13
csrrs x16, fflags, x0
c.lui x15, 0x5
li x19, 3785065702076611412
csrrc x15, mtval, x19
fmul.s f18, f18, f20, dyn
csrrs x19, fflags, x0
fcvt.w.s x19, f14, rtz
csrrs x20, fflags, x0
fcvt.w.d x14, f20, rmm
csrrs x13, fflags, x0
fsgnjn.s f14, f17, f14
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x19
li x2, 2415919061
c.swsp x14, 0(sp)
fsgnj.d f18, f18, f16
csrrs x18, fflags, x0
li x11, 2415919037
lh x16, 10(x11)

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