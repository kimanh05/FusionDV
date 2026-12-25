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
li x13, 0xe56a0bf57365aee
li x14, 0x9947e5341994b437
li x15, 0xf5f1945270f1cc6e
li x16, 0x69bc249fe996d6de
li x17, 0x9a367c377d593ab9
li x18, 0x4bb774607b483dec
li x19, 0x66a602ef69bf62aa
li x20, 0xed1bbad7ee8f94ec
li x8, 0x7caf07c5df255a2a
fmv.d.x f13, x8
li x8, 0xf5221e552179ebd6
fmv.d.x f14, x8
li x8, 0x413e5b2f754d23dc
fmv.d.x f15, x8
li x8, 0xb4c473ded0425206
fmv.d.x f16, x8
li x8, 0x4b8b84d9ee63afbb
fmv.d.x f17, x8
li x8, 0xacb6c24c2ec0319f
fmv.d.x f18, x8
li x8, 0x91797377265d753c
fmv.d.x f19, x8
li x8, 0xd6d994c2551786c2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x28caf49dac53b7
sd x10, 0(x9)
li x10, 0x90d2eb15e1fb49c0
sd x10, 8(x9)
li x10, 0x710a649bb39e7d38
sd x10, 16(x9)
li x10, 0x47b7329d3151d615
sd x10, 24(x9)
li x10, 0xc4938fcc3612b687
sd x10, 32(x9)
li x10, 0x9d127d497cf5f632
sd x10, 40(x9)
li x10, 0x813c2ff5e31b4fa9
sd x10, 48(x9)
li x10, 0xdc133b067f66a0e6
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
fence.i
li x2, 2415919038
c.ldsp x13, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.s f18, f16, f16, rne
csrrs x17, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
li x8, 2415919069
fsw f17, 2(x8)
csrrs x13, fflags, x0
csrrsi x17, mtval, 15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x15
fminm.s f15, f16, f19
csrrs x18, fflags, x0
mulh x14, x17, x18
fsub.d f17, f19, f19, dyn
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, rtz
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x13, x20
fence.i
fdiv.s f16, f15, f20, dyn
csrrs x18, fflags, x0
fli.d f16, 16.0
csrrs x15, fflags, x0
li x9, 2415919050
fld f19, 6(x9)
csrrs x18, fflags, x0
remuw x20, x16, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x14, x14
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 10(x11)
csrrs x19, fflags, x0
fminm.s f19, f19, f15
csrrs x18, fflags, x0
csrrwi x17, mtval, 10
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f20, f17, f17
csrrs x17, fflags, x0
fsub.s f15, f19, f18, rdn
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x19, x17
mulhu x19, x17, x18
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
rem x15, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x19, x15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
li x8, 2415919067
lw x14, 11(x8)
fnmsub.s f19, f13, f13, f16, dyn
csrrs x17, fflags, x0
fence.i
addw x18, x16, x16
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x14, x15
c.srai x14, 47
c.add x18, x17
flt.d x13, f18, f16
csrrs x20, fflags, x0
feq.s x13, f16, f16
csrrs x19, fflags, x0
c.slli x13, 56
remw x18, x18, x20
fmadd.d f17, f20, f20, f13, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x14
csrrwi x14, mscratch, 18
li x9, 2415919059
c.sd x13, 8(x9)
fcvt.d.l f16, x17, rtz
csrrs x20, fflags, x0
fmv.d.x f16, x20
csrrs x16, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x20
li x12, 2415919037
sd x18, 12(x12)
srai x17, x15, 49
fcvt.wu.d x19, f20, rmm
csrrs x17, fflags, x0
fsgnjn.s f16, f14, f18
csrrs x20, fflags, x0
fleq.s x15, f19, f17
csrrs x16, fflags, x0
fence.i
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
lui x18, 221184
fle.d x13, f13, f13
csrrs x16, fflags, x0
li x12, 2415919071
c.sd x14, 0(x12)
li x12, 2415919055
flw f16, 0(x12)
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x19, x17, 1185
fence.i
fcvt.d.wu f20, x16
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x20
rem x18, x13, x20
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, -7
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x18, x19
fence.i
c.xor x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f16, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f13, x18, rmm
csrrs x13, fflags, x0
mulw x18, x18, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 14(x8)
fence.i
fclass.s x20, f17
csrrs x16, fflags, x0
fmadd.s f18, f16, f13, f17, rup
csrrs x15, fflags, x0
fmul.d f18, f20, f18, rtz
csrrs x16, fflags, x0
fmul.s f19, f15, f13, rdn
csrrs x16, fflags, x0
li x9, 2415919066
lwu x17, 6(x9)
fence.i
fmsub.s f18, f16, f19, f19, rmm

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