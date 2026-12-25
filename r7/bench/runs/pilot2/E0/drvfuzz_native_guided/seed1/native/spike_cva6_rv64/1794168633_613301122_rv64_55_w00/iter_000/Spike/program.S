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
li x13, 0x9cc6779d9447d4dc
li x14, 0xe4f0ebad4dcd9748
li x15, 0x571017f97bf6646d
li x16, 0x84f955ed893ca0fc
li x17, 0x2d351235ffb0f8e
li x18, 0x55bef5d6bf9b680c
li x19, 0x1ae4ab7d88f77072
li x20, 0x63f78a68ad9258e5
li x8, 0xaf70978e5ab87a92
fmv.d.x f13, x8
li x8, 0x4dfa0ffe617626
fmv.d.x f14, x8
li x8, 0xff6af8907a3603ec
fmv.d.x f15, x8
li x8, 0xb8274aba49bdc656
fmv.d.x f16, x8
li x8, 0xbe90e40800c078b9
fmv.d.x f17, x8
li x8, 0x720f7152a391283b
fmv.d.x f18, x8
li x8, 0x12dfdbc208f454a8
fmv.d.x f19, x8
li x8, 0x8ff0ca91288783c4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x99e63d2ae2b47f3d
sd x10, 0(x9)
li x10, 0x3903b798feb79a38
sd x10, 8(x9)
li x10, 0x3e705322fe8449c8
sd x10, 16(x9)
li x10, 0x5ee38c4a1d7831ca
sd x10, 24(x9)
li x10, 0x989f03a8115ac30b
sd x10, 32(x9)
li x10, 0xa95f33777e7d1623
sd x10, 40(x9)
li x10, 0xb1abd0e7af64247d
sd x10, 48(x9)
li x10, 0xa42e263467af40d6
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
divu x20, x16, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x18, x18, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x18, x14
sltiu x18, x17, 1534
li x11, 2415919070
lw x14, 16(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x14, 1515
csrrsi x18, time, 15
c.srai x15, 35
c.nop
slti x18, x20, -653
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x13, fflags, x0
fdiv.s f15, f17, f20, rup
csrrs x14, fflags, x0
fence.i
fnmsub.s f20, f14, f15, f13, rne
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x11, 2415919045
fld f17, 3(x11)
csrrs x15, fflags, x0
c.li x17, -10
fence.i
sltu x16, x17, x20
mul x20, x13, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rne
csrrs x17, fflags, x0
li x9, 2415919046
fsd f14, 10(x9)
csrrs x18, fflags, x0
fcvt.l.d x18, f14, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rtz
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x19, fflags, x0
remu x14, x17, x15
fmin.s f14, f18, f15
csrrs x16, fflags, x0
fle.s x14, f18, f17
csrrs x18, fflags, x0
c.subw x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x14, x15
fcvt.wu.d x14, f18, rdn
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x18
li x20, 28
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x20
li x11, 2415919058
flw f16, 14(x11)
csrrs x20, fflags, x0
li x8, 2415919061
ld x15, 13(x8)
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 10(x11)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x18, x20, x16
feq.s x14, f13, f19
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 0(x9)
csrrs x18, fflags, x0
feq.d x14, f13, f17
csrrs x17, fflags, x0
fence.i
xor x18, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x13, rup
csrrs x20, fflags, x0
fcvt.d.w f14, x16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f13, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x16, 36
mulw x20, x20, x19
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5503162899365518800 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6327993609100043009 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 31
fcvtmod.w.d x19, f13, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
froundnx.s f19, f16, rdn
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulhu x19, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f17, f13, f15
csrrs x13, fflags, x0
fnmadd.s f15, f15, f14, f17, dyn
csrrs x16, fflags, x0
divu x15, x20, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x13, x18, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2625516094 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3653927650 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x13, x14
fmadd.s f19, f15, f19, f19, rmm
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
fltq.d x13, f17, f14
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.srai x14, 11
div x13, x19, x16
sraiw x16, x20, 31
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f19, f16, rup # Post data-sensitive cleanup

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