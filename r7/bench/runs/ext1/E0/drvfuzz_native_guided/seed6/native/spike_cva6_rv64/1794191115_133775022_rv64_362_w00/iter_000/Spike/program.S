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
li x13, 0xb50e03f509dababf
li x14, 0x2f7ba608eb602367
li x15, 0xa1b0b09af6dd1b7b
li x16, 0x944fcd18a0eb33a7
li x17, 0x6a1563f182089a48
li x18, 0x197c67fe734c4d83
li x19, 0x55bae47c65fde477
li x20, 0xbf41e3a53a61abd5
li x8, 0x54f71b5cc3a283ef
fmv.d.x f13, x8
li x8, 0x8cbb13eb2e9af501
fmv.d.x f14, x8
li x8, 0x908a8051a2245240
fmv.d.x f15, x8
li x8, 0xf491db36e54378dd
fmv.d.x f16, x8
li x8, 0xcea500706b8422ce
fmv.d.x f17, x8
li x8, 0x7a6600444ca18d94
fmv.d.x f18, x8
li x8, 0xca5c786175433377
fmv.d.x f19, x8
li x8, 0xd6f4f768d60845e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xccff82b0c6b6c945
sd x10, 0(x9)
li x10, 0xcf4e950624e34789
sd x10, 8(x9)
li x10, 0x76ba119b959e1e97
sd x10, 16(x9)
li x10, 0xb576df45aaf05ed0
sd x10, 24(x9)
li x10, 0xcc8a538c9bd65b8e
sd x10, 32(x9)
li x10, 0x76b91b6861996234
sd x10, 40(x9)
li x10, 0xd82fd950176d4517
sd x10, 48(x9)
li x10, 0x921fdf397c182138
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
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x19, x13
c.lui x13, 0x1f
fmin.s f14, f15, f15
csrrs x17, fflags, x0
div x15, x13, x13
divu x15, x15, x19
fsgnjx.d f13, f17, f20
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f19, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x18, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f15, f19, f15, f16, dyn
csrrs x14, fflags, x0
fence.i
fmadd.d f16, f18, f14, f17, dyn
csrrs x17, fflags, x0
flt.d x16, f13, f15
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f13, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f15, f19, f19, f15, dyn
csrrs x19, fflags, x0
fsgnj.s f16, f15, f16
csrrs x13, fflags, x0
c.andi x13, 16
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 2(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, dyn
csrrs x15, fflags, x0
fleq.s x18, f17, f15
csrrs x19, fflags, x0
fcvt.d.lu f14, x19, rmm
csrrs x14, fflags, x0
fcvt.d.s f15, f16
csrrs x17, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x14, x14
fcvt.l.s x18, f13, rmm
csrrs x17, fflags, x0
xor x13, x19, x15
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 3(x9)
fence.i
fmaxm.d f18, f20, f17
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x17, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3065054260 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 247537103 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x20, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x16
li x11, 2415919033
c.sw x15, 16(x11)
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, dyn
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
fleq.d x17, f18, f19
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x17
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x15, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x16
divuw x16, x18, x20
feq.d x17, f14, f14
csrrs x18, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, -14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x19, x13
fence.i
fcvt.s.wu f14, x18, rup
csrrs x16, fflags, x0
li x12, 2415919065
lb x18, 11(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, rdn
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, 22
c.xor x14, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, rne
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919072
sh x20, 14(x12)
fence.i
froundnx.s f18, f19, rmm
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fmaxm.d f16, f16, f18
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 22
fence.i
and x13, x13, x16
mul x14, x13, x14
csrrwi x19, dcsr, 12
fcvt.d.lu f15, x13, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 8741407921762770477
csrrs x17, mtval, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x15
fcvt.d.s f19, f19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x14, x14, x14
feq.s x15, f20, f16
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup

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