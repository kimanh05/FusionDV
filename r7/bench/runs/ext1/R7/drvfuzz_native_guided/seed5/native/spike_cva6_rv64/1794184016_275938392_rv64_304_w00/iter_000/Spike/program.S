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
li x13, 0x14f6d5383282c2b5
li x14, 0xd8c91b56809d2b95
li x15, 0xaff5c97cd8d4f244
li x16, 0xeb25f646c012772e
li x17, 0x296d8538b01de0ee
li x18, 0x97fd18918548cfde
li x19, 0x13ec50d4a2c2eb58
li x20, 0xe9cf37b551f9e41
li x8, 0x816365edd76fcbe5
fmv.d.x f13, x8
li x8, 0x56c9347fc42c0ed4
fmv.d.x f14, x8
li x8, 0x9b222c221d6b9ace
fmv.d.x f15, x8
li x8, 0x496e94e8e615fbcc
fmv.d.x f16, x8
li x8, 0x4d7a991aab78c4be
fmv.d.x f17, x8
li x8, 0x410854d3589055b
fmv.d.x f18, x8
li x8, 0x700a7d72945e7035
fmv.d.x f19, x8
li x8, 0xe92eb7eb2ced08ec
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf21d77d9953a0bae
sd x10, 0(x9)
li x10, 0xc944a59e95d6d63d
sd x10, 8(x9)
li x10, 0x7144d048f7ad148b
sd x10, 16(x9)
li x10, 0x2a93f6d2e2350530
sd x10, 24(x9)
li x10, 0x3f86fc347f377cb5
sd x10, 32(x9)
li x10, 0x4f85d4717f1b42f9
sd x10, 40(x9)
li x10, 0x927721f8c64e246c
sd x10, 48(x9)
li x10, 0xaa6e3998b490f7a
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
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x16, f17, f18
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x15, x19, x19
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rdn
csrrs x18, fflags, x0
csrrwi x20, fflags, 15
fence.i
fmadd.s f17, f20, f20, f13, rdn
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x13
c.or x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x18, mscratch, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x18
fsub.s f15, f18, f14, rdn
csrrs x19, fflags, x0
fmv.w.x f19, x15
csrrs x18, fflags, x0
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f17, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x14, x17, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, dyn
csrrs x17, fflags, x0
fleq.d x16, f14, f15
csrrs x20, fflags, x0
fcvt.d.lu f17, x18, rtz
csrrs x16, fflags, x0
fminm.d f19, f17, f16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraiw x16, x18, 14
fmax.d f16, f20, f17
csrrs x17, fflags, x0
fmul.d f13, f17, f17, rtz
csrrs x15, fflags, x0
fadd.d f17, f20, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
mul x18, x13, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
divu x20, x20, x13
fnmsub.d f20, f14, f17, f13, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fadd.s f14, f18, f14, rmm
csrrs x15, fflags, x0
remu x20, x15, x16
fsqrt.d f17, f20, rup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
xor x15, x14, x18
mulw x20, x20, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x14
fsgnjn.d f20, f15, f15
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x14, fflags, x0
fcvt.l.d x19, f17, dyn
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x20, -851
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 4(x12)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x20
li x2, 2415919054
c.lwsp x19, 4(sp)
li x8, 2415919039
fsw f16, 9(x8)
csrrs x18, fflags, x0
c.or x15, x14
li x2, 2415919071
c.ldsp x16, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x14, f19, f13
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, 23
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
remu x17, x13, x13
subw x16, x15, x16
and x14, x14, x14
li x12, 2415919040
c.sd x13, 8(x12)
li x12, 2415919071
fld f16, 15(x12)
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x14, x20
srai x16, x13, 26
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f15, f17, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x14, f18, f13
csrrs x16, fflags, x0
divuw x20, x17, x18
li x9, 2415919057
ld x13, 1(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 44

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