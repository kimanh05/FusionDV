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
li x13, 0x296caf3d4c6fa634
li x14, 0x15cf8341919abb4f
li x15, 0x1a7e9e9f57ff6595
li x16, 0x5cb331eedbb17ab5
li x17, 0x385c7d12504b2944
li x18, 0x8dc831fc3e463ff2
li x19, 0x4296eecf887f24e5
li x20, 0x6fe34b5783b42c00
li x8, 0xbfce4282035d0fb6
fmv.d.x f13, x8
li x8, 0x56256085428196c7
fmv.d.x f14, x8
li x8, 0x2e21157fba3e1785
fmv.d.x f15, x8
li x8, 0xfc4135d984e9151c
fmv.d.x f16, x8
li x8, 0xf3e71893075f8f84
fmv.d.x f17, x8
li x8, 0xb08792f5ee3402a5
fmv.d.x f18, x8
li x8, 0x662caa68c8b140b4
fmv.d.x f19, x8
li x8, 0x5f03c6f8f8400e94
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf78cd8c87f6617ff
sd x10, 0(x9)
li x10, 0x1cfb07b1d7747fcf
sd x10, 8(x9)
li x10, 0xe39c2581d19ee348
sd x10, 16(x9)
li x10, 0xe2293bfb3c09960
sd x10, 24(x9)
li x10, 0xee240a97face8f25
sd x10, 32(x9)
li x10, 0xc16bae2bd3919020
sd x10, 40(x9)
li x10, 0x53ee8b4ce8651e49
sd x10, 48(x9)
li x10, 0xd06afc1a6115c68a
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919064
c.ldsp x13, 8(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x19, x13, x15
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 16
remw x16, x16, x19
fltq.s x14, f16, f17
csrrs x13, fflags, x0
fence.i
sraw x17, x18, x14
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, -1372
remw x13, x20, x19
fleq.d x13, f19, f19
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
fmaxm.d f13, f17, f13
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x15, x18
addiw x16, x17, 1508
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f17, f16, f16, rdn
csrrs x18, fflags, x0
c.slli x17, 33
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x16, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x19, x15
flt.d x18, f13, f15
csrrs x15, fflags, x0
fsgnj.d f18, f18, f18
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x17
fcvt.d.lu f13, x17, rne
csrrs x18, fflags, x0
li x15, 83
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, fcsr, x15
li x8, 2415919049
fld f18, 1(x8)
csrrs x13, fflags, x0
li x8, 2415919070
c.sw x13, 16(x8)
fence.i
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 2(x12)
fcvt.d.lu f17, x14, rne
csrrs x13, fflags, x0
fcvt.d.l f17, x17, rtz
csrrs x13, fflags, x0
fcvt.d.wu f17, x18
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x19, x16, 733
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f15, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919064
c.sw x15, 4(x9)
c.sub x15, x15
c.xor x14, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x17, x19, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.s x14, f20, f20
csrrs x16, fflags, x0
fcvt.d.l f20, x19, dyn
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x14
feq.s x18, f17, f18
csrrs x16, fflags, x0
c.nop
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 0(x10)
c.ebreak
mulhu x20, x17, x15
c.li x18, -7
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919065
c.sw x15, 8(x9)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x20, x20, x17
fnmsub.d f14, f17, f19, f19, dyn
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f20, f20, f19, f15, dyn
csrrs x17, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
addw x14, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x18, x17
feq.d x17, f13, f15
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4805559616846625639 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6309699603502838538 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fltq.s x19, f14, f17
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 58
fnmsub.s f15, f14, f13, f14, rmm
csrrs x16, fflags, x0
fsub.s f13, f13, f13, rne
csrrs x16, fflags, x0
slti x13, x18, 1119
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, 27
fsgnjn.d f15, f16, f18
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x18, x14, x16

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