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
li x13, 0xb42fbf435056fc6b
li x14, 0xe7c235e17f27701d
li x15, 0x8d2f66b0f031df66
li x16, 0x3f99d731b89d9a63
li x17, 0x2a25b77521ce7b2
li x18, 0x75ad2a444a01699c
li x19, 0xcf61a8b5c03b8c0d
li x20, 0x9511f2398e79ba04
li x8, 0x8aca4081c8ac1a6f
fmv.d.x f13, x8
li x8, 0x696ca305cad713da
fmv.d.x f14, x8
li x8, 0x867e1e798708ff00
fmv.d.x f15, x8
li x8, 0xc845b15bf0800bc
fmv.d.x f16, x8
li x8, 0x8b49b0efda4dc0a2
fmv.d.x f17, x8
li x8, 0x1cd98f74988e8533
fmv.d.x f18, x8
li x8, 0x76e9c5b5d531fe86
fmv.d.x f19, x8
li x8, 0xdc21794fc7941d69
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe81ec51d30723d9e
sd x10, 0(x9)
li x10, 0xe94c15536f7dbaef
sd x10, 8(x9)
li x10, 0x76e42d99d6f118
sd x10, 16(x9)
li x10, 0xad5aa9a97b862b4
sd x10, 24(x9)
li x10, 0x5a9750992af85294
sd x10, 32(x9)
li x10, 0xa080f97d7c775da5
sd x10, 40(x9)
li x10, 0xe79fb6698d84e709
sd x10, 48(x9)
li x10, 0xff71c0baa5e095ea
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
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x16, x17
li x19, -7551527026820249210
csrrw x13, mscratch, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x15
li x10, 2415919049
lb x15, 3(x10)
remw x17, x13, x15
fence.i
fli.s f16, 0.875
csrrs x17, fflags, x0
fcvt.l.d x18, f15, dyn
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x14
fli.s f19, 0.5
csrrs x17, fflags, x0
li x11, 2415919034
c.ld x13, 0(x11)
fltq.d x20, f20, f14
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x18, f17, rtz
csrrs x15, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 7(x8)
flt.s x20, f18, f18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f16, f16, f16, f16, rup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fcvt.s.d f18, f13, rdn
csrrs x19, fflags, x0
li x10, 2415919038
c.sw x14, 16(x10)
fcvt.d.l f19, x15, rup
csrrs x13, fflags, x0
srlw x17, x20, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x20
fcvt.lu.d x13, f17, rup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence w, i
li x12, 2415919038
c.lw x14, 0(x12)
fmax.d f15, f20, f20
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x18, x14
c.andi x15, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x18, x13, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x13, x17, x18
fmin.s f16, f19, f20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x16, x13
fmaxm.d f20, f15, f19
csrrs x18, fflags, x0
c.subw x13, x14
mul x16, x16, x17
li x13, 0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x19, frm, x13
fmax.d f20, f18, f17
csrrs x16, fflags, x0
li x2, 2415919072
c.swsp x20, 8(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x16, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
fcvt.s.wu f13, x16, dyn
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x19, x17
fli.s f16, 4.0
csrrs x20, fflags, x0
fence.i
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x10)
divu x15, x14, x14
fence.i
srlw x14, x19, x16
fnmadd.d f13, f14, f14, f15, rtz
csrrs x19, fflags, x0
fence.i
flt.d x15, f18, f18
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 12
fadd.d f17, f15, f15, rmm
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, rup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x15, x18, 12
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x14
fence.i
sraw x14, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f14, f20, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f13, f19, f13
csrrs x19, fflags, x0
csrrwi x19, fflags, 22
fcvt.l.d x14, f17, rtz
csrrs x14, fflags, x0
fence.i
c.add x15, x16
divu x18, x16, x14
rem x19, x19, x15
fdiv.s f15, f18, f18, rdn
csrrs x18, fflags, x0
srliw x15, x18, 19
c.li x16, 2
xor x17, x18, x13
fdiv.s f20, f16, f14, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x15, f13, f13
csrrs x15, fflags, x0
fence.i
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.w.s x19, f14, dyn
csrrs x13, fflags, x0
fmsub.s f14, f19, f15, f16, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f15, f17, dyn # Post data-sensitive cleanup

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