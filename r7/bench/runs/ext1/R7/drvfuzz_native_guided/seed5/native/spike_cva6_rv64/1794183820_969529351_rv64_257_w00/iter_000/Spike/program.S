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
li x13, 0xc21911a5839cd01c
li x14, 0x53b6eea6fc079ac9
li x15, 0xb679347722e11d2a
li x16, 0xf79ab8faf7df9ae3
li x17, 0x92914f56b837d8f7
li x18, 0x9ecc6cd36d02ca40
li x19, 0xe44e9eaa8170db3b
li x20, 0x36093fd33e0e7d40
li x8, 0xc846e0e590aa4604
fmv.d.x f13, x8
li x8, 0xb4027acf887f23a3
fmv.d.x f14, x8
li x8, 0x58bf9ec7e91bc7d5
fmv.d.x f15, x8
li x8, 0x96ddb4880157db9f
fmv.d.x f16, x8
li x8, 0xe8459190cd57681
fmv.d.x f17, x8
li x8, 0x2773957edf798613
fmv.d.x f18, x8
li x8, 0x108af2bb6b712c
fmv.d.x f19, x8
li x8, 0x25ddf24358e00083
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa482350368dfcc40
sd x10, 0(x9)
li x10, 0xb716f93b1a5e6183
sd x10, 8(x9)
li x10, 0xd50a83d512b1b7e9
sd x10, 16(x9)
li x10, 0x932f42da06cb860f
sd x10, 24(x9)
li x10, 0xdeb94f1c196cc207
sd x10, 32(x9)
li x10, 0xf49373bbe14d6c9b
sd x10, 40(x9)
li x10, 0xee067e56a244be11
sd x10, 48(x9)
li x10, 0x2105bc9923c4169b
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
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 15(x10)
addw x15, x13, x17
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, 348
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rdn
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x17
fcvt.l.s x17, f17, dyn
csrrs x13, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 15(x8)
li x9, 2415919043
ld x13, 13(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x13
c.slli x20, 54
fcvt.wu.s x19, f17, dyn
csrrs x13, fflags, x0
li x8, 2415919070
c.lw x13, 0(x8)
c.subw x15, x14
fsgnj.d f17, f16, f13
csrrs x19, fflags, x0
fcvt.wu.s x18, f16, rne
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
subw x19, x15, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x14, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f13, f14, f19, f14, dyn
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x16
remuw x15, x17, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x15, x13
fcvt.s.w f15, x16, rmm
csrrs x17, fflags, x0
fmv.x.d x13, f20
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsgnj.s f16, f13, f14
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 13(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 51
c.srli x13, 4
c.add x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srai x15, x16, 32
fence.i
sllw x13, x18, x19
fence.i
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x18, x13, -350
li x10, 2415919068
c.sw x15, 0(x10)
sraiw x15, x18, 10
fmaxm.d f17, f14, f15
csrrs x17, fflags, x0
fence.i
fnmadd.d f18, f16, f19, f19, rmm
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2415919059
c.lw x14, 4(x8)
fmadd.s f13, f13, f14, f19, rdn
csrrs x17, fflags, x0
sltiu x14, x14, -1351
fclass.s x14, f15
csrrs x16, fflags, x0
fmax.d f19, f18, f15
csrrs x19, fflags, x0
fcvt.lu.s x19, f14, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvt.wu.s x15, f14, rne
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, dyn
csrrs x17, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x17, x16, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x15, instret, 5
mulh x13, x18, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x18
froundnx.d f15, f15, rdn
csrrs x16, fflags, x0
fltq.d x18, f20, f16
csrrs x15, fflags, x0
fmax.s f13, f15, f15
csrrs x15, fflags, x0
csrrsi x15, mcause, 25
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 8(x8)
csrrs x16, fflags, x0
remw x13, x18, x19
fence.i
csrrwi x16, fcsr, 25
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x15
fli.s f18, 1.25
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2939065535833686384 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2333330818279484561 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 7(x9)
csrrs x19, fflags, x0
fdiv.s f16, f16, f16, dyn
csrrs x17, fflags, x0
c.lui x14, 0x19
mulhu x13, x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup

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