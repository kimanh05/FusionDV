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
li x13, 0x48628e8f9ced84fe
li x14, 0xec182f90d089c19d
li x15, 0xd6e8011e893394a9
li x16, 0x2a4e00df2b572bf7
li x17, 0xed9d7c7064d1a4f3
li x18, 0x9ef6e79fafd18405
li x19, 0xb17a3974b420b1eb
li x20, 0x225fe50caa7fb48
li x8, 0x68ddfe5724634ce8
fmv.d.x f13, x8
li x8, 0xa0d3f9be52a27db5
fmv.d.x f14, x8
li x8, 0xf6105d0c93bd7e30
fmv.d.x f15, x8
li x8, 0x3b243ca27b3c6b2d
fmv.d.x f16, x8
li x8, 0xf2fc882700bf2822
fmv.d.x f17, x8
li x8, 0xd5de94b9b849345a
fmv.d.x f18, x8
li x8, 0xc09bd5949a1d46f9
fmv.d.x f19, x8
li x8, 0x17205ba0d53429ce
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcf2895d876c52b95
sd x10, 0(x9)
li x10, 0x2ff0841e23df35c1
sd x10, 8(x9)
li x10, 0x6fdbd7ef23485b03
sd x10, 16(x9)
li x10, 0x7e3d4ac033380dbb
sd x10, 24(x9)
li x10, 0x826293043ddb22d2
sd x10, 32(x9)
li x10, 0x6ce5dc1bb44e7e4f
sd x10, 40(x9)
li x10, 0xaffa345be2f6409
sd x10, 48(x9)
li x10, 0x65043b73f5bee0c7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fmaxm.s f18, f13, f14
csrrs x16, fflags, x0
sraw x13, x19, x19
fsqrt.d f13, f20, rmm
csrrs x20, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x20
remu x17, x14, x14
fmaxm.d f19, f19, f18
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x18
li x9, 2415919051
sb x15, 1(x9)
li x12, 2415919058
sd x16, 10(x12)
c.add x18, x18
li x8, 2415919072
c.lw x14, 12(x8)
fclass.d x20, f13
csrrs x14, fflags, x0
fmv.x.d x18, f19
csrrs x14, fflags, x0
fsgnjn.d f16, f20, f16
csrrs x13, fflags, x0
fmaxm.s f15, f18, f16
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x18
mulw x14, x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2202625092 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1006374921 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x19, x15, x19
fence.i
li x11, 2415919047
fsd f20, 3(x11)
csrrs x14, fflags, x0
c.li x19, -3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 0
fltq.d x14, f13, f14
csrrs x13, fflags, x0
subw x13, x17, x15
fmaxm.d f15, f19, f14
csrrs x13, fflags, x0
fmadd.d f19, f18, f15, f15, rmm
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rne
csrrs x16, fflags, x0
remw x16, x20, x13
li x9, 2415919052
c.ld x15, 0(x9)
fsgnjn.d f14, f13, f18
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 6(x11)
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fmsub.s f13, f13, f14, f14, rdn
csrrs x14, fflags, x0
c.or x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x13, x16
li x16, 5568823580400584016
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval, x16
fmadd.d f17, f13, f19, f19, rtz
csrrs x15, fflags, x0
lui x18, 483328
remu x17, x19, x16
mulh x17, x20, x13
fdiv.s f15, f15, f18, rne
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x14
c.addi16sp sp, 16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 63
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x19
fadd.s f16, f13, f19, rdn
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x14, x20, -1526
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7690137327841609799 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.s x17, f17, f20
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -29
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 44
fltq.d x20, f20, f16
csrrs x19, fflags, x0
fltq.s x14, f15, f18
csrrs x19, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 5(x11)
fence.i
and x20, x20, x20
fence.i
fnmsub.s f15, f18, f14, f19, dyn
csrrs x19, fflags, x0
fnmsub.s f18, f19, f19, f18, rne
csrrs x14, fflags, x0
li x14, -7131632460561459811
csrrs x13, mscratch, x14
li x19, 45
csrrw x17, fcsr, x19
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 11(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mulw x14, x18, x19
fle.s x13, f16, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
fcvt.lu.d x17, f15, rmm
csrrs x13, fflags, x0
li x17, 10
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x16, mcause, x17
li x8, 2415919032
fld f16, 2(x8)
csrrs x13, fflags, x0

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