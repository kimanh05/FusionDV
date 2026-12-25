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
li x13, 0x470237fbdad2d76a
li x14, 0xe96933350679a184
li x15, 0xa6cbc5f41b91444f
li x16, 0xc9dadcccc02524b7
li x17, 0x1c379471a6e2e8ed
li x18, 0xededed30f89b143c
li x19, 0xecf97d5b2fe7993b
li x20, 0x58fed270d9427a75
li x8, 0xa68941ffda4c62b
fmv.d.x f13, x8
li x8, 0xe46181a8f1618266
fmv.d.x f14, x8
li x8, 0x95122d3b93db2ba6
fmv.d.x f15, x8
li x8, 0xd8061bb1d7530e87
fmv.d.x f16, x8
li x8, 0x906dfe6f4a52eeef
fmv.d.x f17, x8
li x8, 0xb3f159856c3c41f1
fmv.d.x f18, x8
li x8, 0x45c636fa3614bc33
fmv.d.x f19, x8
li x8, 0x70a4e6825daeb8f5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4088c5e39d7ea5f9
sd x10, 0(x9)
li x10, 0xb73a01e351d5edc0
sd x10, 8(x9)
li x10, 0xf4fc541b3aa28d5d
sd x10, 16(x9)
li x10, 0x2996f37d5e8b69c4
sd x10, 24(x9)
li x10, 0x4a09be329b12d343
sd x10, 32(x9)
li x10, 0x986b308759577e1
sd x10, 40(x9)
li x10, 0x7a7bee82c178889
sd x10, 48(x9)
li x10, 0x15b49b5dbdd67146
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x2, 2415919044
c.sdsp x18, 16(sp)
li x18, 2923771706593809484
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x18
li x2, 2415919061
c.lwsp x14, 8(sp)
mulw x19, x19, x16
li x13, -2164089574646721297
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, mtval, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraiw x17, x14, 22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 626071446 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 678109889 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f20, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
fcvtmod.w.d x20, f13, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sll x13, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x14, x14, 23
fle.d x15, f13, f20
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x17, x19
fmv.x.w x16, f15
csrrs x14, fflags, x0
fminm.s f17, f16, f14
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 3(x8)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 7(x10)
csrrs x16, fflags, x0
csrrci x17, fflags, 19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x17, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -28
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.srai x13, 32
mulh x16, x15, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x18, x18, -89
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x16, 39
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.s x16, f16, rne
csrrs x20, fflags, x0
li x8, 2415919043
c.sd x13, 8(x8)
fence.i
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 8(x10)
fli.d f17, 0x1.0p-8
csrrs x16, fflags, x0
divu x15, x14, x13
li x2, 2415919065
c.sdsp x15, 0(sp)
fleq.s x15, f15, f20
csrrs x18, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, 33
fmin.d f20, f13, f17
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -30
c.srli x13, 30
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x17
divw x13, x18, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x17
remw x16, x20, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x19
div x18, x16, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 47
fcvt.wu.s x15, f20, dyn
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x20, x20
fence iow, or
fmv.w.x f15, x16
csrrs x16, fflags, x0
fli.d f16, 1.0
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 14(x9)
remu x13, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x16, x20
fli.s f19, 0.4375
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x19, f14
csrrs x13, fflags, x0
srliw x13, x13, 15
csrrwi x18, dcsr, 10
fsgnjn.s f14, f15, f20
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 8
fmadd.s f14, f17, f13, f20, rne
csrrs x14, fflags, x0
mulh x14, x17, x18
fnmadd.s f20, f17, f17, f16, rup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.d x17, f16, rmm
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919054
c.ld x15, 8(x8)
xori x13, x20, -1070
fcvt.lu.s x15, f14, rne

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