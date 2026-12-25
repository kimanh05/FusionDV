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
li x13, 0x692db9c2306888f5
li x14, 0xc04d8b19a13ab11c
li x15, 0x7d31695026024c8a
li x16, 0x358d56ca031e9b68
li x17, 0xb805c51638d97e89
li x18, 0x43f24fc188a7d2d7
li x19, 0x25a79997dc2a092e
li x20, 0xa17f29f8f494deba
li x8, 0x77cebbc244931677
fmv.d.x f13, x8
li x8, 0xfe7fff8bc3c5ad19
fmv.d.x f14, x8
li x8, 0x3cda1de02e5e0810
fmv.d.x f15, x8
li x8, 0x814464de8920f994
fmv.d.x f16, x8
li x8, 0xe51ea0d21c36baf
fmv.d.x f17, x8
li x8, 0x7dd7df059641f52e
fmv.d.x f18, x8
li x8, 0x2295feb31fd24396
fmv.d.x f19, x8
li x8, 0xb8094168a6a378f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb6f2fc6a0a17e41d
sd x10, 0(x9)
li x10, 0xf018a862e3832be2
sd x10, 8(x9)
li x10, 0x1a644b9984fdff75
sd x10, 16(x9)
li x10, 0x4cf85035083f31b7
sd x10, 24(x9)
li x10, 0x36093dcc4f03ac98
sd x10, 32(x9)
li x10, 0xbcc4d7c7e0855705
sd x10, 40(x9)
li x10, 0xb489124ed0b8ee63
sd x10, 48(x9)
li x10, 0x7b3c059755c06cea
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
and x20, x20, x19
fcvt.l.d x15, f17, rdn
csrrs x13, fflags, x0
fcvtmod.w.d x16, f17, rtz
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, dyn
csrrs x17, fflags, x0
andi x15, x16, -58
divuw x15, x14, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.s x14, f13, rmm
csrrs x19, fflags, x0
c.srai x14, 59
csrrci x15, dscratch1, 13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x20, x14, x17
feq.s x18, f19, f15
csrrs x13, fflags, x0
li x11, 2415919061
lhu x13, 7(x11)
fence.i
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x18, x15, 25
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x20, x20
c.srai x15, 22
c.srli x14, 58
fli.d f15, nan
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2037438256 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fmaxm.s f16, f17, f15
csrrs x13, fflags, x0
li x9, 2415919069
sb x15, 0(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x16
fminm.d f17, f18, f20
csrrs x17, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x13, fflags, x0
div x13, x20, x13
addi x14, x16, 1175
csrrci x20, fflags, 22
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 7
fnmsub.d f15, f16, f16, f20, dyn
csrrs x17, fflags, x0
c.add x20, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 7(x10)
csrrs x15, fflags, x0
sltu x18, x15, x16
fminm.d f18, f13, f20
csrrs x18, fflags, x0
li x12, 2415919058
c.ld x14, 8(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x17, x19, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, 16
fadd.s f18, f17, f20, rup
csrrs x14, fflags, x0
fmv.d.x f16, x17
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f14, f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x18, 1585
fence.tso
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, dyn
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 9
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x13
sltiu x20, x13, 159
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
froundnx.d f17, f13, rne
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x14, 3
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 2(x10)
fence.i
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x19
li x10, 2415919064
flw f20, 1(x10)
csrrs x20, fflags, x0
fence.i
fence.i
c.addi x15, 16
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x13, x16
mulw x14, x19, x13
fcvt.s.w f16, x20, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2178517730 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2445615492 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x13
fleq.s x17, f16, f13
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x15
fli.d f14, 0.5
csrrs x14, fflags, x0
and x20, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x14, x13, x16
feq.d x19, f19, f16
csrrs x18, fflags, x0
li x2, 2415919034
c.lwsp x14, 12(sp)
fcvt.d.wu f16, x17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.s f17, f14, f14
csrrs x20, fflags, x0
csrrci x16, mcause, 20
li x12, 2415919038
lwu x18, 6(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
mulhsu x15, x19, x17
li x13, -1 # SDModel boundary_value: integer boundary operand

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