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
li x13, 0xaba77ca7c7b2cfcd
li x14, 0x38dd8cbe7dfb385e
li x15, 0x5f25ee044e04bac
li x16, 0x93f7336a29bbefd8
li x17, 0x1f8bdff068c15e6e
li x18, 0x1053d4cf4a6e5395
li x19, 0xc19a97b5c56c0e99
li x20, 0x4c3e15e878f64c8b
li x8, 0x848710d732e61ae6
fmv.d.x f13, x8
li x8, 0x87ebd1bb5178653c
fmv.d.x f14, x8
li x8, 0x7c030c010180fc90
fmv.d.x f15, x8
li x8, 0x47eab25058aa7a5e
fmv.d.x f16, x8
li x8, 0x51dde490ca3fb8b
fmv.d.x f17, x8
li x8, 0xafa6d59b1d36fb1
fmv.d.x f18, x8
li x8, 0x5fa885892a4756ee
fmv.d.x f19, x8
li x8, 0x6e606856ad93e28d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xccfedc0f60ec5b23
sd x10, 0(x9)
li x10, 0xdbc47c7f1bee1bb9
sd x10, 8(x9)
li x10, 0xea9098fc06fd1e74
sd x10, 16(x9)
li x10, 0xd3a4e0f96c9e1d33
sd x10, 24(x9)
li x10, 0x8f5e4cc59f950d94
sd x10, 32(x9)
li x10, 0xac4bc52e27e6e284
sd x10, 40(x9)
li x10, 0xcc472c93c5db5a86
sd x10, 48(x9)
li x10, 0x99a3952ec26c2883
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, -5993465014147685669
csrrs x18, dscratch1, x18
fence.i
li x8, 2415919064
lb x16, 6(x8)
c.lui x20, 0x1e
mulhsu x19, x13, x13
fcvt.d.w f20, x15
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
fdiv.d f16, f17, f13, rtz
csrrs x17, fflags, x0
fence.i
fmin.s f18, f18, f15
csrrs x14, fflags, x0
fminm.s f20, f17, f14
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x19, x19
c.slli x17, 53
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x13, x20
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srlw x20, x13, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x19
sll x19, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
and x17, x17, x14
div x14, x18, x17
fsgnjn.d f20, f15, f18
csrrs x14, fflags, x0
fcvt.d.l f18, x17, rmm
csrrs x13, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x16, 8
fence.i
li x2, 2415919041
c.ldsp x18, 0(sp)
fminm.s f18, f14, f15
csrrs x16, fflags, x0
addw x13, x13, x13
fcvt.lu.d x13, f14, dyn
csrrs x20, fflags, x0
li x2, 2415919042
c.sdsp x15, 0(sp)
fcvt.l.d x20, f19, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmv.x.d x16, f13
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x13, -464
remuw x16, x16, x15
c.or x14, x13
c.mv x14, x15
c.add x17, x20
c.mv x19, x13
mulw x16, x19, x14
flt.s x20, f14, f13
csrrs x20, fflags, x0
fli.s f20, 1.0
csrrs x20, fflags, x0
fleq.d x18, f16, f15
csrrs x18, fflags, x0
fence.i
divw x15, x20, x17
fcvt.d.s f14, f15
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x18, x15
remu x13, x20, x20
remuw x19, x20, x14
srlw x17, x13, x19
fcvt.wu.s x17, f19, dyn
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
or x18, x13, x17
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 9(x11)
csrrs x15, fflags, x0
c.lui x18, 0xffff3
fmaxm.s f17, f15, f14
csrrs x19, fflags, x0
c.addi x17, -19
c.srai x14, 60
fcvt.w.s x18, f13, rtz
csrrs x15, fflags, x0
subw x18, x19, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x16, x15, x14
li x13, 135
csrrc x19, fcsr, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x14
slti x20, x17, 285
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x19, x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.w.s x16, f20, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4596366724665708010 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fadd.s f14, f14, f18, rne
csrrs x16, fflags, x0
fleq.s x16, f20, f13
csrrs x20, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x16
fmsub.d f15, f14, f13, f13, rne
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 0(x10)
csrrs x14, fflags, x0
fsgnj.s f14, f17, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.d x15, f13, rup
csrrs x13, fflags, x0
fminm.s f20, f16, f15
csrrs x18, fflags, x0
c.li x13, -13
li x12, 2415919043
c.sw x15, 16(x12)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
fleq.d x13, f13, f16
csrrs x18, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 6(x12)
fmin.s f16, f18, f20
csrrs x16, fflags, x0
fnmsub.s f20, f20, f20, f20, rmm
csrrs x18, fflags, x0
csrrwi x13, fflags, 26
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x16, fflags, x0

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