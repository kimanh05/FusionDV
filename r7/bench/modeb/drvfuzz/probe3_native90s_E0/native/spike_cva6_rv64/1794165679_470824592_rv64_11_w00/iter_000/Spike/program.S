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
li x13, 0x222e5b204c4b6acc
li x14, 0x9181aaf88d6bcc2b
li x15, 0xd4894bdfb05d6d24
li x16, 0x89d1f0ce7a7f5635
li x17, 0x7aca8b270b1cd152
li x18, 0xda6f0ec36c1af2aa
li x19, 0x1c7613ee499bd861
li x20, 0x45157ed0e3817847
li x8, 0xc58bfaaf0fb59d4d
fmv.d.x f13, x8
li x8, 0x45c7f4f47483cf87
fmv.d.x f14, x8
li x8, 0x3277e2ae2f24494e
fmv.d.x f15, x8
li x8, 0x3e3ed2c5717960e1
fmv.d.x f16, x8
li x8, 0xbeca15d6ea946e60
fmv.d.x f17, x8
li x8, 0xb90d45bad22f7ba4
fmv.d.x f18, x8
li x8, 0x9721d5f3745cc0f0
fmv.d.x f19, x8
li x8, 0xbc1c6d2210dc1fc8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6ab23d8129c73202
sd x10, 0(x9)
li x10, 0x446a547608d378fd
sd x10, 8(x9)
li x10, 0x570388d342df442a
sd x10, 16(x9)
li x10, 0x55134957a5b4bd14
sd x10, 24(x9)
li x10, 0x7d77c26c3c9672ca
sd x10, 32(x9)
li x10, 0x8135ee10c2411cfe
sd x10, 40(x9)
li x10, 0xb89e84b2da7a06b5
sd x10, 48(x9)
li x10, 0x9af5ac0079a48bf5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
remuw x19, x18, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x19
sllw x17, x20, x19
c.and x13, x15
fmsub.s f15, f20, f15, f17, rne
csrrs x13, fflags, x0
fence.i
c.and x13, x15
srlw x18, x15, x14
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 2(x11)
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x10, 2415919059
lwu x18, 2(x10)
fmin.s f15, f17, f14
csrrs x15, fflags, x0
c.addiw x14, -5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.mv x19, x20
c.slli x14, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1107997520
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, dcsr, x16
fleq.s x18, f16, f14
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, dyn
csrrs x19, fflags, x0
sub x18, x18, x19
fcvt.s.lu f15, x16, rmm
csrrs x17, fflags, x0
subw x14, x17, x13
c.addiw x17, 9
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x17, 26
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4324287115320184977 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 55162362197365237 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.s f17, f13
csrrs x20, fflags, x0
fence.i
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 5(x8)
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x18, x18
csrrsi x19, dpc, 0
li x15, 156
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x13, fcsr, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, dyn
csrrs x19, fflags, x0
remw x19, x19, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919057
fld f13, 12(x10)
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x19, x20, x14
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x14
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, dyn
csrrs x18, fflags, x0
fmadd.s f14, f15, f16, f20, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f16, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x13, f13, dyn
csrrs x19, fflags, x0
fltq.s x13, f15, f14
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x13, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f16, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
remuw x14, x13, x17
mulhu x20, x16, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x19
divw x18, x15, x17
li x11, 2415919071
sw x20, 6(x11)
fsgnjx.s f17, f14, f14
csrrs x14, fflags, x0
li x9, 2415919070
sd x19, 6(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f19, f20, f14, dyn
csrrs x14, fflags, x0
fclass.d x15, f17
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rdn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x20
csrrs x20, fflags, x0
li x20, -9223372036854775782
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, mcause, x20
fmin.s f18, f14, f19
csrrs x19, fflags, x0
c.srli x15, 5
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x14, -937
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 32
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, dyn
csrrs x17, fflags, x0
fence.i
xori x14, x15, 781
li x12, 2415919038
fsd f15, 0(x12)
csrrs x18, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x17, x19
flt.s x19, f19, f17
csrrs x13, fflags, x0
c.addiw x15, -24
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 15(x12)
remuw x16, x14, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x18
li x10, 2415919036
ld x19, 4(x10)
fsgnjx.d f13, f14, f13
csrrs x16, fflags, x0
c.mv x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f13, f16, f16, f15, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i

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