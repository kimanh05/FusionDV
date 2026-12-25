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
li x13, 0x99f4fb6f353d4fa3
li x14, 0x1cf64a10d6a8ab7a
li x15, 0xa0769386013ae906
li x16, 0xac01baff30c99f49
li x17, 0x9ddc954b88269941
li x18, 0x700764648e675d26
li x19, 0xe4945ac4874f5cb3
li x20, 0x6450935d273f1cea
li x8, 0xbb5bd3078f6f04a4
fmv.d.x f13, x8
li x8, 0x9fce22690658bbf9
fmv.d.x f14, x8
li x8, 0x6c7f70feea5cb3a7
fmv.d.x f15, x8
li x8, 0x11d8f4bc71068b52
fmv.d.x f16, x8
li x8, 0xe946cf39a69dec26
fmv.d.x f17, x8
li x8, 0x7f40eb84ccd5187c
fmv.d.x f18, x8
li x8, 0x9ebfa38b619b04b2
fmv.d.x f19, x8
li x8, 0x7c6ddca768810a14
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2b4f1ae72b8c938b
sd x10, 0(x9)
li x10, 0x48ed87b6f3d5c7c3
sd x10, 8(x9)
li x10, 0x1f993c3b576b4c21
sd x10, 16(x9)
li x10, 0x63714ccf6b899dd8
sd x10, 24(x9)
li x10, 0x5df493d6306484b9
sd x10, 32(x9)
li x10, 0xfd4cb45174b63288
sd x10, 40(x9)
li x10, 0x3bb864a25055e858
sd x10, 48(x9)
li x10, 0xdedd8c55a3f69fa1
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
fsgnj.d f15, f18, f18
csrrs x20, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x14, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x16, x20, x18
mulw x16, x14, x14
c.lui x15, 0xfffec
remu x18, x15, x16
slliw x20, x14, 14
mulw x18, x19, x16
fmin.s f19, f14, f17
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 11
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x19
fmax.s f16, f19, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fround.s f13, f20, dyn
csrrs x18, fflags, x0
fence.i
csrrwi x13, fcsr, 3
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 16(x12)
csrrs x18, fflags, x0
srli x13, x17, 33
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x16, x13
slli x13, x18, 22
slli x17, x14, 15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x16, f16, f16
csrrs x20, fflags, x0
fsgnjx.d f17, f20, f18
csrrs x14, fflags, x0
fadd.d f17, f19, f20, dyn
csrrs x17, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 6(x9)
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x14, x18, 184
fsgnjn.d f14, f20, f17
csrrs x19, fflags, x0
li x2, 2415919067
c.lwsp x16, 8(sp)
li x12, 2415919048
flw f19, 4(x12)
csrrs x19, fflags, x0
fcvt.l.d x17, f19, dyn
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x17, fflags, x0
add x14, x14, x18
fmaxm.s f20, f14, f15
csrrs x13, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fltq.s x17, f18, f16
csrrs x13, fflags, x0
csrrwi x20, mcause, 9
fsgnjn.d f18, f13, f18
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x16
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
lui x15, 917504
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x17, x14
fadd.s f17, f20, f13, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919040
c.ld x15, 8(x11)
fence.i
c.lui x19, 0x12
li x8, 2415919044
c.sd x14, 8(x8)
c.srai x15, 27
remu x19, x14, x19
divuw x14, x14, x13
c.addiw x19, -14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x15, x20, x16
fnmadd.s f18, f18, f15, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f19, f17, f13
csrrs x19, fflags, x0
csrrsi x15, dscratch0, 25
fleq.d x15, f13, f17
csrrs x13, fflags, x0
fli.d f13, nan
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x17
add x13, x16, x17
fmax.s f15, f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmadd.d f13, f14, f20, f18, rup
csrrs x14, fflags, x0
li x10, 2415919039
sb x18, 4(x10)
fence ior, iorw
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.d f14, f18, f20
csrrs x16, fflags, x0
fence.i
fmv.x.w x19, f14
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x11)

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