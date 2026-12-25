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
li x13, 0xe5cd8f8cc5433412
li x14, 0x645a2fa00ee8f0ce
li x15, 0xed40b352f2c4a781
li x16, 0x470b599d6f6bcccb
li x17, 0x5381cefa65c3e43a
li x18, 0x8be9669111c98b8b
li x19, 0x95173d6aa1f05a9b
li x20, 0xf50f680b36e1003a
li x8, 0x8baf302b9683d504
fmv.d.x f13, x8
li x8, 0x53e44bbc05653943
fmv.d.x f14, x8
li x8, 0xd6c68c354d70f51d
fmv.d.x f15, x8
li x8, 0x464603fbc7df4fce
fmv.d.x f16, x8
li x8, 0xfbbff6878c4a9c14
fmv.d.x f17, x8
li x8, 0x28a745a9c57cd7c0
fmv.d.x f18, x8
li x8, 0xe6e5ebb927e8da56
fmv.d.x f19, x8
li x8, 0x81348ac08d2dcbbd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3a49124a6d82c53d
sd x10, 0(x9)
li x10, 0x70e10d4c376cdd02
sd x10, 8(x9)
li x10, 0x52a8c235fbd28c1e
sd x10, 16(x9)
li x10, 0xe276674c87ae1fd
sd x10, 24(x9)
li x10, 0x3171f391c935c53b
sd x10, 32(x9)
li x10, 0xd7b22ee6f5c00bc0
sd x10, 40(x9)
li x10, 0x67f406cadf822b7
sd x10, 48(x9)
li x10, 0xd853880336926317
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
flt.s x18, f20, f18
csrrs x14, fflags, x0
sll x20, x20, x19
fence.i
fmaxm.d f19, f16, f19
csrrs x20, fflags, x0
li x2, 2415919059
c.swsp x19, 4(sp)
fcvt.w.s x18, f17, dyn
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 3(x11)
csrrs x16, fflags, x0
c.add x16, x20
c.or x13, x15
csrrsi x13, instret, 23
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x20, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x13, x15, 437
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x13, x18
sra x13, x19, x15
fcvt.l.d x13, f14, rdn
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x18, 1475
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f15, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.wu f20, x17, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x19, x13
mul x20, x17, x20
li x10, 2415919049
c.ld x15, 8(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x19, x20
fence.i
li x10, 2415919057
c.lw x14, 8(x10)
fcvt.lu.s x16, f17, dyn
csrrs x14, fflags, x0
c.addi16sp sp, 16
fence.i
fmv.x.w x13, f16
csrrs x17, fflags, x0
remuw x16, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f19, f15, f14, rmm
csrrs x18, fflags, x0
c.lui x15, 0x4
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x15
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x20
fminm.s f19, f17, f16
csrrs x14, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 6(x10)
li x11, 2415919049
c.sd x15, 0(x11)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 11(x8)
csrrs x17, fflags, x0
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2050382123041927328 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4506289388590059640 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
or x20, x17, x19
fence.i
fadd.s f13, f17, f16, rtz
csrrs x13, fflags, x0
fle.d x19, f14, f14
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 3(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x14, x17
c.slli x15, 57
fleq.s x16, f14, f20
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x15, x15
fleq.d x14, f18, f15
csrrs x20, fflags, x0
fence.i
fence.i
csrrci x15, mtval2, 16
flt.d x14, f18, f14
csrrs x18, fflags, x0
fmul.d f18, f20, f19, rtz
csrrs x14, fflags, x0
divw x13, x14, x15
fence.i
fmax.s f19, f16, f16
csrrs x17, fflags, x0
fadd.d f20, f16, f19, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919037
fsd f16, 15(x9)
csrrs x17, fflags, x0
fltq.s x20, f15, f13
csrrs x18, fflags, x0
fcvt.s.lu f17, x17, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919062
sb x19, 15(x11)
c.ebreak
li x12, 2415919043
sb x16, 1(x12)
fadd.s f17, f20, f14, dyn
csrrs x17, fflags, x0
slliw x17, x15, 27
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 0(sp)
c.ebreak
fcvt.d.lu f16, x13, rne
csrrs x20, fflags, x0
fnmsub.s f14, f19, f15, f17, dyn
csrrs x20, fflags, x0
li x11, 2415919063
c.ld x13, 8(x11)
fcvt.s.w f15, x20, rup
csrrs x17, fflags, x0
divw x16, x16, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
li x9, 2415919035
lh x13, 10(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x14
fence.tso
fcvt.lu.d x16, f13, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraiw x20, x16, 2
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 0(x8)
fli.d f19, 1.5
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 13(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand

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