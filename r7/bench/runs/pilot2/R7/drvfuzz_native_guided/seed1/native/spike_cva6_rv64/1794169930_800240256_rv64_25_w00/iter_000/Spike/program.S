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
li x13, 0x7292ae867d16a5
li x14, 0xb46449759b239cda
li x15, 0xd623c43cc1293a54
li x16, 0x6b6a683d2559343c
li x17, 0xee75b8c550d59d07
li x18, 0xa1c7e94405ffbecb
li x19, 0xa5504ba6ca2a3ffd
li x20, 0x8645938cea487ba2
li x8, 0x39f3736d1fc21073
fmv.d.x f13, x8
li x8, 0x658f050183549d01
fmv.d.x f14, x8
li x8, 0xbb64c61050cdc23c
fmv.d.x f15, x8
li x8, 0x3708acfe7282954a
fmv.d.x f16, x8
li x8, 0x8bcf4e817458c925
fmv.d.x f17, x8
li x8, 0x8b07d21423e17f49
fmv.d.x f18, x8
li x8, 0x92c4650be459d394
fmv.d.x f19, x8
li x8, 0x140e99d0ccc79441
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9169d3f58e8c7830
sd x10, 0(x9)
li x10, 0xdbb664d501d91ebc
sd x10, 8(x9)
li x10, 0xb6ce01dec20c544b
sd x10, 16(x9)
li x10, 0xaa7f5fc5e0fff5cb
sd x10, 24(x9)
li x10, 0xa57d6666a25fdf6e
sd x10, 32(x9)
li x10, 0xcf32a06c98c6a1b
sd x10, 40(x9)
li x10, 0x9e78bb07e9b24de4
sd x10, 48(x9)
li x10, 0x81c257e036d1b1bd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x17, x16, x20
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 13(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.d.w f17, x15
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
add x20, x13, x19
c.ebreak
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x17
fence.i
fcvt.d.w f14, x18
csrrs x18, fflags, x0
c.lui x19, 0x4
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
fli.s f14, 0.75
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x19, x16, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 8(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x14, -767
fence.i
divu x15, x19, x14
li x19, 7503195463142886093
csrrw x17, mtval2, x19
fence.i
csrrwi x16, dscratch0, 5
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 13(x10)
csrrs x19, fflags, x0
fcvt.d.lu f18, x20, rtz
csrrs x15, fflags, x0
fence.i
sraw x13, x17, x15
c.sub x15, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rdn
csrrs x16, fflags, x0
fclass.d x19, f15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f15, f17, f16, f13, dyn
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x20, x17
fli.s f14, inf
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x15, 824
fsgnjn.d f16, f16, f15
csrrs x20, fflags, x0
fmul.d f16, f18, f13, dyn
csrrs x16, fflags, x0
rem x15, x20, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x17
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x13
li x2, 2415919052
c.lwsp x17, 16(sp)
fnmsub.d f17, f19, f20, f16, rmm
csrrs x16, fflags, x0
fence.tso
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
c.xor x15, x14
fence.i
remw x17, x15, x16
fcvt.l.s x20, f14, dyn
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fnmsub.d f20, f16, f13, f13, dyn
csrrs x19, fflags, x0
c.add x16, x19
fnmsub.d f16, f14, f20, f19, dyn
csrrs x19, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 5(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f17, f14, f14, dyn
csrrs x17, fflags, x0
fminm.d f16, f14, f13
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
fence.i
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
srai x19, x19, 26
ori x18, x20, 1659
fltq.d x16, f16, f14
csrrs x20, fflags, x0
c.subw x15, x15
li x8, 2415919071
fsw f20, 6(x8)
csrrs x16, fflags, x0
div x16, x14, x15
c.slli x19, 11
fnmsub.s f19, f16, f13, f14, rup
csrrs x15, fflags, x0
fmin.s f14, f19, f19
csrrs x19, fflags, x0
fcvt.s.wu f19, x19, dyn
csrrs x20, fflags, x0
fence.i
fcvtmod.w.d x14, f13, rtz
csrrs x13, fflags, x0
sraiw x15, x15, 31
xor x16, x19, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fmsub.s f13, f15, f17, f20, rdn
csrrs x20, fflags, x0
c.subw x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rdn
csrrs x15, fflags, x0
fence.i
fcvt.s.lu f16, x14, dyn
csrrs x19, fflags, x0
c.li x15, -1
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x15, x13
c.srli x14, 15
fnmsub.d f14, f18, f15, f19, rne
csrrs x13, fflags, x0
flt.s x15, f16, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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