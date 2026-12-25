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
li x13, 0xc56f9a3fe88d93e0
li x14, 0xc4d217aaf70c91a6
li x15, 0x942dc1e965eb2389
li x16, 0xb2f9787f8d126f2
li x17, 0x2b6d46ce4d1daed4
li x18, 0x7f6fa66fcc0f4973
li x19, 0x9091a32c4d057982
li x20, 0x6cba60c306a244b2
li x8, 0x8644aabcb628b876
fmv.d.x f13, x8
li x8, 0x5cf2cc7b167c6b6d
fmv.d.x f14, x8
li x8, 0x5e933f7676c2e8d
fmv.d.x f15, x8
li x8, 0x83d46ea0bcaa92d5
fmv.d.x f16, x8
li x8, 0x874a9383a7ff5024
fmv.d.x f17, x8
li x8, 0xa3b00e1dced6ada9
fmv.d.x f18, x8
li x8, 0x27efec1d3fa2fbc4
fmv.d.x f19, x8
li x8, 0xff1615742b463170
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2ffece2965579db4
sd x10, 0(x9)
li x10, 0x46b183f9d6878d52
sd x10, 8(x9)
li x10, 0x7bb69eeee034839e
sd x10, 16(x9)
li x10, 0x49b4eeb2ca35504a
sd x10, 24(x9)
li x10, 0xac9be3de845ccec3
sd x10, 32(x9)
li x10, 0xa138b26e2e59028b
sd x10, 40(x9)
li x10, 0xe8a98202a4d10586
sd x10, 48(x9)
li x10, 0xef6584beae1b01e5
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
c.andi x15, 6
fmul.d f19, f17, f14, dyn
csrrs x18, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 6(x12)
srai x13, x18, 27
mulh x18, x19, x14
fmv.x.w x18, f14
csrrs x13, fflags, x0
fence.i
fmul.d f19, f15, f15, rtz
csrrs x17, fflags, x0
addw x20, x17, x13
fcvt.w.d x16, f19, dyn
csrrs x17, fflags, x0
fcvt.lu.s x19, f13, dyn
csrrs x17, fflags, x0
fcvt.s.l f15, x18, rup
csrrs x18, fflags, x0
c.li x19, -22
fmsub.s f13, f17, f20, f15, rup
csrrs x18, fflags, x0
fence.i
fmaxm.s f19, f17, f20
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x20
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x20
fence.i
fltq.s x18, f15, f20
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x14
slti x14, x16, -229
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x16, x14, 1079
c.and x13, x13
li x8, 2415919063
c.sw x14, 12(x8)
fltq.d x18, f20, f15
csrrs x20, fflags, x0
li x13, 1
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x13, frm, x13
fnmadd.s f20, f16, f15, f13, rtz
csrrs x16, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x17, x18
c.addiw x15, -12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
andi x16, x17, 296
c.nop
fnmadd.d f16, f13, f13, f13, dyn
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x13, x18, -1388
sub x16, x19, x20
fence.i
fmax.s f20, f14, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fnmadd.s f20, f20, f14, f16, rup
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 9(x11)
sll x20, x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6
csrrs x19, fcsr, x15
fltq.s x18, f17, f15
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f20, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f16, f14, f17, f15, dyn
csrrs x20, fflags, x0
fminm.d f17, f15, f19
csrrs x16, fflags, x0
csrrci x13, dscratch1, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x13, x14
fsgnjn.s f15, f20, f16
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x15, x18
li x2, 2415919043
c.ldsp x17, 0(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x17
c.lui x14, 0x1f
csrrwi x16, mscratch, 21
divuw x15, x17, x17
c.addiw x14, 20
c.mv x15, x16
divuw x18, x18, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 0
fnmadd.d f18, f13, f17, f16, rmm
csrrs x17, fflags, x0
div x17, x17, x14
fcvt.wu.d x19, f14, dyn
csrrs x18, fflags, x0
fnmsub.s f18, f14, f14, f20, dyn
csrrs x13, fflags, x0
xori x17, x14, -1157
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, dyn
csrrs x14, fflags, x0
remuw x18, x20, x13
li x10, 2415919058
fld f18, 11(x10)
csrrs x14, fflags, x0
csrrwi x17, mscratch, 21
c.li x19, -17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrci x19, mtval2, 28
c.xor x13, x13
fnmadd.d f17, f17, f13, f16, rup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x20
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x11)
c.mv x14, x18
mulhu x19, x18, x19
c.and x13, x13
c.and x13, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f14, 0x1.0p-15
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x14
fence.i
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 11(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand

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