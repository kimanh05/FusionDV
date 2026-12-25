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
li x13, 0xa86daab6bbd83b9
li x14, 0x2e68e84e1ea8a88f
li x15, 0xa56e89e98251215e
li x16, 0x372e69f1380f14e9
li x17, 0x83549a0c75acf641
li x18, 0xf42f2615209f0dd3
li x19, 0xf2a9b1df8d716dbd
li x20, 0x17aca3e3fbdbec08
li x8, 0x9475b33e537fa624
fmv.d.x f13, x8
li x8, 0x17bb46fea4a0c039
fmv.d.x f14, x8
li x8, 0x32060b150aef99ee
fmv.d.x f15, x8
li x8, 0xb2787f61dd9984ed
fmv.d.x f16, x8
li x8, 0xcfb7a747c5629c71
fmv.d.x f17, x8
li x8, 0xa2acec96565f6298
fmv.d.x f18, x8
li x8, 0xafad5592e3796beb
fmv.d.x f19, x8
li x8, 0x6247eec47ac8c816
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1f349e325d35d960
sd x10, 0(x9)
li x10, 0xd42844ad58536e3a
sd x10, 8(x9)
li x10, 0x1eb7dd19a5976eaa
sd x10, 16(x9)
li x10, 0x5645cfa29027e756
sd x10, 24(x9)
li x10, 0xb1db65b412a8d0be
sd x10, 32(x9)
li x10, 0x191edff49425d844
sd x10, 40(x9)
li x10, 0x2a9cf4d0fb6a6805
sd x10, 48(x9)
li x10, 0x78840d8495c864a3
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmul.s f15, f18, f17, dyn
csrrs x18, fflags, x0
li x10, 2415919049
lh x15, 1(x10)
divuw x19, x18, x16
fence.i
fence.i
fence.i
li x11, 2415919059
sd x19, 8(x11)
fle.d x19, f16, f20
csrrs x18, fflags, x0
csrrci x18, mtval2, 12
fence iorw, irw
c.addi x15, 31
fround.d f20, f19, rdn
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 12(x11)
fence.i
ori x17, x16, 1392
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 6(x10)
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
fence.i
divu x15, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x19, x20, x20
li x8, 2415919040
c.sd x14, 0(x8)
c.ebreak
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x15, x20, x19
fence.i
andi x20, x17, 807
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x20, fcsr, 24
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fmaxm.d f20, f18, f19
csrrs x16, fflags, x0
flt.s x17, f15, f16
csrrs x16, fflags, x0
csrrwi x18, mscratch, 9
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 17
c.and x15, x14
fence.i
c.add x17, x13
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x13
fadd.s f18, f15, f13, dyn
csrrs x13, fflags, x0
fmul.s f15, f16, f19, rtz
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 42
fcvt.s.lu f14, x18, rmm
csrrs x15, fflags, x0
fmaxm.d f20, f14, f15
csrrs x19, fflags, x0
flt.s x20, f14, f13
csrrs x15, fflags, x0
sub x20, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x17, x14, 665
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x13, fflags, x0
fence.i
c.lui x14, 0x4
fsqrt.d f13, f13, rne
csrrs x13, fflags, x0
fmax.d f16, f19, f13
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2788539969 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3600158762 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
mulh x19, x18, x15
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x9)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x14
c.addi16sp sp, 16
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 8(x10)
fleq.s x15, f17, f17
csrrs x20, fflags, x0
div x14, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f13, f16, f20
csrrs x13, fflags, x0
fli.d f16, 0x1.0p-4
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rup
csrrs x20, fflags, x0
fcvt.lu.s x13, f16, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1156328547 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2312827372 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x13, x16
fcvt.d.wu f20, x13
csrrs x20, fflags, x0
fli.s f15, 32768.0
csrrs x17, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 6(x9)
csrrs x20, fflags, x0
flt.s x13, f19, f16
csrrs x19, fflags, x0
li x12, 2415919043
lwu x18, 16(x12)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x20
divw x19, x20, x13
fcvt.w.s x18, f13, rdn
csrrs x15, fflags, x0
fsgnjx.d f14, f15, f18
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup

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