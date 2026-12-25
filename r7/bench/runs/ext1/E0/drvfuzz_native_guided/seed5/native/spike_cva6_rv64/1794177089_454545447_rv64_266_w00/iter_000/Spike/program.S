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
li x13, 0x3ae1bf357a2e09ad
li x14, 0xc25c568453d6ef61
li x15, 0x8f9e14f926af05da
li x16, 0xfe245eeee63c829a
li x17, 0x825eeb823dab140b
li x18, 0xe83ce4a3a5dea63c
li x19, 0x976c10d5de21d02c
li x20, 0x892613c6b9a2a946
li x8, 0xedf71c77cb77ebe9
fmv.d.x f13, x8
li x8, 0x3e52cd644c3e2c78
fmv.d.x f14, x8
li x8, 0xc28d78c55d5f6abe
fmv.d.x f15, x8
li x8, 0x27df8c1917b21db
fmv.d.x f16, x8
li x8, 0xed2460c6eb1bf4a2
fmv.d.x f17, x8
li x8, 0xc5355bb587557200
fmv.d.x f18, x8
li x8, 0xc0e34fe0f7693743
fmv.d.x f19, x8
li x8, 0x584b09e7b912e80f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x65a9bef3d000fba6
sd x10, 0(x9)
li x10, 0xfcced553760260e
sd x10, 8(x9)
li x10, 0xf7b45ecf4c80ade7
sd x10, 16(x9)
li x10, 0x83889816b8f279d4
sd x10, 24(x9)
li x10, 0xf607ee8ddef2936c
sd x10, 32(x9)
li x10, 0x55bf2ddb53f37308
sd x10, 40(x9)
li x10, 0xf30bc69cf7572d08
sd x10, 48(x9)
li x10, 0x67243a313d1dd370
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
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
sltiu x19, x16, -1674
fence.i
mulh x20, x16, x18
li x2, 2415919045
c.lwsp x19, 8(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 10(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
fence.i
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.d f14, f18, rup
csrrs x13, fflags, x0
li x12, 2415919057
flw f14, 11(x12)
csrrs x17, fflags, x0
c.or x15, x13
li x8, 2415919061
lh x15, 7(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x14, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x14, x14, x13
fltq.s x15, f14, f13
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, rne
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f14, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.slli x14, 46
divuw x16, x17, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rdn
csrrs x15, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 11(x10)
fcvt.w.d x17, f15, dyn
csrrs x16, fflags, x0
xori x19, x16, -392
fli.d f20, min
csrrs x15, fflags, x0
fence.i
divw x17, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
c.lui x16, 0x14
feq.d x17, f19, f13
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x16, x20, 1935
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, rmm
csrrs x15, fflags, x0
li x9, 2415919049
lw x20, 7(x9)
fence.i
fclass.s x15, f19
csrrs x15, fflags, x0
li x15, -6103140060160767672
csrrc x16, time, x15
li x8, 2415919050
lh x16, 15(x8)
sub x19, x20, x18
fclass.d x13, f14
csrrs x15, fflags, x0
fsub.d f18, f18, f19, dyn
csrrs x20, fflags, x0
feq.s x18, f15, f14
csrrs x15, fflags, x0
c.subw x13, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x13, x16, 22
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x18, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x15, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -8
fence.i
fence.i
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, dyn
csrrs x18, fflags, x0
csrrci x13, instret, 18
add x13, x14, x20
fnmsub.s f18, f14, f14, f19, rne
csrrs x19, fflags, x0
fadd.d f19, f17, f17, dyn
csrrs x18, fflags, x0
li x12, 2415919049
sd x15, 1(x12)
fmaxm.d f13, f15, f16
csrrs x17, fflags, x0
fadd.d f14, f17, f19, dyn
csrrs x15, fflags, x0
fmax.s f13, f14, f19
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, rtz
csrrs x14, fflags, x0
rem x19, x17, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x19
fmul.s f13, f19, f19, rtz
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, rup
csrrs x19, fflags, x0
c.li x17, -11
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x17, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, rmm
csrrs x17, fflags, x0
srai x20, x13, 40
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 0(sp)
c.xor x14, x15
fmv.d.x f15, x18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x15
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x16
fcvt.s.l f17, x19, dyn
csrrs x19, fflags, x0
c.lui x17, 0x6
li x2, 2415919050
c.lwsp x15, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence io, i
fsub.s f19, f20, f18, rmm
csrrs x16, fflags, x0
c.and x15, x15
remu x13, x19, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand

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