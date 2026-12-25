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
li x13, 0xeaa1ba0a95234045
li x14, 0x34de5adfa250537b
li x15, 0x6799780db9343d4
li x16, 0x6e5e91bfcb330dc
li x17, 0x16e49c47b61a86d0
li x18, 0x98221467e7f0d031
li x19, 0x6134395588105009
li x20, 0xfb94ec42023b3d44
li x8, 0xfb29197989308c62
fmv.d.x f13, x8
li x8, 0x7ab3ad80f65f5fab
fmv.d.x f14, x8
li x8, 0x5ea48da6bcad3194
fmv.d.x f15, x8
li x8, 0x941b065e5cf7976c
fmv.d.x f16, x8
li x8, 0xad2c9535e56f3ece
fmv.d.x f17, x8
li x8, 0xbbff78611b17b22c
fmv.d.x f18, x8
li x8, 0x80a6f855fdde4447
fmv.d.x f19, x8
li x8, 0xb88ba0f54e868efb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x57ddf773120f1fd0
sd x10, 0(x9)
li x10, 0x978f754d2d10690d
sd x10, 8(x9)
li x10, 0x1093d74e1193b9aa
sd x10, 16(x9)
li x10, 0x1a5ad69a077942d2
sd x10, 24(x9)
li x10, 0xda8e68f991821c38
sd x10, 32(x9)
li x10, 0xcf637043a574b9b5
sd x10, 40(x9)
li x10, 0xf3425614ef424a21
sd x10, 48(x9)
li x10, 0x1805ebed99276999
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x14, x17, x17
remw x14, x16, x13
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x17
fminm.d f17, f16, f14
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, rup
csrrs x17, fflags, x0
li x16, 1124666708
csrrc x15, dcsr, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x18, fflags, x0
fence.i
csrrci x17, dscratch1, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
and x13, x19, x14
fmadd.s f16, f20, f14, f16, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.s f14, f17, dyn
csrrs x15, fflags, x0
fltq.s x18, f14, f19
csrrs x15, fflags, x0
sltiu x18, x19, -1902
csrrwi x13, dscratch1, 14
sraiw x19, x15, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x19, x17, x16
fmadd.d f17, f13, f15, f16, rne
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x13, x20
fence.i
fsgnjx.d f17, f19, f13
csrrs x17, fflags, x0
lui x19, 135168
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x17
fmv.w.x f14, x17
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xor x13, x15, x13
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x17, x19
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x15
li x2, 2415919071
c.lwsp x19, 4(sp)
c.nop
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
and x19, x18, x17
fli.d f14, 0.625
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 2(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x14
feq.s x13, f20, f13
csrrs x18, fflags, x0
fclass.s x17, f20
csrrs x14, fflags, x0
c.srai x15, 13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f20, f19, f19, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919062
flw f15, 6(x10)
csrrs x16, fflags, x0
li x9, 2415919055
sd x15, 0(x9)
fnmsub.s f13, f16, f15, f15, dyn
csrrs x15, fflags, x0
fence.i
fclass.s x20, f13
csrrs x20, fflags, x0
fence.i
fence.i
fli.d f15, 0.25
csrrs x16, fflags, x0
mulhu x17, x18, x17
fcvt.s.lu f15, x20, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x17
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x20, f14, f16
csrrs x16, fflags, x0
fle.s x17, f18, f19
csrrs x19, fflags, x0
c.lui x16, 0xfffe8
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
c.li x15, -22
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -12
li x2, 2415919066
c.lwsp x18, 0(sp)
fsqrt.d f15, f15, rtz
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 23
fcvt.w.d x19, f18, dyn
csrrs x17, fflags, x0
fdiv.s f17, f20, f20, rtz
csrrs x16, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x2, 2415919035
c.ldsp x16, 8(sp)
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x19, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x15
flt.d x17, f13, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srai x20, x16, 33
c.add x14, x20
sllw x19, x19, x13
fmul.d f18, f13, f19, rtz
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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