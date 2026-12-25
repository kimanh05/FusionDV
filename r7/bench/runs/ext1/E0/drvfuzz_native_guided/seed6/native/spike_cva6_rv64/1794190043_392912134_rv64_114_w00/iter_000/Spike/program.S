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
li x13, 0x30c5229ad84c3968
li x14, 0x47e07f2b0a5d47c8
li x15, 0x797b2ceaf2ce4fcd
li x16, 0xb3cc2cf53b0b7507
li x17, 0x958b3f020653205c
li x18, 0x96e852f18b819579
li x19, 0xf7386380aa8fcb20
li x20, 0xb214098f3b7fa436
li x8, 0xcde325b93ae784de
fmv.d.x f13, x8
li x8, 0xd851e14a6a93054a
fmv.d.x f14, x8
li x8, 0x612846c68f8ac9bb
fmv.d.x f15, x8
li x8, 0x56a09c508cbb16cb
fmv.d.x f16, x8
li x8, 0xc9b3595c86011abb
fmv.d.x f17, x8
li x8, 0x41d060e65fe4bfc0
fmv.d.x f18, x8
li x8, 0xeefcfd7877633f27
fmv.d.x f19, x8
li x8, 0x68fd95c49d63acb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7edd878203207b39
sd x10, 0(x9)
li x10, 0xa59b7381dd0268d7
sd x10, 8(x9)
li x10, 0x60564272bab3569d
sd x10, 16(x9)
li x10, 0x6e3788b6bab53547
sd x10, 24(x9)
li x10, 0x2e15ae980547aa10
sd x10, 32(x9)
li x10, 0x5c709fc59ff2fc7e
sd x10, 40(x9)
li x10, 0x78b90f0706fb253a
sd x10, 48(x9)
li x10, 0x46e059684f8729c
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
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 9(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x14
fltq.d x13, f19, f17
csrrs x16, fflags, x0
flt.s x15, f20, f17
csrrs x19, fflags, x0
remu x18, x18, x20
li x8, 2415919038
ld x16, 10(x8)
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x14
fence.i
li x13, 5611981492630988712
csrrs x14, dscratch1, x13
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x16, -201
c.slli x14, 57
fence.i
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x18
li x8, 2415919059
fld f15, 0(x8)
csrrs x14, fflags, x0
fcvt.s.l f15, x16, dyn
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x15
fence.i
flt.d x15, f20, f16
csrrs x20, fflags, x0
fadd.s f15, f18, f18, rup
csrrs x16, fflags, x0
divu x15, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x15, x18
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x16, x18, x18
fle.d x16, f19, f18
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 16(x11)
fmul.s f13, f16, f18, rtz
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, dyn
csrrs x17, fflags, x0
fltq.s x18, f13, f16
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 12(x12)
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x20, x15, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x11)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 12(x8)
fnmsub.s f15, f17, f20, f14, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f18, f13, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919047
c.ldsp x16, 0(sp)
fence.i
fround.s f13, f13, rmm
csrrs x13, fflags, x0
addi x17, x19, 255
li x2, 2415919064
c.sdsp x18, 0(sp)
fmin.d f18, f20, f19
csrrs x14, fflags, x0
srli x15, x18, 30
fnmadd.s f13, f20, f20, f14, rtz
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f20, f15, f16
csrrs x13, fflags, x0
fence w, rw
fli.d f17, 0x1.0p-15
csrrs x20, fflags, x0
li x9, 2415919071
lbu x15, 10(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x19, -528
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f16, f14, f14, f17, dyn
csrrs x14, fflags, x0
fcvt.d.s f13, f20
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
c.srli x13, 48
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x20, x18
li x18, 1074463828
csrrc x19, dcsr, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x16
remu x20, x15, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x17, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x17
fmsub.d f17, f13, f20, f13, dyn
csrrs x16, fflags, x0
flt.s x20, f17, f14
csrrs x18, fflags, x0
fltq.s x17, f20, f20
csrrs x19, fflags, x0
fnmadd.d f15, f20, f16, f15, rmm
csrrs x20, fflags, x0
divuw x18, x15, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x15, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.d x14, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.nop
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1407006647 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1929068104 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x19, x13
li x9, 2415919060
c.lw x14, 8(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919052
c.sdsp x18, 0(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, rmm
csrrs x18, fflags, x0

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