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
li x13, 0x1fbf2da7cc0c6375
li x14, 0x45b286f3c911791e
li x15, 0xb55414c4bf85cc0b
li x16, 0x85df0ac68598e53a
li x17, 0xe534794ac24fa72f
li x18, 0x50cc0711c14e84a8
li x19, 0x69fa33caf1e6593a
li x20, 0x2619d9ebd1e126fe
li x8, 0xc9b259aabbdbf1d6
fmv.d.x f13, x8
li x8, 0x1a90394d1afcc846
fmv.d.x f14, x8
li x8, 0x6ea53b12f8624bda
fmv.d.x f15, x8
li x8, 0x7c5aa264d34069a5
fmv.d.x f16, x8
li x8, 0xad071c2d77ecdcb5
fmv.d.x f17, x8
li x8, 0xcca9267f9b082925
fmv.d.x f18, x8
li x8, 0x68a13dc4cc70d6ba
fmv.d.x f19, x8
li x8, 0x411ab4f30ccd7bde
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf763eecb451791c
sd x10, 0(x9)
li x10, 0xec1eebb59e2140f7
sd x10, 8(x9)
li x10, 0xf3788d8acdc80de4
sd x10, 16(x9)
li x10, 0x2b913f0d58fa4b2c
sd x10, 24(x9)
li x10, 0x6268eb9211b26d1
sd x10, 32(x9)
li x10, 0x3b5dd84b2c7eaec7
sd x10, 40(x9)
li x10, 0x676173b94bd75b92
sd x10, 48(x9)
li x10, 0xc7853832915005c9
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
fmsub.d f19, f15, f17, f20, rup
csrrs x13, fflags, x0
li x2, 2415919071
c.ldsp x19, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x18, time, 2
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.w.d x17, f18, rtz
csrrs x17, fflags, x0
fence.i
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x12)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rup
csrrs x15, fflags, x0
fcvt.d.w f13, x17
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f17, nan
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x13
fli.s f15, 1.25
csrrs x15, fflags, x0
fence.i
fleq.s x19, f18, f19
csrrs x20, fflags, x0
mulh x14, x18, x15
or x20, x14, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x19, -136
fmsub.d f20, f15, f13, f18, rdn
csrrs x17, fflags, x0
fle.s x17, f19, f19
csrrs x15, fflags, x0
fmin.s f16, f19, f19
csrrs x18, fflags, x0
fsqrt.d f19, f14, rne
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x19, -1310
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 5
li x10, 2415919071
c.sd x14, 0(x10)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
fli.d f16, 0x1.0p-8
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f17, f15, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f14, f15, f16
csrrs x15, fflags, x0
fadd.s f19, f19, f20, rtz
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x10)
c.nop
fcvt.l.d x17, f20, dyn
csrrs x16, fflags, x0
fleq.d x20, f15, f20
csrrs x19, fflags, x0
li x11, 2415919061
ld x17, 12(x11)
divuw x17, x20, x17
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x15, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
div x17, x14, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sll x15, x13, x15
fleq.s x18, f20, f14
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 36
froundnx.s f13, f13, dyn
csrrs x18, fflags, x0
divw x16, x19, x17
sltiu x19, x19, 1230
fcvt.s.d f16, f17, dyn
csrrs x13, fflags, x0
fence.tso
remw x20, x14, x19
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x20, x15
fli.s f17, 0.5
csrrs x13, fflags, x0
li x2, 2415919044
c.sdsp x14, 8(sp)
fence.i
fcvt.s.d f14, f13, dyn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x16
fence.i
fmaxm.s f20, f16, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x20
fence.i
rem x14, x20, x14
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x15, x16, x16
sraiw x14, x15, 19
li x20, 1
csrrc x19, frm, x20
fmaxm.s f15, f17, f17
csrrs x13, fflags, x0
mulhu x18, x14, x13
fence.i
rem x16, x19, x20
li x8, 2415919051
fsw f19, 5(x8)
csrrs x18, fflags, x0
fmsub.s f17, f20, f18, f14, dyn
csrrs x14, fflags, x0
fcvt.d.s f13, f20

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