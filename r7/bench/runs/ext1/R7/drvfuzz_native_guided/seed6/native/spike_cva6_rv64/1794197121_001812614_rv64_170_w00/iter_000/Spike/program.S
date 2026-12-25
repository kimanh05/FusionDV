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
li x13, 0x55bcdfcbeb7664b3
li x14, 0xd6f816267896cd7a
li x15, 0x89c21697e5d4eaef
li x16, 0xbce7936f10d8f1e1
li x17, 0x12a716f8129c8395
li x18, 0xbf319b1a005a9103
li x19, 0xf3f503e1746c1937
li x20, 0x3a9aa900d71c1f14
li x8, 0xd9202794b14a6999
fmv.d.x f13, x8
li x8, 0x19b686de9f3bea21
fmv.d.x f14, x8
li x8, 0xec0093b3e6096e5
fmv.d.x f15, x8
li x8, 0x5fb036d3ee9f641f
fmv.d.x f16, x8
li x8, 0x28cb94e204ccf184
fmv.d.x f17, x8
li x8, 0x9a439dbc09053f35
fmv.d.x f18, x8
li x8, 0x24473df3d957a7f2
fmv.d.x f19, x8
li x8, 0xb7a73c7f12b4bc3c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe14ff88bab4cce05
sd x10, 0(x9)
li x10, 0xa6cd06e2fc01936d
sd x10, 8(x9)
li x10, 0xd8f92f423f4965d6
sd x10, 16(x9)
li x10, 0xcca9279793f97901
sd x10, 24(x9)
li x10, 0x899fe2c513fdfd4e
sd x10, 32(x9)
li x10, 0xbda2c3463255f920
sd x10, 40(x9)
li x10, 0x5463227300c57888
sd x10, 48(x9)
li x10, 0xdaed9bff661a2453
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
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fminm.d f13, f15, f17
csrrs x20, fflags, x0
ori x15, x18, 66
fcvt.s.l f17, x14, rdn
csrrs x17, fflags, x0
fence.i
fsub.s f14, f18, f16, dyn
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x19
fle.d x19, f13, f20
csrrs x16, fflags, x0
mul x19, x16, x13
fence.i
c.li x16, -7
fminm.d f14, f18, f17
csrrs x14, fflags, x0
fleq.s x13, f20, f19
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 9(x12)
csrrs x19, fflags, x0
fltq.s x20, f20, f20
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x16
fence.i
li x16, 4387771399946839144
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, dpc, x16
fclass.s x15, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -1
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divw x13, x20, x14
fcvt.wu.d x14, f20, dyn
csrrs x16, fflags, x0
li x8, 2415919051
c.lw x15, 0(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x14, x18, x17
fence.i
li x8, 2415919053
fsw f19, 4(x8)
csrrs x15, fflags, x0
csrrwi x18, mscratch, 4
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919046
sd x14, 6(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, 9
mul x15, x16, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x16
fltq.d x18, f13, f20
csrrs x18, fflags, x0
fcvt.w.d x13, f20, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 8(x10)
csrrs x13, fflags, x0
srlw x13, x14, x16
fminm.d f19, f14, f18
csrrs x13, fflags, x0
fence.i
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x8, 2415919052
sh x17, 0(x8)
li x11, 2415919053
ld x15, 14(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x20
c.addw x14, x14
fcvt.d.s f17, f18
csrrs x18, fflags, x0
fence.i
fsgnj.d f16, f17, f16
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x17, fflags, x0
fle.s x15, f19, f18
csrrs x19, fflags, x0
flt.d x18, f16, f16
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x14, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, -113
divw x14, x20, x20
fsub.d f16, f15, f20, rne
csrrs x16, fflags, x0
fmv.w.x f18, x19
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, 21
lui x13, 258048
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 29
li x12, 2415919048
sw x17, 10(x12)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x19
fence w, o
flt.s x13, f16, f15
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919056
c.lwsp x17, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919048
c.sw x14, 4(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f14, f20, f14, rup
csrrs x20, fflags, x0
fsqrt.s f13, f13, rup
csrrs x13, fflags, x0
remu x19, x16, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
slli x14, x18, 24
fcvt.lu.d x17, f14, rmm
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner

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