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
li x13, 0x8e8799d6d63e7a7a
li x14, 0xe18de01563714268
li x15, 0x2cb37a778f47492
li x16, 0x966a280b30fbb3f5
li x17, 0x77960b984d81bb16
li x18, 0x456b7afcbd661e42
li x19, 0x3038d02285c6aff8
li x20, 0x5b661aba4e5d240
li x8, 0xab68164790a6d24a
fmv.d.x f13, x8
li x8, 0x3282039710fa21b3
fmv.d.x f14, x8
li x8, 0x41d372cde938be12
fmv.d.x f15, x8
li x8, 0xe8192a5f9529db5d
fmv.d.x f16, x8
li x8, 0x443ab481ac550621
fmv.d.x f17, x8
li x8, 0xcd197781913d58b3
fmv.d.x f18, x8
li x8, 0xb0a8f48ad85ed2d2
fmv.d.x f19, x8
li x8, 0x5518f8c82a6e44ab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa3f56b12aeadb2a5
sd x10, 0(x9)
li x10, 0xf8c3c2ea1f9f8330
sd x10, 8(x9)
li x10, 0x9f67742fa7653ff7
sd x10, 16(x9)
li x10, 0xd160a826e7a7c70e
sd x10, 24(x9)
li x10, 0xd842728befbb4bff
sd x10, 32(x9)
li x10, 0x8734b81638de4f3c
sd x10, 40(x9)
li x10, 0x4ee4aeb159b8ff44
sd x10, 48(x9)
li x10, 0x5b6a693f9a17195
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
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x18
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x11)
fnmadd.s f20, f18, f17, f15, dyn
csrrs x19, fflags, x0
divuw x16, x18, x13
li x2, 2415919035
c.swsp x17, 12(sp)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x13
remw x16, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraiw x13, x15, 25
flt.s x19, f20, f14
csrrs x20, fflags, x0
li x9, 2415919047
lwu x17, 9(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x9)
divuw x19, x14, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f20, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f20, x17
csrrs x14, fflags, x0
csrrwi x13, mscratch, 28
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x15, fflags, x0
fcvt.s.w f14, x18, rdn
csrrs x14, fflags, x0
mulw x14, x16, x16
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 8(x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x18, x16, -1293
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x15, x15, 53
fmax.s f17, f17, f13
csrrs x19, fflags, x0
li x20, 9
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrw x17, mcause, x20
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f17, f16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 1045
fence.i
c.mv x13, x16
fround.d f19, f20, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.wu f16, x17, rne
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 5975207717803920674
csrrc x20, mtval, x18
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x17, x20, x13
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 6(x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f20, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919062
fsw f14, 7(x11)
csrrs x16, fflags, x0
fmadd.d f19, f18, f17, f17, rdn
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x18, -1569
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 52
csrrci x20, mscratch, 17
sraiw x17, x13, 30
fmul.d f17, f20, f18, dyn
csrrs x19, fflags, x0
fminm.s f19, f18, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.subw x15, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x19, fflags, x0
c.andi x14, -8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 3(x12)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f20, f13, f15
csrrs x15, fflags, x0
c.add x16, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
feq.s x13, f18, f18
csrrs x15, fflags, x0
fsub.s f19, f17, f17, rtz
csrrs x14, fflags, x0
fsgnj.s f18, f13, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
xori x20, x14, 850
feq.d x13, f13, f19
csrrs x18, fflags, x0
fence.i
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -3283268591036019141
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x13, dscratch1, x18
lui x19, 245760
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x13, x13, x20
divuw x18, x20, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup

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