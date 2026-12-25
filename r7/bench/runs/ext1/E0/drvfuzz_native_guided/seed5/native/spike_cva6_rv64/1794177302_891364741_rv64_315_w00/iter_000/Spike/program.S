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
li x13, 0x4468f5037eef4c71
li x14, 0x6b6da532eb90c8fd
li x15, 0x1b3101570c22a8c6
li x16, 0x6b8330b27a68bb70
li x17, 0xc7ab795418afe4b3
li x18, 0xafc3d0c4afe67c67
li x19, 0x64d88d132dc8dd07
li x20, 0xd338d26b893a688e
li x8, 0x7172b7ba813a8f45
fmv.d.x f13, x8
li x8, 0x3107c269e131d7b1
fmv.d.x f14, x8
li x8, 0xde2b063ee7c7414f
fmv.d.x f15, x8
li x8, 0x54a19c1c724d0980
fmv.d.x f16, x8
li x8, 0x3958227e6ab1a687
fmv.d.x f17, x8
li x8, 0xcf783f86e8f27f79
fmv.d.x f18, x8
li x8, 0x6d79ac5a3f862f9e
fmv.d.x f19, x8
li x8, 0x1249322f287957e6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5d377e33be6390b6
sd x10, 0(x9)
li x10, 0x81cf46be84506a2a
sd x10, 8(x9)
li x10, 0xf16d8e5551aed4aa
sd x10, 16(x9)
li x10, 0x353367faa92a23ff
sd x10, 24(x9)
li x10, 0xe9cb2cf2417a4026
sd x10, 32(x9)
li x10, 0xe5d2e624652faa3c
sd x10, 40(x9)
li x10, 0x9fa96f491c69fb8f
sd x10, 48(x9)
li x10, 0x642dd46c6a75cfe3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
c.nop
fmv.w.x f19, x20
csrrs x20, fflags, x0
li x2, 2415919062
c.swsp x17, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x17, x13
fence.i
csrrsi x14, fcsr, 12
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x11)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 4(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x14
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f20, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.lu f18, x14, rdn
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fcvt.wu.s x20, f13, rdn
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x14
sllw x17, x13, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x15
mulw x20, x15, x15
fli.s f20, 65536.0
csrrs x19, fflags, x0
csrrci x16, dscratch0, 5
fence.i
fence.i
csrrwi x16, instret, 21
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x18
remu x19, x19, x17
div x14, x15, x17
fmadd.s f14, f18, f19, f20, rdn
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x17, 49
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x14, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.subw x13, x13
fcvt.d.wu f19, x20
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x19, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919057
flw f15, 8(x11)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f15, f17, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x16, x18, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f13, f17, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f20, f15, f15, f14, rtz
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
fminm.d f18, f20, f16
csrrs x16, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 49
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slti x20, x15, 1890
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x18, x20
li x15, 1090762960
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x17, dcsr, x15
fminm.d f13, f14, f16
csrrs x14, fflags, x0
fence.i
fdiv.s f16, f18, f14, rdn
csrrs x15, fflags, x0
fadd.d f15, f15, f18, dyn
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fence.i
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x14
fmin.s f13, f15, f16
csrrs x16, fflags, x0
fminm.d f13, f18, f15
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x8)
flt.d x20, f19, f14
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x16, x13
li x11, 2415919032
c.ld x13, 16(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x14, 1093
feq.s x14, f17, f18
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rne
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 24
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 9(x8)
sll x16, x14, x20
froundnx.s f13, f13, rne
csrrs x13, fflags, x0
c.add x18, x15
fnmsub.s f15, f13, f18, f19, dyn
csrrs x18, fflags, x0
li x20, 59
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, fcsr, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f19, x15, dyn
csrrs x15, fflags, x0
fadd.d f14, f14, f20, dyn
csrrs x13, fflags, x0
fmadd.d f13, f17, f16, f20, rtz
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x17, x16
li x10, 2415919072
sw x19, 2(x10)
li x9, 2415919064
c.ld x13, 8(x9)
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x18
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
fdiv.s f15, f19, f18, rmm
csrrs x20, fflags, x0
csrrci x13, frm, 11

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