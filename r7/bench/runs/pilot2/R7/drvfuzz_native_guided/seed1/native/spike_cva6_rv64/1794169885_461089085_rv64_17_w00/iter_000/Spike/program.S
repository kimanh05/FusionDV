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
li x13, 0x963e440ed581064f
li x14, 0x600fd0eb2b8ba3bb
li x15, 0x4fc8b986b652152d
li x16, 0x8f6d84903b44591c
li x17, 0xc4428fa9ce8f881a
li x18, 0x3060c4867f4077fb
li x19, 0x1935d307ff422b1b
li x20, 0x42936bd45d4d4a24
li x8, 0x931de9fa9b0a9bbe
fmv.d.x f13, x8
li x8, 0x569c1ad0f7807168
fmv.d.x f14, x8
li x8, 0xd22f949aa8c669c2
fmv.d.x f15, x8
li x8, 0x42e90ea15261c99e
fmv.d.x f16, x8
li x8, 0xd19e50e63e75f7b3
fmv.d.x f17, x8
li x8, 0xaa95f870228218df
fmv.d.x f18, x8
li x8, 0x2b03150e44d90d0d
fmv.d.x f19, x8
li x8, 0x8760db3ba00a3cd9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c5c59c37d5a29ca
sd x10, 0(x9)
li x10, 0xfe176a55b035e8ed
sd x10, 8(x9)
li x10, 0xba01ce69383af89a
sd x10, 16(x9)
li x10, 0x2f565aa9438cec1a
sd x10, 24(x9)
li x10, 0x3f2c4a3c3a15c178
sd x10, 32(x9)
li x10, 0xce5ca6099c79c0fa
sd x10, 40(x9)
li x10, 0xc1f32b6a2ad2a6d9
sd x10, 48(x9)
li x10, 0xc22d45fdf3b8d770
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
li x10, 2415919051
sd x19, 7(x10)
li x9, 2415919052
fld f14, 12(x9)
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, rne
csrrs x20, fflags, x0
feq.d x16, f17, f17
csrrs x17, fflags, x0
divw x17, x15, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x8)
fnmadd.d f19, f13, f16, f16, rmm
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
fle.s x13, f19, f15
csrrs x16, fflags, x0
fsgnjx.s f13, f20, f18
csrrs x17, fflags, x0
remu x18, x17, x14
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x13
c.and x13, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x14, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 8
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f20, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srli x13, 59
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 385291704 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2469734704 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919041
c.sw x13, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919066
sw x15, 2(x10)
c.srli x13, 30
li x12, 2415919057
lhu x14, 3(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srli x15, 12
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -25
rem x20, x13, x16
remw x17, x14, x18
c.mv x13, x18
li x19, -9223372036854775806
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, mcause, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x13, -1732
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.wu f19, x18
csrrs x13, fflags, x0
fence.i
fcvt.w.s x14, f14, dyn
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.nop
fcvt.wu.s x13, f20, dyn
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rne
csrrs x16, fflags, x0
fmul.s f17, f16, f16, rdn
csrrs x14, fflags, x0
li x8, 2415919045
lhu x13, 16(x8)
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x16, x20, x20
srlw x17, x14, x13
slt x20, x17, x14
csrrci x17, fflags, 1
fsgnjx.d f19, f15, f15
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x16
fclass.s x14, f15
csrrs x17, fflags, x0
remu x14, x15, x19
remw x14, x15, x15
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 3(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.s f18, f13, f17, rne
csrrs x16, fflags, x0
fle.d x17, f14, f18
csrrs x19, fflags, x0
fence.i
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x19, x20, x14
li x11, 2415919060
sh x14, 4(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f18, f14, f13
csrrs x14, fflags, x0
fence.i
sltu x15, x20, x13
fcvt.s.w f17, x15, dyn
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
fminm.d f17, f16, f19
csrrs x19, fflags, x0
li x10, 2415919064
c.ld x13, 16(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.d f14, f16, dyn
csrrs x13, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 14(x10)
csrrs x15, fflags, x0
c.srli x15, 62
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
mulhu x15, x17, x14
rem x19, x13, x19
fmax.d f16, f20, f15
csrrs x19, fflags, x0
fmaxm.s f15, f18, f15
csrrs x18, fflags, x0
fnmadd.d f14, f19, f17, f17, dyn
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x11)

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