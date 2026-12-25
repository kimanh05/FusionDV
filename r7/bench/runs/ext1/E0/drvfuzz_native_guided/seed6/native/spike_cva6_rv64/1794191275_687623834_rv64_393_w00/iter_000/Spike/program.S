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
li x13, 0xc901594f0a7f4708
li x14, 0x87558b4ddd481539
li x15, 0x1206090f3af1e466
li x16, 0x3a9649baa4591f19
li x17, 0xe4943a8a6342cdf1
li x18, 0x6cbce3827c32c56a
li x19, 0x3e5b092828046cc0
li x20, 0xce60489d092ed555
li x8, 0xaa2e3f1c1326d9c9
fmv.d.x f13, x8
li x8, 0xb0b42e4d7fdf5924
fmv.d.x f14, x8
li x8, 0x92d7711b2aa83e0d
fmv.d.x f15, x8
li x8, 0x53ed9f95ec58db30
fmv.d.x f16, x8
li x8, 0x21147db00e441ff
fmv.d.x f17, x8
li x8, 0x626a54b6dd8f1289
fmv.d.x f18, x8
li x8, 0x88215d8f54efe6f
fmv.d.x f19, x8
li x8, 0x8b6cd02dce49c2f9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71ed7fa037fb04fd
sd x10, 0(x9)
li x10, 0x57ce54a55fd0e04d
sd x10, 8(x9)
li x10, 0xb73adad443858bb4
sd x10, 16(x9)
li x10, 0x67a0933672f8c6e
sd x10, 24(x9)
li x10, 0x39cf9355cfa85f3
sd x10, 32(x9)
li x10, 0xd91383209e807524
sd x10, 40(x9)
li x10, 0x54b4eaf67e127bff
sd x10, 48(x9)
li x10, 0xed6a48614de688a5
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
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 0(x10)
csrrs x13, fflags, x0
fclass.d x16, f14
csrrs x15, fflags, x0
fmul.d f18, f18, f17, rup
csrrs x19, fflags, x0
fence.i
or x13, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 13(x8)
fle.d x15, f14, f13
csrrs x13, fflags, x0
slt x13, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
divu x18, x13, x17
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x18, 484
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x20, x17, -615
fltq.d x15, f18, f18
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x17, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rmm
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x18, x15, 1685
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x2, 2415919070
c.sdsp x18, 16(sp)
fle.s x16, f16, f20
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x20, x15, x16
li x9, 2415919066
c.lw x13, 4(x9)
fmul.d f15, f18, f14, rdn
csrrs x17, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fminm.d f13, f13, f14
csrrs x14, fflags, x0
li x9, 2415919053
sh x20, 8(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
c.andi x15, 0
fence.i
fcvt.d.l f20, x17, rup
csrrs x15, fflags, x0
fmadd.d f15, f13, f19, f16, dyn
csrrs x18, fflags, x0
fdiv.d f14, f20, f15, rdn
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rne
csrrs x17, fflags, x0
li x10, 2415919037
flw f13, 5(x10)
csrrs x17, fflags, x0
sraiw x18, x18, 21
c.li x19, 22
fltq.d x15, f18, f17
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
div x20, x15, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 0(x11)
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x19, x20, x16
li x10, 2415919046
sw x17, 13(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x16
slt x18, x15, x15
fcvt.w.d x13, f20, rmm
csrrs x18, fflags, x0
csrrwi x20, mtval, 7
li x2, 2415919032
c.lwsp x15, 8(sp)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
rem x20, x15, x15
fsgnjx.s f16, f20, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f13, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x20, x20, 105
fmul.d f13, f20, f19, rtz
csrrs x15, fflags, x0
c.or x13, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sraiw x18, x17, 19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x20, x16, x15
fleq.s x17, f20, f19
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3959779714 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f16, f14, f14, f17, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919042
c.ldsp x18, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, -9223372036854775808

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