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
li x13, 0xffb352fcb45e299b
li x14, 0xddff75a630b4bc92
li x15, 0x3cf2d28f6b1366cf
li x16, 0xb4c6892dde0eb6db
li x17, 0xa63c529135d2e365
li x18, 0x1b9e5e71be909f06
li x19, 0xeda4367a02e07603
li x20, 0x526e2356930770b4
li x8, 0x9679b914e3b02d38
fmv.d.x f13, x8
li x8, 0x147edd58d6c0ce01
fmv.d.x f14, x8
li x8, 0x5835c6ae72b32ab9
fmv.d.x f15, x8
li x8, 0xe23a18e794dbc113
fmv.d.x f16, x8
li x8, 0x4dc71ef8c866af56
fmv.d.x f17, x8
li x8, 0x625b4a284b634637
fmv.d.x f18, x8
li x8, 0x7fe638527a44e7b0
fmv.d.x f19, x8
li x8, 0x4dd5023ebbc3cea8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfbe91f95f7669abb
sd x10, 0(x9)
li x10, 0x85c715d139a23d9f
sd x10, 8(x9)
li x10, 0x20bb3f7c94f22b0f
sd x10, 16(x9)
li x10, 0x365cadac5b172db
sd x10, 24(x9)
li x10, 0x983360fbe36cdd4c
sd x10, 32(x9)
li x10, 0xd5fb775eb72ef77
sd x10, 40(x9)
li x10, 0xda4a7c8536e29514
sd x10, 48(x9)
li x10, 0x9ded0f07fb31fe8c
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
fltq.d x13, f20, f14
csrrs x14, fflags, x0
li x2, 2415919053
c.sdsp x13, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rtz
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x18
csrrci x18, time, 13
fence r, ir
li x18, 102
csrrw x15, fcsr, x18
fence.i
li x9, 2415919041
fsw f19, 9(x9)
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x12)
li x8, 2415919044
lw x18, 6(x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
c.ebreak
fsgnj.s f18, f19, f19
csrrs x18, fflags, x0
sraw x14, x19, x20
mulw x16, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x19, f15, f19
csrrs x17, fflags, x0
mulhsu x16, x15, x20
fence.i
c.xor x13, x14
fence.i
mulw x16, x13, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 0(x11)
fence.i
c.ebreak
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x16, x17
fcvt.wu.d x14, f18, rne
csrrs x20, fflags, x0
c.srli x14, 32
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 10(x9)
li x2, 2415919058
c.ldsp x14, 8(sp)
fnmadd.s f18, f14, f15, f17, rne
csrrs x18, fflags, x0
and x20, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7435237998698597365 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1151324135141386828 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x14
li x10, 2415919041
flw f18, 1(x10)
csrrs x13, fflags, x0
c.srai x15, 46
fltq.s x14, f18, f16
csrrs x13, fflags, x0
fcvt.wu.d x13, f14, dyn
csrrs x20, fflags, x0
andi x20, x16, -918
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x18, x20
li x11, 2415919054
c.lw x14, 8(x11)
fmin.d f16, f20, f14
csrrs x15, fflags, x0
fsgnjn.d f17, f17, f19
csrrs x15, fflags, x0
fmax.d f13, f14, f15
csrrs x17, fflags, x0
fence.i
fmax.d f18, f19, f19
csrrs x15, fflags, x0
fnmsub.s f17, f13, f20, f19, rne
csrrs x18, fflags, x0
fsgnj.s f20, f15, f19
csrrs x13, fflags, x0
fcvt.w.s x13, f20, dyn
csrrs x16, fflags, x0
flt.d x14, f20, f14
csrrs x16, fflags, x0
fsgnjn.s f16, f20, f20
csrrs x14, fflags, x0
fsgnjn.s f15, f15, f16
csrrs x17, fflags, x0
froundnx.d f14, f13, dyn
csrrs x19, fflags, x0
fcvtmod.w.d x19, f13, rtz
csrrs x14, fflags, x0
fsub.d f20, f15, f18, dyn
csrrs x13, fflags, x0
csrrsi x17, cycle, 22
remu x14, x14, x15
fence.i
fle.d x20, f13, f14
csrrs x18, fflags, x0
c.srai x13, 57
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x17
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x16, x18, -985
c.li x18, 14
mulh x14, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.d f20, f14, rtz
csrrs x13, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x18, 295
fence.i
mulhu x16, x14, x14
froundnx.s f13, f15, rmm
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x20, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.s f18, f15, dyn
csrrs x13, fflags, x0
remu x13, x16, x13
c.andi x13, -18
fround.s f17, f13, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f16, f18, f18, rtz
csrrs x16, fflags, x0
ori x13, x19, -1390
div x20, x18, x16
c.ebreak
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, dyn
csrrs x18, fflags, x0
fsgnjx.d f13, f13, f19
csrrs x14, fflags, x0
c.li x15, 0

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