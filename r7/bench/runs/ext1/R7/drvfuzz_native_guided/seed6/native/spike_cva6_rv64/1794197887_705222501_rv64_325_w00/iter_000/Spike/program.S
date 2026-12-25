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
li x13, 0x3a7871c48cd3c036
li x14, 0x2bc9048bf0df7fe5
li x15, 0xd7dbccfea774e0af
li x16, 0x71c4295f94f183c8
li x17, 0x9144f18852043f6
li x18, 0xe1ff98cde7d146a1
li x19, 0x3cc69712f507ea58
li x20, 0xb95be8d1c6b32baf
li x8, 0x6c4ff45d1497c771
fmv.d.x f13, x8
li x8, 0x905d27db0de19f1b
fmv.d.x f14, x8
li x8, 0xe383dd8f47b8c8f9
fmv.d.x f15, x8
li x8, 0x7a62567077066658
fmv.d.x f16, x8
li x8, 0xa261915f3accd7ec
fmv.d.x f17, x8
li x8, 0x2fe3fe8a44f9a2f5
fmv.d.x f18, x8
li x8, 0xc8497142fcf74b6
fmv.d.x f19, x8
li x8, 0xfee7b418f55942e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd6021cdd04ec50a8
sd x10, 0(x9)
li x10, 0x55dd2ab87ec8e4ff
sd x10, 8(x9)
li x10, 0xd4d6b3c2b41ce219
sd x10, 16(x9)
li x10, 0x989418a7b901069c
sd x10, 24(x9)
li x10, 0xa0e41d08fe9cd2ea
sd x10, 32(x9)
li x10, 0x3cb83d2078abf967
sd x10, 40(x9)
li x10, 0xac2e7bc934d18687
sd x10, 48(x9)
li x10, 0x5173cd5897cb380b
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
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.s f14, f16, f16
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x13, fflags, 2
fli.s f13, 0.375
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x13, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x15, 60
mul x16, x14, x13
addi x16, x20, -1620
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x14, -16
li x9, 2415919060
lbu x15, 1(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
andi x14, x14, 1746
fltq.d x19, f18, f19
csrrs x15, fflags, x0
fence.i
li x11, 2415919047
c.ld x14, 16(x11)
fence.i
fleq.d x15, f18, f16
csrrs x19, fflags, x0
li x9, 2415919048
c.ld x14, 0(x9)
c.andi x15, 22
li x8, 2415919038
fld f17, 12(x8)
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 45
fminm.s f15, f16, f20
csrrs x18, fflags, x0
li x8, 2415919060
lb x14, 10(x8)
fdiv.s f18, f18, f16, rdn
csrrs x14, fflags, x0
remuw x20, x13, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x19
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x13, fflags, x0
c.add x17, x13
fmsub.s f13, f17, f20, f13, rup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
remuw x13, x14, x19
remw x20, x14, x13
div x15, x13, x18
fence.i
flt.d x16, f17, f18
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 60
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f20, f14, f14, f18, dyn
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x17
sraw x17, x18, x18
fminm.s f20, f16, f18
csrrs x16, fflags, x0
fltq.d x15, f18, f17
csrrs x15, fflags, x0
fence.i
froundnx.s f18, f18, rne
csrrs x13, fflags, x0
fmaxm.s f14, f15, f15
csrrs x17, fflags, x0
fence.i
fli.s f20, 0x1.0p-16
csrrs x13, fflags, x0
fence.tso
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x18, x13
c.subw x14, x13
fence.tso
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x16, x16
fence.i
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x19, -1930
fminm.d f19, f15, f13
csrrs x19, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 5(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f17, f18, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x15, x19, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x11)
srai x18, x20, 15
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x20, 1103
fence.tso
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x15, x17, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fmv.w.x f13, x16
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x14, f14, rdn
csrrs x17, fflags, x0
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 0(sp)
c.subw x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.s x14, f14, rne
csrrs x19, fflags, x0
li x2, 2415919063
c.sdsp x19, 8(sp)
fcvt.lu.s x19, f20, dyn
csrrs x18, fflags, x0
li x2, 2415919050
c.ldsp x15, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 6091122102920767058 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 5165411308641128724 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x20, x19, 61
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f13, f16, f18
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x16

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