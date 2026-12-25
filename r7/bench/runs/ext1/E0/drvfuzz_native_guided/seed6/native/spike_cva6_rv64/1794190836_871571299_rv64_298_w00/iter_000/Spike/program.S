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
li x13, 0x3a7636ed102bb736
li x14, 0x934272331ebf0646
li x15, 0x6ed818c074f6adca
li x16, 0x74403bc9f119a642
li x17, 0x8ae021401e9fb57b
li x18, 0x96f410ba3fbef59e
li x19, 0xd90fa30613883f2e
li x20, 0x3e3696c34e38ffca
li x8, 0xe64bc43d8556bfa7
fmv.d.x f13, x8
li x8, 0xc1dff49836b36b27
fmv.d.x f14, x8
li x8, 0x7613942044155203
fmv.d.x f15, x8
li x8, 0x731ebaf88dc191a9
fmv.d.x f16, x8
li x8, 0x2bb452d1dd5dd280
fmv.d.x f17, x8
li x8, 0x854903dbbb7997ff
fmv.d.x f18, x8
li x8, 0xfcf13cab6dc28c19
fmv.d.x f19, x8
li x8, 0xa2d6922aed510e52
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3ffb11877d0f1c72
sd x10, 0(x9)
li x10, 0xe400ad0080165871
sd x10, 8(x9)
li x10, 0x6fa30d655595e844
sd x10, 16(x9)
li x10, 0xb9116a9080ffcb05
sd x10, 24(x9)
li x10, 0xf30f7df77270cd95
sd x10, 32(x9)
li x10, 0x7fccbc7d4774098d
sd x10, 40(x9)
li x10, 0xb681d55d8d3a0be0
sd x10, 48(x9)
li x10, 0x4f35002266ae1def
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
addw x13, x17, x15
fence.i
c.li x13, 19
fleq.d x19, f17, f18
csrrs x16, fflags, x0
fence.i
fminm.d f18, f15, f18
csrrs x18, fflags, x0
fcvt.s.l f18, x18, rne
csrrs x14, fflags, x0
sll x13, x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x10)
fclass.s x19, f18
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
subw x16, x14, x15
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x15
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 2(x11)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 11(x9)
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.s f17, f13
csrrs x20, fflags, x0
fle.d x13, f15, f16
csrrs x15, fflags, x0
xori x19, x14, 1930
fleq.s x16, f17, f20
csrrs x17, fflags, x0
li x11, 2415919046
lwu x16, 12(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x16
fmul.d f13, f15, f17, dyn
csrrs x16, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 15(x8)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x16, f15, f16
csrrs x16, fflags, x0
mulw x17, x19, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.s f18, f13
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 17
remw x20, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x15, x18, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fsub.s f13, f17, f17, dyn
csrrs x14, fflags, x0
fltq.d x14, f13, f13
csrrs x19, fflags, x0
divw x20, x13, x14
csrrsi x13, dscratch1, 4
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1841777373 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3479886820 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x14, 4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.or x15, x14
sraw x15, x17, x17
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x16, x20
fcvt.l.s x19, f19, dyn
csrrs x19, fflags, x0
fmadd.s f14, f18, f20, f20, dyn
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x13
c.addiw x16, 8
li x2, 2415919053
c.ldsp x20, 0(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 63
csrrwi x15, frm, 9
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x18, fflags, x0
sllw x15, x16, x20
c.subw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x13
fltq.d x15, f18, f15
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x17, x13
fsqrt.s f18, f19, rdn
csrrs x13, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, dyn
csrrs x14, fflags, x0
c.li x15, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f18, 65536.0
csrrs x19, fflags, x0
xori x19, x19, 1308
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x17
fltq.s x18, f13, f17
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
andi x13, x20, 593
fltq.d x15, f16, f17
csrrs x15, fflags, x0
mul x14, x13, x19
remw x20, x16, x14
fmin.d f20, f19, f20
csrrs x19, fflags, x0
divw x16, x20, x20
rem x13, x13, x16
fcvt.d.lu f13, x16, rne
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
mulw x16, x15, x13
li x14, 1
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x19, frm, x14
remu x18, x18, x18
srai x13, x20, 3
sltiu x20, x16, -49
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup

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