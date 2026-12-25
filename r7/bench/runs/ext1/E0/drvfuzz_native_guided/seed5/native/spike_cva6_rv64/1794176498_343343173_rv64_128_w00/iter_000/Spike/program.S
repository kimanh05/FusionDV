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
li x13, 0x5d0e6a0b4168a6a2
li x14, 0xa5e6c23b021460af
li x15, 0xcbca15dadaf71cc7
li x16, 0xa82a3445144c3850
li x17, 0x3ee18cf79119e424
li x18, 0xe827cdd96341565d
li x19, 0xbd1ef66016631942
li x20, 0x32344fd25e9d93d4
li x8, 0xe6e8a14234c1fffc
fmv.d.x f13, x8
li x8, 0x208e70b8cf786e4d
fmv.d.x f14, x8
li x8, 0x79fbcd716640ffc6
fmv.d.x f15, x8
li x8, 0xb2e93b0c7b40cafd
fmv.d.x f16, x8
li x8, 0x1f83af22e8f4b0df
fmv.d.x f17, x8
li x8, 0x4a5993092abd51a4
fmv.d.x f18, x8
li x8, 0xb45f601bcf233778
fmv.d.x f19, x8
li x8, 0x992e7e788e195b63
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc67db9b44427152d
sd x10, 0(x9)
li x10, 0xcd76eb86c0d64673
sd x10, 8(x9)
li x10, 0x7b857a5cef82948a
sd x10, 16(x9)
li x10, 0x1d098fbf22d87faa
sd x10, 24(x9)
li x10, 0x25a66a0a49ed5e8b
sd x10, 32(x9)
li x10, 0x50b6ef4b46b74905
sd x10, 40(x9)
li x10, 0xbfd8868621f32a1d
sd x10, 48(x9)
li x10, 0xe9e6754cba7083b1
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
fminm.d f19, f20, f19
csrrs x14, fflags, x0
fence.i
fadd.s f14, f14, f14, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 7(x11)
mulh x18, x20, x15
fleq.s x17, f16, f20
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x17, x18, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
fence.i
fsgnj.d f14, f15, f16
csrrs x14, fflags, x0
froundnx.d f18, f19, dyn
csrrs x15, fflags, x0
sll x15, x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x13, x19
sltiu x17, x16, 1386
addiw x16, x15, -409
fadd.d f14, f16, f15, rup
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sll x18, x14, x17
fli.s f20, 0x1.0p-15
csrrs x16, fflags, x0
fmax.d f17, f14, f20
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.d x20, f16, rtz
csrrs x13, fflags, x0
fli.s f17, 0x1.0p-4
csrrs x18, fflags, x0
li x9, 2415919034
flw f14, 15(x9)
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x16, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x13, x17
fltq.s x19, f17, f19
csrrs x13, fflags, x0
fence.i
fence.i
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x2, 2415919039
c.swsp x16, 0(sp)
fcvt.w.s x18, f15, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x17, 433
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x15
li x13, 3
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, frm, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f20, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f19, f20, f20
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x19
fcvt.d.l f13, x19, rup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
c.srli x13, 1
li x14, 0 # SDModel boundary_value: integer boundary operand
slli x19, x14, 53
li x11, 2415919050
c.sd x14, 0(x11)
fmin.d f15, f13, f20
csrrs x13, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 13(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x13, -1135
rem x16, x14, x17
li x18, 25
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x19, mcause, x18
fcvt.d.w f19, x13
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, rmm
csrrs x14, fflags, x0
fmin.s f17, f18, f18
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, rup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f13, f15, f13, f15, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x18
srai x14, x15, 17
slli x18, x16, 7
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x14, x14
li x9, 2415919064
c.sd x14, 16(x9)
fcvt.s.d f19, f15, rup
csrrs x20, fflags, x0
c.li x17, 23
divw x14, x19, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, 15
fence.i
fence.i
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mulhsu x19, x18, x13
addiw x15, x16, -103
c.andi x14, -21
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rtz
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x18, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fcvt.s.w f13, x20, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919063
c.lw x14, 4(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x18, x14, x16
div x17, x13, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
c.li x18, 5
fmaxm.d f18, f15, f17
csrrs x13, fflags, x0
fleq.s x18, f13, f15
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3023013985 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3615992587 # Pseudo instruction for data-sensitive setup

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