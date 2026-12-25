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
li x13, 0x7159792ded4ab3f0
li x14, 0x87171f31170a4e49
li x15, 0xee0ce1d5f7a464ba
li x16, 0xd3873803c39c2539
li x17, 0x1fa0974690f1f905
li x18, 0x4cdd47b019457cd2
li x19, 0xe474ee256193ac64
li x20, 0xd1875b52b8052f87
li x8, 0x418b61cee75d2b95
fmv.d.x f13, x8
li x8, 0x3e49c0d1054fe276
fmv.d.x f14, x8
li x8, 0x33f27a308a4f9efe
fmv.d.x f15, x8
li x8, 0x6db33fe9f48d5757
fmv.d.x f16, x8
li x8, 0xbd5bc80ca3f1dfe8
fmv.d.x f17, x8
li x8, 0xf8a8ac45dc539394
fmv.d.x f18, x8
li x8, 0x9d171f7e0cec7d74
fmv.d.x f19, x8
li x8, 0x2f3aa30e6897a689
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbe313c65522f35fc
sd x10, 0(x9)
li x10, 0xa9b634ab1c5e77f0
sd x10, 8(x9)
li x10, 0x97dc211ae22b9fbd
sd x10, 16(x9)
li x10, 0xb6ecc82e44cdff75
sd x10, 24(x9)
li x10, 0xbde22bd96125d737
sd x10, 32(x9)
li x10, 0x424f49631932d790
sd x10, 40(x9)
li x10, 0xebd4e613725e2f28
sd x10, 48(x9)
li x10, 0x8403ba3f7964425a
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
li x9, 2415919066
sw x19, 3(x9)
fmv.d.x f18, x13
csrrs x14, fflags, x0
div x17, x16, x17
fence.i
div x16, x20, x20
fsgnjn.d f16, f16, f20
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x15, x13
c.addi16sp sp, 16
fle.d x19, f15, f15
csrrs x13, fflags, x0
li x2, 2415919065
c.sdsp x18, 0(sp)
fmsub.d f17, f16, f17, f13, dyn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, -17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
sraiw x19, x18, 20
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x17
divw x15, x20, x19
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x15, x16
c.addiw x20, -3
fsgnj.d f18, f15, f19
csrrs x16, fflags, x0
xori x19, x13, -1175
div x20, x20, x17
li x8, 2415919071
lh x15, 11(x8)
fltq.s x13, f13, f13
csrrs x19, fflags, x0
fmul.s f20, f20, f20, rne
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x13, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -20
feq.s x18, f18, f17
csrrs x13, fflags, x0
fnmadd.d f19, f16, f15, f19, dyn
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x17
fence.i
fmv.w.x f14, x19
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x17, x18, x20
csrrwi x17, time, 4
fleq.s x17, f13, f18
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 13
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 28
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x20, rne
csrrs x14, fflags, x0
li x11, 2415919067
c.sw x14, 4(x11)
mul x16, x19, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x14, fflags, x0
fsgnjn.s f15, f13, f13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fence.i
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f15, f20, f20, rmm
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.s x18, f20, rup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x17, fflags, x0
fcvt.s.l f13, x18, rdn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x13, 1715
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
add x19, x18, x16
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.tso
fcvt.s.l f16, x14, rtz
csrrs x19, fflags, x0
fminm.d f15, f14, f17
csrrs x19, fflags, x0
li x8, 2415919045
fsw f19, 8(x8)
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x14, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.d f16, f14, rup
csrrs x13, fflags, x0
fltq.d x20, f16, f16
csrrs x15, fflags, x0
fence.i
remw x14, x17, x16
c.nop
rem x20, x20, x18
sra x13, x18, x13
lui x19, 36864
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
fltq.s x14, f13, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f18, f14, f16
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919070
c.ld x15, 16(x9)
fmadd.d f17, f16, f15, f16, rtz
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup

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