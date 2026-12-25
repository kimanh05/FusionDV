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
li x13, 0xc2332090a49ac0f1
li x14, 0x684bd7a90cbdc35
li x15, 0x4a284dde4a54c975
li x16, 0x12121dd0fded86bd
li x17, 0x5d40e80a346989a7
li x18, 0x9d9ef2324dc34ffe
li x19, 0x376f37a9a1eb5fee
li x20, 0xea4552d25255ea30
li x8, 0x4808a8816abf851f
fmv.d.x f13, x8
li x8, 0x201ea0b03b03242d
fmv.d.x f14, x8
li x8, 0x1be71abf4773d899
fmv.d.x f15, x8
li x8, 0x2f50b268ed2c3188
fmv.d.x f16, x8
li x8, 0xaca6e539f0ee98dd
fmv.d.x f17, x8
li x8, 0x248e5830a3951028
fmv.d.x f18, x8
li x8, 0x68fbf7691230abb1
fmv.d.x f19, x8
li x8, 0x57cf09dc1d2390dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1885fdcbad99621
sd x10, 0(x9)
li x10, 0xb0c3956d3453de13
sd x10, 8(x9)
li x10, 0x71f71a057a7b24e9
sd x10, 16(x9)
li x10, 0x259364b8b2bd4100
sd x10, 24(x9)
li x10, 0xd3a792a3043004ab
sd x10, 32(x9)
li x10, 0xa2256e0343e459af
sd x10, 40(x9)
li x10, 0xc8d9c51dcbdbad2c
sd x10, 48(x9)
li x10, 0xeec65e1b5a748098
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
mulhu x19, x17, x14
c.nop
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x15, -1910
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 9(x9)
csrrs x16, fflags, x0
li x8, 2415919071
sh x16, 10(x8)
fence.i
fltq.d x20, f14, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919045
c.lwsp x18, 8(sp)
li x11, 2415919072
lwu x18, 15(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x14, x19, x20
fmul.d f20, f17, f19, rtz
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 4(x8)
c.srli x14, 60
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 31
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x17
fsgnjx.s f17, f16, f17
csrrs x16, fflags, x0
fminm.s f13, f18, f19
csrrs x14, fflags, x0
c.ebreak
fround.s f18, f20, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x19, x15, x18
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 7(x8)
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x16, x17, x17
csrrsi x18, dscratch0, 31
sllw x13, x20, x16
sllw x13, x16, x15
li x10, 2415919065
ld x14, 9(x10)
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 13
fminm.d f14, f16, f17
csrrs x14, fflags, x0
fcvt.lu.d x16, f14, rmm
csrrs x14, fflags, x0
fmadd.s f20, f14, f14, f17, rtz
csrrs x16, fflags, x0
fltq.s x14, f19, f20
csrrs x13, fflags, x0
fcvt.s.w f17, x13, dyn
csrrs x14, fflags, x0
fence.i
fmsub.s f15, f19, f17, f20, dyn
csrrs x17, fflags, x0
fcvt.w.s x20, f16, rup
csrrs x14, fflags, x0
fminm.s f16, f15, f18
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x15
fcvt.d.s f13, f14
csrrs x18, fflags, x0
fence.i
fdiv.d f19, f19, f19, dyn
csrrs x14, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x15, x17, 45
li x17, 2
csrrc x20, frm, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 18
fence.i
mulhu x18, x17, x20
fence.i
fsqrt.s f16, f19, rmm
csrrs x16, fflags, x0
fcvt.d.lu f13, x17, rmm
csrrs x16, fflags, x0
fence.i
fminm.d f17, f19, f18
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x14
fcvt.w.d x15, f19, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 288
xor x18, x18, x14
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x13
c.lui x18, 0xfffea
divuw x18, x14, x13
fdiv.s f17, f20, f17, dyn
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x16
remw x13, x13, x13
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x16, fflags, x0
srai x19, x17, 26
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x18, x14, 1162
fsub.d f17, f14, f17, dyn
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.wu f16, x20
csrrs x19, fflags, x0
sllw x17, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x20, dcsr, 11
remw x17, x16, x13
sllw x17, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f18, rtz # Post data-sensitive cleanup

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