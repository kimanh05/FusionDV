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
li x13, 0x7931d36b6cd8320e
li x14, 0xd32f13eda5d6b66f
li x15, 0x38481837899cf29d
li x16, 0x7de298479d906e12
li x17, 0x5f3f0c9037b21b45
li x18, 0xd047077e80283658
li x19, 0xad24acdf6f63f7c2
li x20, 0x69ee4e77ac95f462
li x8, 0x9172349b9516319c
fmv.d.x f13, x8
li x8, 0x32bc7f7ecef27f24
fmv.d.x f14, x8
li x8, 0xf1b4abca69ab803b
fmv.d.x f15, x8
li x8, 0xd3f3311c175540c7
fmv.d.x f16, x8
li x8, 0x47f6d251e005fc64
fmv.d.x f17, x8
li x8, 0x557e319dd5e9c313
fmv.d.x f18, x8
li x8, 0xc2dab7735d856bce
fmv.d.x f19, x8
li x8, 0x776a615e35f1e189
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xda173a4eeae50fa5
sd x10, 0(x9)
li x10, 0xefe8692fd88e3ef1
sd x10, 8(x9)
li x10, 0xca199c8b1110f6ea
sd x10, 16(x9)
li x10, 0x5656b35aa2d7d8c1
sd x10, 24(x9)
li x10, 0x577d04b4210c4de0
sd x10, 32(x9)
li x10, 0x9c3f7edd0d71bdae
sd x10, 40(x9)
li x10, 0xe32d51d979ea0fe
sd x10, 48(x9)
li x10, 0x229187c6ad4f9093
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
fdiv.s f17, f20, f18, rtz
csrrs x16, fflags, x0
fleq.d x20, f19, f20
csrrs x18, fflags, x0
remuw x17, x13, x15
sllw x15, x20, x18
c.and x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 103140215 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1638870200 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x14, x14
srliw x13, x19, 1
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x19
fmsub.d f16, f14, f17, f18, rne
csrrs x19, fflags, x0
csrrci x15, dcsr, 14
divu x17, x13, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x20, x16, x16
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 1(x11)
csrrs x17, fflags, x0
lui x17, 471040
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 7606822279255246011 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1562281058699647600 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919046
flw f19, 3(x11)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x13, frm, 8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
srli x20, x20, 3
fdiv.d f15, f13, f15, dyn
csrrs x19, fflags, x0
li x12, 2415919070
fsw f13, 2(x12)
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f13, f13, f16, f14, dyn
csrrs x19, fflags, x0
li x2, 2415919036
c.swsp x18, 16(sp)
fmv.w.x f15, x19
csrrs x18, fflags, x0
fsgnjn.d f14, f14, f19
csrrs x19, fflags, x0
fsgnjx.s f18, f14, f19
csrrs x20, fflags, x0
c.or x13, x13
rem x18, x15, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x17, x15, 213
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
fleq.d x17, f20, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x13, x13
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 9(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 8(x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033
lhu x13, 9(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x16, dyn
csrrs x13, fflags, x0
li x12, 2415919049
fsw f19, 2(x12)
csrrs x17, fflags, x0
fence iw, iw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x14, 24
li x11, 2415919064
ld x19, 3(x11)
fence.i
li x9, 2415919041
lbu x15, 12(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fence.i
fsgnjx.d f14, f14, f14
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x20
divw x14, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x13, -1980
c.ebreak
fence.i
mul x17, x19, x14
c.nop
fence.i
srli x13, x14, 17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f16, f18, f19
csrrs x18, fflags, x0
c.sub x13, x13
mulhu x13, x16, x15
csrrci x17, dscratch0, 11
mulh x14, x17, x17
fnmsub.s f13, f17, f13, f18, rtz
csrrs x13, fflags, x0
fsgnjx.d f19, f15, f13
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x14
fence.i
fence.i
c.mv x13, x15
fsub.s f17, f18, f13, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x17, x18, x16
fminm.s f16, f16, f18
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.d x20, f13, rtz
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand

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