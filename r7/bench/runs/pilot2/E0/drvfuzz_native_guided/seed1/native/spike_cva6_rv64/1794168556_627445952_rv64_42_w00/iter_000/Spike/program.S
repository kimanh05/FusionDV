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
li x13, 0x7463b8aab66a4826
li x14, 0x38b3d244da0c59ab
li x15, 0xa09637bd6f141a2b
li x16, 0x85128c25cec6a31f
li x17, 0x469ad118fda5ec1f
li x18, 0xfd125f5e266a01a1
li x19, 0xb47bb17d92efff46
li x20, 0x953fbda95d68fb99
li x8, 0x617e37b4b0c32c84
fmv.d.x f13, x8
li x8, 0xa418eb99bad5c8e9
fmv.d.x f14, x8
li x8, 0x7e67bc0e1aaa038a
fmv.d.x f15, x8
li x8, 0x1747e75b78584569
fmv.d.x f16, x8
li x8, 0x1a02ba5e074478c9
fmv.d.x f17, x8
li x8, 0x7447c797af18baa2
fmv.d.x f18, x8
li x8, 0xc8622f670f18772f
fmv.d.x f19, x8
li x8, 0x291e63b3037277a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf51f18dc8008add5
sd x10, 0(x9)
li x10, 0x9218d19d698ea295
sd x10, 8(x9)
li x10, 0x6539cf5a17c3d986
sd x10, 16(x9)
li x10, 0x2d3b828b9c191990
sd x10, 24(x9)
li x10, 0xb98710680e52c2fd
sd x10, 32(x9)
li x10, 0x29b4fd85dbadeb33
sd x10, 40(x9)
li x10, 0x4609737ac7390a81
sd x10, 48(x9)
li x10, 0x5307655581a80b0c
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
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x16
divw x13, x19, x17
fence.i
fltq.d x20, f14, f14
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x15, fflags, x0
fence.i
sllw x15, x19, x20
xori x19, x16, -1058
divuw x14, x15, x14
fcvt.l.d x14, f20, rdn
csrrs x16, fflags, x0
fcvt.l.s x13, f15, rdn
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraiw x20, x17, 8
fdiv.s f20, f13, f18, rtz
csrrs x19, fflags, x0
li x11, 2415919045
c.lw x13, 4(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f19, f19, f20
csrrs x14, fflags, x0
fmin.s f14, f16, f14
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
c.sub x14, x13
li x10, 2415919070
fsd f18, 9(x10)
csrrs x19, fflags, x0
fmv.w.x f14, x19
csrrs x13, fflags, x0
fcvt.s.d f18, f16, rmm
csrrs x16, fflags, x0
sraw x19, x14, x15
lui x17, 667648
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 31
fsgnj.d f20, f13, f18
csrrs x13, fflags, x0
divu x18, x18, x14
fcvt.w.s x19, f17, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x14, x19, x14
c.slli x13, 44
srai x16, x13, 56
fleq.s x15, f18, f20
csrrs x14, fflags, x0
c.nop
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x14, x17
sub x14, x16, x18
c.lui x13, 0xffff3
fround.s f19, f16, rne
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x18
remw x18, x19, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 20
fence.i
fltq.d x14, f14, f13
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x17, x20, x18
li x8, 2415919070
fld f14, 10(x8)
csrrs x15, fflags, x0
li x12, 2415919040
fsd f20, 7(x12)
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x13
fltq.s x17, f13, f20
csrrs x17, fflags, x0
fle.d x15, f15, f17
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x14
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 3(x9)
csrrs x16, fflags, x0
fcvt.d.wu f19, x18
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x15, x15
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
remuw x14, x17, x15
li x2, 2415919063
c.sdsp x14, 16(sp)
fmv.x.d x13, f20
csrrs x16, fflags, x0
li x10, 2415919041
flw f17, 10(x10)
csrrs x17, fflags, x0
c.xor x13, x14
fence.i
fence.i
fsqrt.d f17, f20, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x14
fcvt.l.s x14, f15, dyn
csrrs x15, fflags, x0
lui x20, 659456
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1124833044
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, dcsr, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x14, 372736
li x11, 2415919044
ld x20, 10(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f20, f13, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919051
c.sd x15, 16(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -27
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x18, x20
csrrwi x15, mtval2, 7
fnmadd.d f14, f14, f18, f16, rmm
csrrs x16, fflags, x0
fsqrt.d f20, f20, rne
csrrs x13, fflags, x0
li x12, 2415919042
lwu x16, 1(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
feq.d x20, f15, f14
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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