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
li x13, 0x48386d64a2839655
li x14, 0xb993487ed69d6fa5
li x15, 0x3236605a6420955d
li x16, 0xda363ab3e666a549
li x17, 0x11a808763648f01f
li x18, 0x269e8ad133ac9a9d
li x19, 0x85d5520c13caaac1
li x20, 0x9f5faee23b7ffe83
li x8, 0x131ca137159bb8c
fmv.d.x f13, x8
li x8, 0x64091e548221bad9
fmv.d.x f14, x8
li x8, 0x46bc0420dfc149ba
fmv.d.x f15, x8
li x8, 0x40007654187cc69d
fmv.d.x f16, x8
li x8, 0x62f438bc0b3fc48c
fmv.d.x f17, x8
li x8, 0x37de64a6d88af04e
fmv.d.x f18, x8
li x8, 0x4d5e551dcee188e7
fmv.d.x f19, x8
li x8, 0x3a955529c397bb24
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa4dc7c50ba7fb5e8
sd x10, 0(x9)
li x10, 0xa39a5085371e3677
sd x10, 8(x9)
li x10, 0x8db6797796086d3d
sd x10, 16(x9)
li x10, 0x7b53af2241f42f63
sd x10, 24(x9)
li x10, 0xfc11f481b9211c4d
sd x10, 32(x9)
li x10, 0xba0be2075b0def8b
sd x10, 40(x9)
li x10, 0xe13018437134d80a
sd x10, 48(x9)
li x10, 0x68fb28aed102271b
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
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x18, 952
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x14, x18
froundnx.d f18, f15, dyn
csrrs x17, fflags, x0
addi x18, x19, 1060
divuw x20, x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2565019129 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 934929273 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrwi x17, time, 13
andi x13, x17, 801
c.srai x13, 11
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 9(x12)
csrrs x20, fflags, x0
li x16, -7103057100967919159
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval, x16
li x11, 2415919040
c.ld x14, 16(x11)
li x12, 2415919056
flw f14, 2(x12)
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f17, x16, rup
csrrs x20, fflags, x0
srliw x13, x18, 26
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x13
flt.d x19, f19, f15
csrrs x14, fflags, x0
mulhsu x19, x14, x17
fsgnjx.s f19, f20, f20
csrrs x19, fflags, x0
li x2, 2415919064
c.lwsp x18, 4(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919061
lw x20, 5(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3846300393319879629 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -1664349346840642541 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f15, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fsgnj.s f15, f16, f19
csrrs x14, fflags, x0
li x9, 2415919060
sw x19, 9(x9)
c.subw x15, x13
li x20, -9223372036854775801
csrrc x18, mcause, x20
c.srai x15, 56
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x16
mulhu x16, x15, x16
c.lui x13, 0xfffe2
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x19
fmaxm.s f13, f18, f17
csrrs x14, fflags, x0
fence.i
sll x13, x16, x17
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 13(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f20, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.l.d x15, f14, rmm
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.d.l f19, x13, rne
csrrs x17, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x15, x20
fcvt.w.d x13, f20, dyn
csrrs x15, fflags, x0
li x19, -7264738626351459108
csrrc x13, dpc, x19
fmul.s f15, f16, f16, dyn
csrrs x20, fflags, x0
fmul.s f15, f15, f19, rup
csrrs x17, fflags, x0
li x15, 53
csrrw x19, fcsr, x15
fmin.s f17, f19, f19
csrrs x14, fflags, x0
sub x17, x17, x20
fence ior, iorw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x16, f19, f20
csrrs x16, fflags, x0
fence.i
fence.tso
fleq.d x15, f15, f20
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
c.ebreak
fleq.s x13, f13, f13
csrrs x19, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 11(x10)
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 16(x11)
fence.i
xor x15, x14, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x18, 1
fleq.s x18, f20, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x19, f16, f18
csrrs x18, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.l f19, x17, rdn
csrrs x16, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 9(x9)
fltq.s x17, f20, f17
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 9(x8)
csrrs x17, fflags, x0
li x10, 2415919060
sb x19, 16(x10)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x20, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 35
fcvt.d.w f13, x17
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup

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