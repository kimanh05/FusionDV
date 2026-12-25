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
li x13, 0x22340f76312bd576
li x14, 0xf047834af9b7bf31
li x15, 0xe29a9406866450e0
li x16, 0x76eb62c783236e6d
li x17, 0xe2c6c255a37a94d8
li x18, 0xf7772510e86fd1f
li x19, 0xfe32034bfde730a5
li x20, 0x64029ab66c48a0ac
li x8, 0x8f38189404c61c5e
fmv.d.x f13, x8
li x8, 0xf5709ba4ea22ab0d
fmv.d.x f14, x8
li x8, 0x8bc1f57e37f0fb7a
fmv.d.x f15, x8
li x8, 0xfff5696586467a72
fmv.d.x f16, x8
li x8, 0xa5652f4342cba9c5
fmv.d.x f17, x8
li x8, 0x42fe26eb4dadf350
fmv.d.x f18, x8
li x8, 0x889d4cd69b4e0a18
fmv.d.x f19, x8
li x8, 0x907abe36f0e4fa05
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb4d2852cee5a023e
sd x10, 0(x9)
li x10, 0xb9704a02f53826ec
sd x10, 8(x9)
li x10, 0x7076136126d04051
sd x10, 16(x9)
li x10, 0x89c2c8ce59c6a8d1
sd x10, 24(x9)
li x10, 0x44bffd169b288b07
sd x10, 32(x9)
li x10, 0x513c782bafe5287a
sd x10, 40(x9)
li x10, 0xd7582b2b219bee7d
sd x10, 48(x9)
li x10, 0x832cda3c21c50ed1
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f20, f19, f19, f17, rtz
csrrs x17, fflags, x0
fcvt.w.d x14, f20, rne
csrrs x20, fflags, x0
fmsub.d f15, f18, f13, f18, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x13, x13
fmul.d f20, f13, f19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f15, f16, f17
csrrs x17, fflags, x0
c.nop
slt x14, x19, x14
li x12, 2415919050
c.lw x14, 8(x12)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x8)
c.addiw x16, 25
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x15, fflags, x0
c.nop
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 2(x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f16, min
csrrs x17, fflags, x0
fcvtmod.w.d x17, f16, rtz
csrrs x14, fflags, x0
c.mv x20, x14
fsgnjx.d f19, f20, f17
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x20, -1328
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x20, x18, x20
fmaxm.d f20, f18, f14
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 3(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x19, x14, 60
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f20, f15, dyn
csrrs x17, fflags, x0
csrrci x20, dscratch1, 24
slliw x18, x13, 18
li x14, -6147868655583358738
csrrw x13, dscratch0, x14
rem x18, x17, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x16, 609
mulh x16, x17, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
c.and x14, x14
fcvt.w.s x13, f18, rup
csrrs x18, fflags, x0
c.addi16sp sp, 16
divuw x16, x18, x19
csrrwi x18, mcause, 20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 415
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x20, x15, x19
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 3(x12)
csrrs x16, fflags, x0
fli.s f13, 65536.0
csrrs x15, fflags, x0
fcvt.wu.d x13, f13, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7190989919553674803 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 5290377620688041032 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x19
or x14, x18, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x20, x18
fence.i
sllw x19, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f16, f13, f13, dyn
csrrs x20, fflags, x0
fence.i
fence.i
fcvt.l.d x17, f17, dyn
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
xor x20, x18, x20
fence.i
mulw x17, x14, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 8(x11)
csrrci x19, mscratch, 17
mulhu x20, x18, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, rdn
csrrs x16, fflags, x0
c.xor x14, x15
fence.i
li x8, 2415919056
lhu x16, 7(x8)
c.srai x15, 22
c.srai x13, 15
fcvt.s.w f20, x13, dyn
csrrs x14, fflags, x0
srli x19, x14, 47
fmsub.d f16, f20, f13, f13, rmm
csrrs x19, fflags, x0
fcvt.lu.s x15, f17, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 303223916 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1197469401 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrwi x18, fflags, 4
divuw x17, x18, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.lu.s x20, f16, rtz
csrrs x18, fflags, x0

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