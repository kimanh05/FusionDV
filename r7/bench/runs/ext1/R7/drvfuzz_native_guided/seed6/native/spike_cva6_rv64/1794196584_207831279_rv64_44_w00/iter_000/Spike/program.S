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
li x13, 0x9e2d816b38447a3d
li x14, 0xcdd9ea20da7fbeed
li x15, 0x7f0028794e598802
li x16, 0xc2f0442a3e2f03ae
li x17, 0x7db04f2f72d0fae0
li x18, 0x44ea31fe1ba06778
li x19, 0x784490356e262527
li x20, 0xa759dd1ec1d00ddf
li x8, 0xc6f4b993c3614791
fmv.d.x f13, x8
li x8, 0xbe349beba1c47628
fmv.d.x f14, x8
li x8, 0x1420a6f54335bb11
fmv.d.x f15, x8
li x8, 0xf82d5a57f39c035d
fmv.d.x f16, x8
li x8, 0x88f2ba48585c982a
fmv.d.x f17, x8
li x8, 0xc79a38b184ec3bb8
fmv.d.x f18, x8
li x8, 0x62a04856aa45c500
fmv.d.x f19, x8
li x8, 0xf0ddf45d6695a6e7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xab2394502271a0db
sd x10, 0(x9)
li x10, 0x142e4dd8c6eb16c9
sd x10, 8(x9)
li x10, 0x5ac5c420a24b14f8
sd x10, 16(x9)
li x10, 0xe16a8eab21439e89
sd x10, 24(x9)
li x10, 0x8e97701728ec5d6a
sd x10, 32(x9)
li x10, 0xc8de35814e9931e3
sd x10, 40(x9)
li x10, 0x27299abc4e7cbb68
sd x10, 48(x9)
li x10, 0x2ce672a1022ee5cd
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
fcvt.wu.s x18, f14, rdn
csrrs x13, fflags, x0
fence.i
li x19, 3026908293648040906
csrrw x19, dscratch0, x19
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x10)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x20, x15
li x11, 2415919042
c.sw x15, 12(x11)
remuw x18, x16, x17
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7550794949616813377 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5688148906113789640 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 6(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3028072298 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x15, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slti x17, x20, -297
li x2, 2415919055
c.ldsp x19, 16(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x20
li x12, 2415919046
lb x20, 10(x12)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fence.i
fsgnjn.s f20, f20, f14
csrrs x20, fflags, x0
sll x14, x20, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f18, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x13
fround.s f15, f19, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fnmsub.s f14, f17, f19, f14, rmm
csrrs x20, fflags, x0
li x11, 2415919040
lbu x15, 15(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919064
sh x16, 15(x8)
srliw x13, x16, 9
remuw x17, x16, x15
divw x19, x17, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x18, x18, 41
add x18, x15, x17
subw x19, x20, x13
remu x19, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f14, f15, dyn
csrrs x13, fflags, x0
fle.d x18, f17, f17
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x15, f20, f16
csrrs x16, fflags, x0
fadd.d f17, f13, f20, dyn
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
fmaxm.d f14, f18, f16
csrrs x20, fflags, x0
lui x17, 45056
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4005680872 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1072365549 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fnmadd.s f16, f15, f20, f16, rdn
csrrs x19, fflags, x0
fcvt.w.d x17, f14, rdn
csrrs x14, fflags, x0
li x2, 2415919065
c.sdsp x13, 8(sp)
flt.d x18, f17, f15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f20, f18, f13, f17, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x13
fcvt.d.w f13, x19
csrrs x13, fflags, x0
fadd.d f15, f13, f16, dyn
csrrs x18, fflags, x0
fence.i
c.li x16, -27
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x16
fminm.d f19, f15, f14
csrrs x17, fflags, x0
li x18, -3827692281369028580
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrw x13, mscratch, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f18, f14, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f20, f19, f19, dyn
csrrs x14, fflags, x0
srai x16, x19, 2
fcvt.lu.d x15, f13, dyn
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
divu x17, x13, x20
mulw x19, x15, x16
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x15, x14, x17
sltu x15, x17, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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