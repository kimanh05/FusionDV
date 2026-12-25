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
li x13, 0x2c0d1541486ff5d3
li x14, 0x2c085c0b7ce2e106
li x15, 0x4069dd5a8edf1678
li x16, 0x402eed1b0b9736ae
li x17, 0x7a049a48a80a00ef
li x18, 0x35f527c43c6e6ff0
li x19, 0x7061a305f537da83
li x20, 0x61380131761cb96f
li x8, 0x1763799ec1596593
fmv.d.x f13, x8
li x8, 0xe545bd52cac2842d
fmv.d.x f14, x8
li x8, 0xce6cb4a5b466c547
fmv.d.x f15, x8
li x8, 0x8b11eae389dcbdff
fmv.d.x f16, x8
li x8, 0x3c0874106156b490
fmv.d.x f17, x8
li x8, 0x7c9cd96110625ed3
fmv.d.x f18, x8
li x8, 0x272b6662d6a874c0
fmv.d.x f19, x8
li x8, 0x1d6c1948819fda03
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe6a3db5966581134
sd x10, 0(x9)
li x10, 0xbc0e14a8ae73108b
sd x10, 8(x9)
li x10, 0x8470ea53281ddd93
sd x10, 16(x9)
li x10, 0xe65b3c038e00a44
sd x10, 24(x9)
li x10, 0xfe6bf04695a23d2d
sd x10, 32(x9)
li x10, 0x755dcf1e1171227
sd x10, 40(x9)
li x10, 0x320d919c46933bd1
sd x10, 48(x9)
li x10, 0x5c7e82151b5cf260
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
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, 18
froundnx.d f17, f19, rtz
csrrs x14, fflags, x0
fli.s f14, 16.0
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x14, x15
c.add x13, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x15, 13
addiw x18, x19, -1811
fence.i
fcvt.wu.d x18, f16, dyn
csrrs x18, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x17, x16
fence.i
li x18, -1343469642992269933
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch0, x18
fleq.d x17, f14, f18
csrrs x15, fflags, x0
fleq.s x13, f15, f20
csrrs x20, fflags, x0
fmsub.s f19, f16, f14, f13, rtz
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x19, 0x6
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rtz
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x13
remu x20, x20, x18
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 4(x10)
fcvt.wu.d x15, f18, dyn
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x13, x13
fence.i
li x14, 5153153295711366418
csrrc x18, dscratch0, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x20, fflags, x0
fcvt.s.l f19, x17, rup
csrrs x17, fflags, x0
fence.i
li x16, 2039953819084836732
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, instret, x16
fclass.d x19, f19
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.s f15, f17
csrrs x20, fflags, x0
remu x18, x14, x18
csrrci x15, instret, 4
sllw x18, x13, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x13, x15, 1769
li x11, 2415919054
lh x14, 13(x11)
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f13, f20, f18
csrrs x13, fflags, x0
fcvt.s.lu f20, x19, rmm
csrrs x13, fflags, x0
fltq.d x18, f14, f18
csrrs x19, fflags, x0
li x8, 2415919038
sh x20, 11(x8)
fround.d f14, f16, rup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x18, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
c.addw x13, x15
li x2, 2415919035
c.ldsp x20, 8(sp)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x13, x20
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 9(x8)
fcvt.d.w f20, x17
csrrs x19, fflags, x0
remw x17, x20, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x15
fmadd.d f18, f13, f13, f15, dyn
csrrs x16, fflags, x0
fsgnj.s f13, f13, f20
csrrs x18, fflags, x0
mulhu x19, x14, x18
fminm.s f20, f18, f19
csrrs x18, fflags, x0
sraw x14, x19, x17
fcvtmod.w.d x15, f13, rtz
csrrs x18, fflags, x0
c.xor x15, x14
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 12(x12)
fround.s f16, f19, rup
csrrs x18, fflags, x0
fence.i
fence.i
fmul.d f17, f18, f14, rup
csrrs x15, fflags, x0
froundnx.s f18, f19, rup
csrrs x15, fflags, x0
remu x20, x20, x13
fmaxm.s f15, f15, f18
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x18, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x15, x20, x15
li x8, 2415919052
lb x14, 3(x8)
fleq.s x14, f18, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
flt.d x17, f14, f13
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
divuw x15, x15, x15
li x2, 2415919055
c.swsp x17, 12(sp)
c.andi x13, -5
fence.i
li x15, 124
csrrs x13, fcsr, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
fsgnj.s f14, f16, f18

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