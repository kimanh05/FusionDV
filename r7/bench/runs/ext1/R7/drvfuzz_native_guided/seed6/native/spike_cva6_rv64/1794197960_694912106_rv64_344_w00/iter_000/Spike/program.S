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
li x13, 0x5b0042c11a2dff2a
li x14, 0xbada5f613fc9622c
li x15, 0xa831c6f91c5ec37
li x16, 0x234e8b5cb632f5c3
li x17, 0xcf896a76629649af
li x18, 0x317d740739768d3e
li x19, 0xf9151b9b70cb96c8
li x20, 0x5feaf8aec1db2147
li x8, 0x54c320b2434006ef
fmv.d.x f13, x8
li x8, 0x426714a09e4d4e56
fmv.d.x f14, x8
li x8, 0x7f3e949e3ed2fde2
fmv.d.x f15, x8
li x8, 0x8257ff9cf4dfa4bc
fmv.d.x f16, x8
li x8, 0x6a42bba0e97e7c3e
fmv.d.x f17, x8
li x8, 0x1ffdbea9b2763495
fmv.d.x f18, x8
li x8, 0x60762135998a55cf
fmv.d.x f19, x8
li x8, 0x8ac3626e7379198d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb59c06d6f2435ba2
sd x10, 0(x9)
li x10, 0x19ace212f9093bf9
sd x10, 8(x9)
li x10, 0xa793cf4160ab9402
sd x10, 16(x9)
li x10, 0x6899704980744fad
sd x10, 24(x9)
li x10, 0xd5d8cb98e87e87c8
sd x10, 32(x9)
li x10, 0xa8e0b0795b047a3
sd x10, 40(x9)
li x10, 0x80974ec483247693
sd x10, 48(x9)
li x10, 0x4b131d5c16b540b5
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
slt x17, x14, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x17
fence.i
c.ebreak
li x2, 2415919068
c.sdsp x19, 0(sp)
sltiu x19, x20, -1119
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x13
fsgnjn.d f16, f14, f20
csrrs x19, fflags, x0
mulh x15, x16, x15
c.lui x16, 0x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x19
addi x20, x14, 1660
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addiw x17, -6
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1218702460 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2025204259 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 2
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 8(x9)
divw x15, x20, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x20, fflags, x0
fnmadd.s f20, f20, f19, f14, rmm
csrrs x18, fflags, x0
fmadd.s f15, f18, f13, f16, rtz
csrrs x14, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 5(x11)
fence.i
fdiv.d f15, f19, f17, dyn
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x19
li x20, 1124209924
csrrc x19, dcsr, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
c.add x18, x20
li x8, 2415919066
fsd f15, 14(x8)
csrrs x20, fflags, x0
fmin.d f18, f15, f17
csrrs x16, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 1(x11)
fmaxm.s f18, f18, f14
csrrs x13, fflags, x0
fsub.d f15, f16, f20, rtz
csrrs x16, fflags, x0
fsgnjx.s f17, f16, f16
csrrs x15, fflags, x0
fsub.d f19, f15, f15, dyn
csrrs x16, fflags, x0
sll x20, x17, x14
add x19, x20, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x20, x15
li x10, 2415919033
fsd f13, 14(x10)
csrrs x19, fflags, x0
sra x17, x17, x17
fleq.d x20, f14, f13
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x16, x13
csrrci x13, instret, 13
fminm.d f13, f16, f17
csrrs x15, fflags, x0
divu x14, x13, x13
divu x18, x20, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 16(x9)
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rtz
csrrs x17, fflags, x0
csrrwi x17, dpc, 10
mulhu x18, x16, x17
c.addiw x20, 16
fence.i
fmadd.s f20, f19, f20, f13, rtz
csrrs x14, fflags, x0
li x12, 2415919046
lhu x20, 8(x12)
fmv.x.w x15, f13
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x19
fmadd.d f16, f20, f14, f14, rtz
csrrs x18, fflags, x0
fle.s x17, f18, f20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.l f14, x15, rne
csrrs x17, fflags, x0
fminm.s f13, f19, f19
csrrs x17, fflags, x0
addw x18, x20, x16
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 11(x10)
csrrs x20, fflags, x0
fence.i
sub x17, x15, x13
fmsub.d f16, f13, f20, f16, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x14, x15
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 12(x10)
li x12, 2415919061
lbu x14, 1(x12)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 5(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 29
divw x14, x13, x15
fcvt.d.lu f17, x18, dyn
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -31
li x11, 2415919059
c.sd x14, 16(x11)
fmul.d f19, f17, f14, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919052
sd x13, 0(x8)
c.slli x13, 24
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 21
fcvt.w.s x17, f17, rne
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