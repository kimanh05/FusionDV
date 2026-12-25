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
li x13, 0xb89c83f9435406a0
li x14, 0x44cc124c259e5e61
li x15, 0xc9d19f921f67160c
li x16, 0x961a1f1b94a952f1
li x17, 0x74c8b3db92145458
li x18, 0xe4ba73f3e00f2ee4
li x19, 0xc90b7472faa75188
li x20, 0xbe50dea04c326352
li x8, 0xc068a44d93152f3
fmv.d.x f13, x8
li x8, 0x44165af292d49129
fmv.d.x f14, x8
li x8, 0x5998bda8fd4c7d1f
fmv.d.x f15, x8
li x8, 0x2cf304fc02793386
fmv.d.x f16, x8
li x8, 0x1be7ca2a8dcd21f5
fmv.d.x f17, x8
li x8, 0x7c77f67a50d4b98e
fmv.d.x f18, x8
li x8, 0xeb07d1d4a3dbf6c0
fmv.d.x f19, x8
li x8, 0x540b39b1063b5d4d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9d9001d70b4b9548
sd x10, 0(x9)
li x10, 0x96af87dcd45111c0
sd x10, 8(x9)
li x10, 0x72fb470bb2dad29c
sd x10, 16(x9)
li x10, 0xd02a1042d3f6d571
sd x10, 24(x9)
li x10, 0x824cf2723099acbf
sd x10, 32(x9)
li x10, 0xecb23d54631b9739
sd x10, 40(x9)
li x10, 0xf16e033f918c425
sd x10, 48(x9)
li x10, 0xb24aeb057a69adcc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 55
csrrc x15, fcsr, x17
fdiv.d f16, f16, f15, rtz
csrrs x14, fflags, x0
divw x13, x14, x17
fsgnjx.d f15, f13, f15
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.s f20, f14, rtz
csrrs x17, fflags, x0
fence.i
csrrci x19, dscratch1, 24
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, rmm
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
c.addi x17, 25
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x8)
c.or x15, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
fmaxm.d f14, f16, f13
csrrs x15, fflags, x0
fsgnjx.s f19, f19, f17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f16, f18, f13
csrrs x14, fflags, x0
fminm.s f13, f18, f18
csrrs x17, fflags, x0
lui x18, 675840
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x19, x19
feq.d x15, f13, f16
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x16
fsgnjx.s f13, f17, f17
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x18, x15
fsgnjn.d f19, f13, f16
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, -215
fence.i
divw x15, x17, x15
fminm.s f13, f19, f18
csrrs x20, fflags, x0
fsub.d f16, f18, f14, rdn
csrrs x18, fflags, x0
fmaxm.s f14, f18, f20
csrrs x20, fflags, x0
fsgnjx.d f13, f14, f13
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x14
fcvt.s.lu f16, x20, rup
csrrs x20, fflags, x0
c.subw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f16, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x19, frm, 29
c.lui x14, 0x5
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, 21
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x17
fmul.s f14, f16, f17, rdn
csrrs x14, fflags, x0
c.lui x14, 0xfffe6
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rup
csrrs x14, fflags, x0
fence.i
fence.i
fcvt.s.d f15, f14, rtz
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
subw x13, x14, x13
li x17, 18
csrrs x18, fflags, x17
fsgnj.d f15, f18, f18
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x19, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
div x14, x18, x17
c.ebreak
fltq.d x20, f17, f20
csrrs x18, fflags, x0
divuw x15, x15, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rmm
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x16, x20, x17
remuw x14, x16, x15
fcvtmod.w.d x14, f15, rtz
csrrs x18, fflags, x0
li x2, 2415919042
c.sdsp x18, 0(sp)
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
li x17, -5401693287848613472
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval, x17
sra x16, x15, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x15, x16, -698
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x15, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3612598625 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4159537841 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
subw x14, x15, x16
and x17, x19, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 30
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x16, 329
remu x14, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.s f14, f17
csrrs x14, fflags, x0
flt.s x15, f19, f19
csrrs x14, fflags, x0
fmaxm.s f19, f14, f15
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