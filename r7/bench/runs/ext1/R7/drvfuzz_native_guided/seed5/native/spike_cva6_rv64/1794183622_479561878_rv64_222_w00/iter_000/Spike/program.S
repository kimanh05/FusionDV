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
li x13, 0xa3853c1d872a2c8
li x14, 0xb3863a28529b9d74
li x15, 0x3b401eba8db0f8e1
li x16, 0xe6397da3fd88b624
li x17, 0x8249ab3d6e2fd968
li x18, 0x811bc008bcdd9ec5
li x19, 0xd220e5028b36bd57
li x20, 0xda4a66e5e208da4
li x8, 0x683986f3b4885670
fmv.d.x f13, x8
li x8, 0x228e1c490604e999
fmv.d.x f14, x8
li x8, 0xbf2a1a437bee9ac
fmv.d.x f15, x8
li x8, 0xd10116cf5acf4efd
fmv.d.x f16, x8
li x8, 0xe8bf8268709f966b
fmv.d.x f17, x8
li x8, 0x83ca5b3ba8187ec8
fmv.d.x f18, x8
li x8, 0x68de819e01f2eefe
fmv.d.x f19, x8
li x8, 0x3e662f53a5753e95
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfe363de3bbd8b93d
sd x10, 0(x9)
li x10, 0x11f69b285e7d6997
sd x10, 8(x9)
li x10, 0x7d9bfb60c0bac722
sd x10, 16(x9)
li x10, 0xcdd1950795010b39
sd x10, 24(x9)
li x10, 0x4c312f89100e0289
sd x10, 32(x9)
li x10, 0x1c4b18364ae424f1
sd x10, 40(x9)
li x10, 0xe4bb8be206afe22d
sd x10, 48(x9)
li x10, 0x4994f299f5d90fdc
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
li x12, 2415919034
fsd f15, 4(x12)
csrrs x16, fflags, x0
fnmsub.d f15, f17, f14, f17, dyn
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f14, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
divuw x14, x16, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x16
fence.i
fsqrt.s f13, f17, dyn
csrrs x15, fflags, x0
remuw x17, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919037
sd x14, 5(x10)
li x11, 2415919043
c.sd x14, 0(x11)
csrrci x17, fflags, 6
fleq.d x16, f17, f17
csrrs x15, fflags, x0
fli.s f17, 0x1.0p-4
csrrs x14, fflags, x0
sraw x14, x17, x19
fence.i
fltq.s x18, f15, f20
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, dyn
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
fnmsub.d f18, f20, f14, f14, rtz
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x20, fflags, x0
fmaxm.d f20, f15, f15
csrrs x13, fflags, x0
csrrsi x14, fcsr, 10
fnmadd.d f16, f17, f15, f15, rmm
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x16
sraw x15, x13, x17
mul x18, x19, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x13
c.mv x16, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x18, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
divuw x20, x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f19, x16, dyn
csrrs x18, fflags, x0
fleq.d x18, f18, f13
csrrs x14, fflags, x0
li x20, 0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x13, mcause, x20
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x18, x13, x20
li x10, 2415919071
c.sd x14, 16(x10)
fence.i
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 4(x11)
csrrs x17, fflags, x0
fcvt.d.l f13, x17, rtz
csrrs x20, fflags, x0
c.ebreak
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 13(x12)
mulw x14, x17, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.w x16, f19
csrrs x20, fflags, x0
li x10, 2415919041
fsw f20, 10(x10)
csrrs x18, fflags, x0
fence.i
li x8, 2415919046
lh x19, 12(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x13, x20, -1413
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x19, 247
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x9)
fence.i
flt.s x14, f17, f17
csrrs x19, fflags, x0
li x12, 2415919067
fsw f18, 4(x12)
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 26
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 8(x10)
csrrs x20, fflags, x0
fcvt.l.d x19, f19, dyn
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x20, x16, x17
fence.tso
li x12, 2415919051
flw f15, 1(x12)
csrrs x18, fflags, x0
c.sub x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x15
fmsub.s f18, f16, f14, f14, dyn
csrrs x19, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 15(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.mv x17, x19
c.nop
fcvt.s.d f20, f16, dyn
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
or x13, x14, x19
fence.i
li x11, 2415919051
c.ld x15, 0(x11)
fcvt.wu.d x20, f13, dyn
csrrs x18, fflags, x0
flt.d x13, f18, f13
csrrs x16, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
froundnx.d f17, f15, rdn
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x19, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x16, x13, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x17, 31
c.lui x17, 0xffff0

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