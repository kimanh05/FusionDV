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
li x13, 0x748ce6cd83a84caf
li x14, 0xf125ce1e54650da8
li x15, 0x59af42f26e3ccdc6
li x16, 0xee7a5b87fe2074f4
li x17, 0xbf5c59ed97d3761d
li x18, 0xddda1e1931a1b375
li x19, 0xff15f96053a8e92c
li x20, 0x6abc4ffe2cf4c812
li x8, 0xfa386657d1b0740
fmv.d.x f13, x8
li x8, 0x94c1dcc622d74f0d
fmv.d.x f14, x8
li x8, 0xddf88caeabe682f9
fmv.d.x f15, x8
li x8, 0x9c02c68dac3b5a4
fmv.d.x f16, x8
li x8, 0xfcd612e12cc65560
fmv.d.x f17, x8
li x8, 0x8e7743f5d021760d
fmv.d.x f18, x8
li x8, 0xf197e71f237a96c8
fmv.d.x f19, x8
li x8, 0x8e499d104ea3e6d0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe6688b0312e270b9
sd x10, 0(x9)
li x10, 0xe61382410b9fa92
sd x10, 8(x9)
li x10, 0xdd0033964f7c874a
sd x10, 16(x9)
li x10, 0x56256b6d4b72cee2
sd x10, 24(x9)
li x10, 0x96af016137b447aa
sd x10, 32(x9)
li x10, 0x215c41d06b598da0
sd x10, 40(x9)
li x10, 0x2fa5ab20fe728b32
sd x10, 48(x9)
li x10, 0x93502afa10a7fb5b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
mulh x20, x15, x17
c.subw x14, x13
fnmadd.d f20, f18, f14, f14, rdn
csrrs x19, fflags, x0
lui x18, 696320
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x13, -1258
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
c.and x13, x13
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 12(x9)
csrrs x19, fflags, x0
c.and x13, x15
fence.i
fence w, ow
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 8(x11)
csrrs x17, fflags, x0
remw x17, x19, x13
fli.s f17, 8.0
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x18
fmin.d f17, f13, f19
csrrs x17, fflags, x0
fdiv.d f19, f18, f16, dyn
csrrs x20, fflags, x0
c.srai x15, 41
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f19, f16, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x14, x17
fcvt.s.w f18, x17, rdn
csrrs x19, fflags, x0
fltq.s x14, f19, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x16, 110592
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x20
fle.s x14, f14, f15
csrrs x15, fflags, x0
c.ebreak
fcvt.d.w f17, x16
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
slt x13, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1774691338 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 925383320 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x19, x14, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 8(x8)
csrrs x18, fflags, x0
fence.i
fcvt.d.s f20, f19
csrrs x18, fflags, x0
fsgnjx.d f17, f13, f14
csrrs x13, fflags, x0
li x9, 2415919049
c.sd x14, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
fence.i
fence.i
fmul.s f14, f15, f15, rtz
csrrs x13, fflags, x0
srliw x13, x16, 19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x15
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x17
and x19, x15, x20
li x9, 2415919047
sw x15, 14(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fadd.s f14, f14, f20, dyn
csrrs x15, fflags, x0
fsgnjx.s f13, f14, f20
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x13, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
srl x20, x17, x19
c.ebreak
li x2, 2415919040
c.ldsp x17, 8(sp)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 16(x10)
fcvt.l.s x18, f17, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f20, f20, f16
csrrs x18, fflags, x0
divw x13, x18, x13
fle.d x16, f19, f18
csrrs x15, fflags, x0
sllw x16, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f18, f14, f19
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x14, 3
fcvt.d.lu f15, x19, dyn
csrrs x16, fflags, x0
sra x16, x14, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x18, x19, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2415919045
c.sw x14, 0(x8)
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -8
fcvtmod.w.d x17, f19, rtz
csrrs x15, fflags, x0
li x8, 2415919042
lhu x20, 8(x8)
c.addiw x16, -24
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup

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