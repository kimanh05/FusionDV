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
li x13, 0x709bc30d81075994
li x14, 0xe0c0f804ef08d493
li x15, 0xdfcc2d3767e081eb
li x16, 0xc5e3155262756492
li x17, 0x1f27998eca3f02e3
li x18, 0xc956b591f771a8d8
li x19, 0x4bde9091bc88ae6a
li x20, 0xf37c7b732432324a
li x8, 0xdb95db137c75b6f7
fmv.d.x f13, x8
li x8, 0x36083fe65d8a5ada
fmv.d.x f14, x8
li x8, 0x8aa5b0bbdebb39e5
fmv.d.x f15, x8
li x8, 0x98c9c0266502b1a7
fmv.d.x f16, x8
li x8, 0x15670e3baeaf26c0
fmv.d.x f17, x8
li x8, 0x2fc11a126e773656
fmv.d.x f18, x8
li x8, 0xa9f59ec1089d76be
fmv.d.x f19, x8
li x8, 0xc402297810ca7993
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x82ad659aa6116ae3
sd x10, 0(x9)
li x10, 0x17af4cf47ae22155
sd x10, 8(x9)
li x10, 0xa768381eddcfec79
sd x10, 16(x9)
li x10, 0xf0b252c8e3e56702
sd x10, 24(x9)
li x10, 0xd20385fade467495
sd x10, 32(x9)
li x10, 0xb930e5e219098212
sd x10, 40(x9)
li x10, 0x78037d298f4c16d4
sd x10, 48(x9)
li x10, 0xe9cf45ba19858e68
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x18
fence.tso
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 14(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3883978296 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1591112760 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
divuw x20, x15, x18
c.addw x13, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x17
fli.d f20, nan
csrrs x16, fflags, x0
fmax.s f18, f19, f14
csrrs x20, fflags, x0
sllw x17, x15, x13
fsgnjn.s f17, f15, f18
csrrs x20, fflags, x0
fli.s f14, 2.5
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x13, x17, -750
fmax.s f13, f15, f17
csrrs x13, fflags, x0
slti x14, x16, -214
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.s f18, f17, f18, rtz
csrrs x14, fflags, x0
flt.s x16, f16, f18
csrrs x16, fflags, x0
feq.d x20, f20, f17
csrrs x16, fflags, x0
li x9, 2415919040
ld x20, 11(x9)
fltq.s x20, f20, f16
csrrs x15, fflags, x0
fence.i
fmadd.d f13, f13, f14, f17, dyn
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919066
lhu x16, 1(x12)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 15(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fminm.d f13, f15, f18
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x14
fmsub.s f17, f18, f18, f15, dyn
csrrs x20, fflags, x0
c.addiw x17, -23
fence.i
fle.s x15, f18, f20
csrrs x15, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 13(x12)
csrrs x15, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
csrrci x17, mtval, 11
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
fnmsub.d f13, f19, f19, f20, rdn
csrrs x15, fflags, x0
slt x13, x17, x18
rem x16, x18, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x20, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 24
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x13, x19, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.d x15, f19
csrrs x13, fflags, x0
addiw x14, x19, 1641
fleq.s x20, f15, f14
csrrs x19, fflags, x0
li x12, 2415919061
fld f15, 8(x12)
csrrs x19, fflags, x0
fadd.d f13, f18, f15, dyn
csrrs x14, fflags, x0
fle.s x13, f13, f16
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x20, x19
fcvt.d.wu f18, x15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x16, mcause, 1
sltu x18, x14, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x16
fli.s f13, 0.75
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x17
fdiv.d f19, f18, f18, rup
csrrs x13, fflags, x0
froundnx.d f19, f18, dyn
csrrs x17, fflags, x0
li x10, 2415919066
c.ld x13, 0(x10)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x14, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvtmod.w.d x19, f20, rtz
csrrs x17, fflags, x0
fence.i
c.addw x15, x15
fcvt.s.lu f18, x17, dyn
csrrs x13, fflags, x0
fclass.d x15, f17
csrrs x17, fflags, x0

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