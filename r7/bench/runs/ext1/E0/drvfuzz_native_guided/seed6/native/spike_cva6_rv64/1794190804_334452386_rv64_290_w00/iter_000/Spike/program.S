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
li x13, 0x993aa8f71dbf9d48
li x14, 0xb99c9f5946fd0fe8
li x15, 0x78db8612e01362bc
li x16, 0x6cdaf952853ccda7
li x17, 0x1eb07dd22f09678e
li x18, 0x4826baf04fbfe8fb
li x19, 0x1ba94cf23c40317a
li x20, 0xf73dfe19e17027d4
li x8, 0xdef7ce68d387eb70
fmv.d.x f13, x8
li x8, 0x7c6952daf946ceff
fmv.d.x f14, x8
li x8, 0x4d8d782811c3b349
fmv.d.x f15, x8
li x8, 0x628e7187e117e2c
fmv.d.x f16, x8
li x8, 0xfbe2bf5b922f986e
fmv.d.x f17, x8
li x8, 0x6f2f2f08c1c5034f
fmv.d.x f18, x8
li x8, 0x16ef62bb8ab693b2
fmv.d.x f19, x8
li x8, 0x5478164322db05d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbcd61fd248d971b7
sd x10, 0(x9)
li x10, 0x6285819651050e4f
sd x10, 8(x9)
li x10, 0x786c2b79b8f1807a
sd x10, 16(x9)
li x10, 0x8a24059d262b152b
sd x10, 24(x9)
li x10, 0xe441017817ff906c
sd x10, 32(x9)
li x10, 0xbf3426d5a830d4af
sd x10, 40(x9)
li x10, 0x32a699d8d100e00a
sd x10, 48(x9)
li x10, 0xf6fb78b496efbc70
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x20, x15, 1583
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 14(x9)
flt.s x19, f20, f20
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2161225400 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 657355011 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f13, f18, f18, f20, dyn
csrrs x17, fflags, x0
divuw x14, x15, x13
c.addiw x19, -14
rem x17, x19, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x18, x15, 361
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x17, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f14, f17, f19, rdn
csrrs x19, fflags, x0
c.subw x14, x13
fence.i
srliw x20, x17, 10
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x18, x14
flt.d x17, f13, f17
csrrs x13, fflags, x0
li x12, 2415919045
sh x13, 3(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.subw x14, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, -13
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x14, x16
fltq.d x14, f16, f18
csrrs x17, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x17
csrrs x15, fflags, x0
li x9, 2415919055
lw x13, 2(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fmul.s f14, f20, f17, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x15, x14
fsub.d f20, f15, f15, rtz
csrrs x13, fflags, x0
fcvt.d.l f14, x19, dyn
csrrs x15, fflags, x0
feq.s x18, f20, f15
csrrs x15, fflags, x0
c.or x15, x14
fcvt.s.l f19, x18, dyn
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rup
csrrs x18, fflags, x0
li x9, 2415919039
lw x16, 11(x9)
csrrsi x18, fcsr, 12
fence.i
addi x15, x16, -150
fsub.d f20, f15, f14, rmm
csrrs x16, fflags, x0
c.andi x13, 6
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 7(x11)
csrrs x15, fflags, x0
fcvt.d.lu f13, x20, dyn
csrrs x15, fflags, x0
fnmsub.s f20, f20, f20, f14, rmm
csrrs x19, fflags, x0
fmaxm.d f17, f14, f19
csrrs x14, fflags, x0
fmaxm.d f20, f19, f13
csrrs x14, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, 1129
fcvt.l.d x15, f20, rtz
csrrs x13, fflags, x0
fsgnjx.d f13, f14, f20
csrrs x13, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, dyn
csrrs x19, fflags, x0
li x12, 2415919064
lbu x16, 16(x12)
divuw x17, x20, x17
fnmsub.s f15, f17, f19, f14, dyn
csrrs x19, fflags, x0
mul x16, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3096230446 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.d f14, f18, f18
csrrs x20, fflags, x0
fnmadd.d f13, f16, f14, f18, dyn
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x17
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f18, x17, rmm
csrrs x16, fflags, x0
c.lui x14, 0xffffc
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919036
ld x20, 10(x12)
fence.i
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
fmsub.d f20, f17, f20, f13, dyn
csrrs x19, fflags, x0
fence.i
divuw x17, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
rem x17, x17, x17
lui x20, 593920
li x8, 2415919032
lbu x14, 15(x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
li x10, 2415919049
lwu x16, 14(x10)
divu x13, x16, x13
mulhu x16, x18, x20
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0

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