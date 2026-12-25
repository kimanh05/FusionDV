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
li x13, 0x72ae8b6d7ff631e9
li x14, 0x8150e6c763b0db8c
li x15, 0x9aba70b5b86adace
li x16, 0xe3c16be75b40ce63
li x17, 0xc8e318a5ecf7afbf
li x18, 0x32cbf06019b234c9
li x19, 0xf318f634c7596623
li x20, 0x73d58df2e5fd95fa
li x8, 0x11428d043fa73f4c
fmv.d.x f13, x8
li x8, 0xf05600ce9f2e5529
fmv.d.x f14, x8
li x8, 0xb2e26a0b3ac01dd0
fmv.d.x f15, x8
li x8, 0x957d0359a1adbdae
fmv.d.x f16, x8
li x8, 0xfbbd61de2002f628
fmv.d.x f17, x8
li x8, 0xa3f17b9f8307fb73
fmv.d.x f18, x8
li x8, 0x44cb1e15362626c9
fmv.d.x f19, x8
li x8, 0x753acce2ad9bb46c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe35e409d6a859e7e
sd x10, 0(x9)
li x10, 0x8d64128ec9802e6f
sd x10, 8(x9)
li x10, 0x65d935e708fe85f8
sd x10, 16(x9)
li x10, 0x5be47721ece56b15
sd x10, 24(x9)
li x10, 0x435fbb1b88b6cccc
sd x10, 32(x9)
li x10, 0x585ddc67abbe39b6
sd x10, 40(x9)
li x10, 0x10a7117960235d9c
sd x10, 48(x9)
li x10, 0x88508d8000b9545
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 12(x9)
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 10(x11)
fence.i
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x17, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x20, -384
slli x17, x16, 37
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 4(x9)
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7531219132812433516 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -9201893004055338651 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f16, f19, f19, f17, rmm
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x20
fsub.s f17, f19, f17, rup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 25
li x2, 2415919036
c.swsp x20, 12(sp)
fsgnjn.d f18, f18, f13
csrrs x17, fflags, x0
li x2, 2415919033
c.lwsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f13, f13, f16, dyn
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x13, x20, -5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x18
fminm.s f18, f19, f18
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f16, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x13, 59
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x16, x18
c.xor x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f14, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 12(x12)
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x20, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f18, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x20
li x12, 2415919038
flw f20, 11(x12)
csrrs x17, fflags, x0
c.andi x15, 24
li x12, 2415919061
fld f17, 2(x12)
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 41
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x15, x16, x19
li x12, 2415919060
lw x16, 10(x12)
fmaxm.s f18, f17, f16
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x15, x13, x13
fleq.d x16, f19, f15
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x15
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 15(x11)
fence.i
remuw x16, x13, x16
fmax.d f20, f15, f17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f19, x14, rdn
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x16, x16
csrrsi x19, mtval2, 22
div x17, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
fmv.w.x f17, x18
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 2(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 11(x9)
fcvt.lu.d x14, f15, rmm
csrrs x13, fflags, x0
fnmsub.s f14, f18, f18, f15, rdn
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 33
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.andi x15, 28
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x16, x18, x16
li x8, 2415919058
sh x15, 15(x8)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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