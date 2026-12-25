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
li x13, 0x1d9892b794d480e5
li x14, 0xb2dfbea0ba7997b6
li x15, 0xc426f583671b2b86
li x16, 0x3dc8a5cc330d8eef
li x17, 0x7b6c552e485afb3
li x18, 0x23877688ee499731
li x19, 0x2a92be82ea1f0f13
li x20, 0x14897b2ecd5d9abd
li x8, 0x5264338364281092
fmv.d.x f13, x8
li x8, 0x419fa3a8267acc4e
fmv.d.x f14, x8
li x8, 0xb17b15b514a4110f
fmv.d.x f15, x8
li x8, 0xb496985d4328a8ad
fmv.d.x f16, x8
li x8, 0xd8ba4ebce3da590
fmv.d.x f17, x8
li x8, 0x766330ce3b41b5
fmv.d.x f18, x8
li x8, 0x8417738564327906
fmv.d.x f19, x8
li x8, 0x9bf0f1c7d0d587e5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xecf2b9744c47f8a1
sd x10, 0(x9)
li x10, 0x6d3b3b6c5c3173a5
sd x10, 8(x9)
li x10, 0x7e737b4209bb5692
sd x10, 16(x9)
li x10, 0x2db12d4e9be06248
sd x10, 24(x9)
li x10, 0x68372b7810c9f882
sd x10, 32(x9)
li x10, 0xdb0dd3d69afdeb44
sd x10, 40(x9)
li x10, 0x8925260dfce7a101
sd x10, 48(x9)
li x10, 0xe78ef0e45c9d6797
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
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
li x15, -4381824190430851296
csrrw x18, dpc, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fle.s x15, f19, f14
csrrs x20, fflags, x0
mulhu x15, x15, x20
c.add x18, x15
mulh x17, x13, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x18
sraw x13, x20, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x19, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x13, x17
fcvt.lu.s x17, f13, dyn
csrrs x14, fflags, x0
fli.s f18, 0.5
csrrs x17, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 9(x10)
fltq.d x20, f19, f14
csrrs x19, fflags, x0
mulhu x14, x16, x20
divw x16, x20, x18
fmsub.d f13, f17, f16, f17, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f16, f14, f18, rne
csrrs x14, fflags, x0
fmv.d.x f14, x19
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x15, fflags, x0
li x12, 2415919060
c.ld x15, 0(x12)
or x13, x17, x14
c.andi x15, 17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x18
c.nop
froundnx.d f13, f20, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rup
csrrs x15, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 12(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x14, x17, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f20, f16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f15, f20, f20
csrrs x17, fflags, x0
remw x15, x14, x17
fcvt.d.w f19, x14
csrrs x16, fflags, x0
fmul.d f15, f19, f14, rdn
csrrs x14, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4458316056173918648 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8289900465804383448 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x18, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x19, x14, -229
fcvt.s.d f13, f17, dyn
csrrs x20, fflags, x0
feq.s x17, f17, f17
csrrs x13, fflags, x0
fcvt.d.w f18, x19
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x15
csrrsi x15, dpc, 18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x20, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x18, x16, x19
fle.s x17, f16, f16
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srli x13, x19, 19
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, 30
fsub.s f17, f15, f17, dyn
csrrs x13, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rdn
csrrs x20, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fmul.s f18, f16, f16, rne
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
fence.i
fence orw, irw
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.d f15, f16, rne
csrrs x17, fflags, x0
fence.i
fadd.d f13, f17, f15, rup
csrrs x19, fflags, x0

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