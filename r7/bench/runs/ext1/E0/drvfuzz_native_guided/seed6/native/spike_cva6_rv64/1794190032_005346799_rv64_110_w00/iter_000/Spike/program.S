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
li x13, 0xed53530d6d85a8fa
li x14, 0xb7b9c9eeafb68de8
li x15, 0x70415706875e2241
li x16, 0x412e24bd318da9ee
li x17, 0x72ebb6ae6cabf0c7
li x18, 0x555903ea7b18860
li x19, 0xd4e248e47f4e3818
li x20, 0xa5c26abed4b8b100
li x8, 0x923a4eee8253ecd8
fmv.d.x f13, x8
li x8, 0x8a80acb1e6f94750
fmv.d.x f14, x8
li x8, 0x935ada4289fd685b
fmv.d.x f15, x8
li x8, 0xd78785aa5573f1e1
fmv.d.x f16, x8
li x8, 0xe082f6402927ebce
fmv.d.x f17, x8
li x8, 0x1632ea0a800039f4
fmv.d.x f18, x8
li x8, 0x47b09b694c1a6cde
fmv.d.x f19, x8
li x8, 0x5e1b637e787a5e64
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9f0df8caefe01f85
sd x10, 0(x9)
li x10, 0x93856a4c72ff97de
sd x10, 8(x9)
li x10, 0x704d8af6594f4c2
sd x10, 16(x9)
li x10, 0xf0026b9f781f36b0
sd x10, 24(x9)
li x10, 0xbe445cefc040526c
sd x10, 32(x9)
li x10, 0x751f2c1d6770e3a3
sd x10, 40(x9)
li x10, 0x260b20471152dc40
sd x10, 48(x9)
li x10, 0xcd38f10a2988f39a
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
mulhu x20, x20, x18
fcvt.s.wu f14, x13, rmm
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
add x17, x19, x19
c.andi x15, 19
div x14, x20, x13
fence.i
fcvt.wu.d x19, f17, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f13, f13, f20
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 7(x9)
remw x18, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 5(x12)
csrrs x18, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x17, x15, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x20
fmin.s f18, f13, f17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f14, f15, f14, f14, rtz
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 14(x8)
fence.i
fcvt.d.lu f20, x15, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 28
fcvt.s.l f19, x19, dyn
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fence.i
fnmadd.s f16, f13, f13, f18, rne
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 38
fmaxm.s f15, f14, f15
csrrs x19, fflags, x0
fadd.s f14, f13, f18, rne
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f14, f14, f16
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 0(x8)
froundnx.s f16, f14, dyn
csrrs x15, fflags, x0
c.li x13, -31
slt x20, x16, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x14, x20, x15
fence.i
csrrwi x20, instret, 14
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x20
divw x13, x17, x15
flt.d x20, f13, f20
csrrs x16, fflags, x0
srliw x14, x20, 5
c.or x14, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rtz
csrrs x19, fflags, x0
fmaxm.s f20, f17, f13
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 1
fleq.d x14, f18, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x16, x18, x17
c.srli x14, 12
fence.i
li x12, 2415919052
c.lw x14, 0(x12)
slliw x14, x15, 8
sltiu x13, x17, -1097
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f13, f17, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f20, f16, f19
csrrs x13, fflags, x0
c.lui x16, 0xfffff
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f15, f13, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.d x20, f19, f19
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x18, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919058
c.swsp x16, 0(sp)
sltu x17, x19, x20
fence.i
c.addi x14, 21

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