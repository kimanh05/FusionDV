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
li x13, 0x39882f56f62e4b96
li x14, 0x8bfe13bb6ee7e9e9
li x15, 0x3c0a2bf3c243fe5c
li x16, 0xf0401fd860e0027b
li x17, 0x80bb01de19adc952
li x18, 0xcd9b3270d360dd48
li x19, 0x12382bbba178fbed
li x20, 0x2b3934737738479
li x8, 0x174d67e1f7fc787a
fmv.d.x f13, x8
li x8, 0x890a1a8f95b6f5da
fmv.d.x f14, x8
li x8, 0xbe9409b0b51f5bae
fmv.d.x f15, x8
li x8, 0x9d87f34244132f52
fmv.d.x f16, x8
li x8, 0x3903d0e0f7dbb498
fmv.d.x f17, x8
li x8, 0x497840ef7dbf2dee
fmv.d.x f18, x8
li x8, 0xf530db9f41202c5f
fmv.d.x f19, x8
li x8, 0xad83d5cf38ca11c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5544e46e77ceb53a
sd x10, 0(x9)
li x10, 0x72bd2f254adb89b2
sd x10, 8(x9)
li x10, 0x161468b10c745ec
sd x10, 16(x9)
li x10, 0x7369250379c664fe
sd x10, 24(x9)
li x10, 0x7317f059e065c40a
sd x10, 32(x9)
li x10, 0x5583a288e8a47fba
sd x10, 40(x9)
li x10, 0x183184633628d1f8
sd x10, 48(x9)
li x10, 0x2732f6f42bd57a5e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919062
sd x16, 13(x12)
fence.i
fminm.s f20, f17, f17
csrrs x13, fflags, x0
fence.i
fsub.s f15, f15, f19, rtz
csrrs x15, fflags, x0
fence.i
fsgnjn.s f13, f18, f15
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, rup
csrrs x15, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 10(x9)
fence iorw, orw
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 17
mul x19, x17, x14
li x8, 2415919039
c.sw x15, 16(x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x19, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -1583019150852145930 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3107648274675405374 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f19, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919059
fsw f20, 6(x12)
csrrs x20, fflags, x0
fdiv.d f15, f16, f16, rup
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x18
fcvt.s.l f13, x14, dyn
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x16, x17, x19
li x11, 2415919034
fsd f14, 1(x11)
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 12(x9)
csrrs x19, fflags, x0
lui x19, 958464
fence.i
fmin.s f13, f14, f14
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x19, dcsr, 25
fmax.d f20, f14, f16
csrrs x17, fflags, x0
fence.i
fcvt.l.d x17, f17, rmm
csrrs x16, fflags, x0
c.and x14, x13
fcvt.s.d f18, f20, dyn
csrrs x16, fflags, x0
andi x14, x14, 1937
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 3(x11)
divu x14, x15, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fmaxm.d f17, f20, f17
csrrs x16, fflags, x0
li x2, 2415919054
c.sdsp x16, 16(sp)
xori x15, x18, -962
fcvt.s.wu f13, x19, dyn
csrrs x19, fflags, x0
li x11, 2415919072
c.lw x15, 0(x11)
fnmadd.d f15, f15, f15, f13, rtz
csrrs x19, fflags, x0
fminm.d f20, f15, f14
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f14, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -1455345454578679973 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x14, f16
csrrs x14, fflags, x0
fence.i
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 13(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x14, f13, f20
csrrs x15, fflags, x0
fsgnj.s f18, f19, f16
csrrs x14, fflags, x0
fence.i
fclass.d x17, f13
csrrs x17, fflags, x0
fle.s x15, f13, f17
csrrs x14, fflags, x0
li x11, 2415919062
c.sd x15, 0(x11)
li x11, 2415919070
fld f20, 10(x11)
csrrs x16, fflags, x0
c.srli x14, 7
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
li x14, 4854081628114836323
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x17, dscratch0, x14
mulw x15, x16, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3645984957 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1033330579 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x13, x18
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 1(x11)
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x15, x17, 48
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 35
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x15
sll x13, x14, x16
c.lui x16, 0xfffe4
csrrci x15, dpc, 4
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
addw x15, x14, x17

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