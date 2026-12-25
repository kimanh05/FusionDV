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
li x13, 0xbd312bdfc2481d11
li x14, 0x6a1655374aae422
li x15, 0x187fd52e90457bb6
li x16, 0x6f628d1bced9ea8b
li x17, 0x9674cd8f6a3ef21
li x18, 0x456c2cdc83f0e42b
li x19, 0x1f1c7d2d6c4488d7
li x20, 0x9b19936f359018e2
li x8, 0xabb9f48d66e4992d
fmv.d.x f13, x8
li x8, 0x62999643692cb557
fmv.d.x f14, x8
li x8, 0xe7982e646516b009
fmv.d.x f15, x8
li x8, 0x94dc124e4cd7f272
fmv.d.x f16, x8
li x8, 0x58dc645a5e65e125
fmv.d.x f17, x8
li x8, 0xeafad1712fcfdb7d
fmv.d.x f18, x8
li x8, 0x48cbe95bd791fac3
fmv.d.x f19, x8
li x8, 0xca7a0f56d3bbf37e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x55279b90942880f5
sd x10, 0(x9)
li x10, 0xf6cd400346119b61
sd x10, 8(x9)
li x10, 0xcc6800bbcbb37e76
sd x10, 16(x9)
li x10, 0xe411b558b45d601d
sd x10, 24(x9)
li x10, 0x1646962ccdac5bb5
sd x10, 32(x9)
li x10, 0x95e36d6b69ffd202
sd x10, 40(x9)
li x10, 0xeacf742380f5c81f
sd x10, 48(x9)
li x10, 0xf5f95cde42b4a311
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
fnmsub.s f13, f16, f18, f16, rmm
csrrs x17, fflags, x0
fence.i
fmax.s f17, f16, f16
csrrs x13, fflags, x0
fsub.d f15, f18, f18, dyn
csrrs x14, fflags, x0
fence.i
fround.s f19, f18, rup
csrrs x14, fflags, x0
fence.i
remuw x19, x17, x18
c.lui x17, 0xffff4
fmaxm.d f20, f20, f13
csrrs x20, fflags, x0
fmaxm.s f19, f20, f14
csrrs x20, fflags, x0
remw x18, x15, x18
srlw x13, x16, x18
fltq.s x18, f17, f18
csrrs x19, fflags, x0
froundnx.d f14, f14, rdn
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sll x19, x20, x16
c.addiw x13, -24
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919071
sw x20, 15(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x15, 188
fmax.s f14, f13, f19
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x14, x16
c.and x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2743090804 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1381801577 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divuw x14, x13, x15
fsub.d f14, f13, f20, rdn
csrrs x17, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.l.s x20, f19, dyn
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x15
fnmadd.d f13, f20, f14, f19, rne
csrrs x20, fflags, x0
andi x16, x19, 1235
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, 4
csrrc x18, mcause, x13
fli.d f18, 0.5
csrrs x13, fflags, x0
li x2, 2415919057
c.sdsp x20, 8(sp)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x15, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x13, x20
c.ebreak
fmadd.s f16, f17, f15, f17, dyn
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 51
fnmsub.s f13, f14, f14, f19, dyn
csrrs x16, fflags, x0
c.lui x15, 0xfffe1
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x18, x15
li x19, -9223372036854775786
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x19
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
fence.i
lui x18, 569344
fcvt.l.d x16, f13, rtz
csrrs x13, fflags, x0
fcvt.lu.d x19, f20, dyn
csrrs x16, fflags, x0
fadd.s f19, f17, f17, rup
csrrs x17, fflags, x0
rem x15, x15, x13
fence.i
c.slli x20, 40
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f13, f13, dyn
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, 3
c.andi x13, 0
srlw x13, x15, x13
divw x17, x13, x16
fminm.d f13, f19, f15
csrrs x13, fflags, x0
fsgnjx.d f13, f18, f14
csrrs x15, fflags, x0
fmaxm.d f19, f20, f14
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 21
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x20
fcvt.d.w f13, x20
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
andi x17, x18, 606
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3574301370 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.srai x13, 14
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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