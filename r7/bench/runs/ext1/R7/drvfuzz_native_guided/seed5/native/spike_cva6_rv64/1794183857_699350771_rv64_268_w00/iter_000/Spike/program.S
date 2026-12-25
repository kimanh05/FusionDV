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
li x13, 0xf3c29ce05c207a9d
li x14, 0x54aea3bf54ae604f
li x15, 0x9b3e283919f88474
li x16, 0x2204d7ade43009f3
li x17, 0xe8938d89b0092f88
li x18, 0xf0742658110c08a2
li x19, 0xfae1d1e246832a4d
li x20, 0x8b54ef24ec1da282
li x8, 0xd0c65eddd34cbd58
fmv.d.x f13, x8
li x8, 0xeef3bf579128f808
fmv.d.x f14, x8
li x8, 0x78d6d24e7a7cfd62
fmv.d.x f15, x8
li x8, 0xd274e8454abd03b3
fmv.d.x f16, x8
li x8, 0x2c389eaff64d574b
fmv.d.x f17, x8
li x8, 0x792dad7ca927bd83
fmv.d.x f18, x8
li x8, 0x135ddb26da35c9b0
fmv.d.x f19, x8
li x8, 0xc618726699250317
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9da7ffb01d97cc4d
sd x10, 0(x9)
li x10, 0x6a9878d1348a7f5b
sd x10, 8(x9)
li x10, 0x8cb292d4a3a19af3
sd x10, 16(x9)
li x10, 0x14ea43e56de1debd
sd x10, 24(x9)
li x10, 0xa766dce4b0fdf925
sd x10, 32(x9)
li x10, 0xed7a99a50141fc21
sd x10, 40(x9)
li x10, 0x17d285ca1d4523ef
sd x10, 48(x9)
li x10, 0x668b89f6afc6ba81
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
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919064
c.ldsp x17, 0(sp)
li x12, 2415919054
lb x19, 16(x12)
divu x14, x13, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f18, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919036
lbu x20, 7(x10)
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x18, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.lu f20, x14, rmm
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x16, x17
addiw x19, x20, 582
slti x13, x20, -1330
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, -14
fcvt.d.lu f16, x17, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fnmadd.d f16, f13, f19, f19, rup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 43
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x14, x14, x18
li x11, 2415919044
fsd f19, 4(x11)
csrrs x16, fflags, x0
li x17, -8646691634367737172
csrrw x13, dpc, x17
flt.s x14, f17, f17
csrrs x16, fflags, x0
fcvt.s.l f17, x14, rtz
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x20, x18
sraw x13, x16, x19
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x13, x16
sraiw x20, x18, 10
li x13, -1001226130262783284
csrrs x17, dpc, x13
froundnx.d f18, f14, dyn
csrrs x20, fflags, x0
fleq.d x17, f17, f15
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, rmm
csrrs x14, fflags, x0
fdiv.s f16, f18, f16, dyn
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 55
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x15, 4
fence.i
fence.i
fcvt.lu.d x20, f15, dyn
csrrs x17, fflags, x0
mulh x19, x19, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -28
c.sub x13, x14
fnmadd.s f13, f14, f16, f13, rup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x19, 1615
fmsub.d f19, f14, f19, f19, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 5
c.andi x13, 8
li x18, 0 # SDModel boundary_value: integer boundary operand
srai x19, x18, 11
fcvt.l.s x19, f19, rne
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x16, x17, x20
divw x16, x17, x16
fsub.d f15, f16, f17, rdn
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
c.mv x17, x18
fli.s f20, 0x1.0p-3
csrrs x15, fflags, x0
c.subw x14, x13
and x14, x16, x20
li x14, 1124736844
csrrw x15, dcsr, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x17
lui x18, 835584
fence.i
fcvt.d.wu f15, x19
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x16
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 13(x12)
xor x20, x19, x19
rem x14, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f17, x19
csrrs x17, fflags, x0
fence.i
fli.d f13, 1.5
csrrs x13, fflags, x0
fence.i
fence.i
fleq.s x14, f13, f19
csrrs x19, fflags, x0
fcvt.lu.s x13, f13, rtz
csrrs x16, fflags, x0
fsgnjx.s f18, f17, f17
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
xor x14, x13, x14
li x9, 2415919061
flw f15, 8(x9)
csrrs x18, fflags, x0
fminm.s f19, f13, f17
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f15, f14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x18, dpc, 23
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x17
fence irw, o
li x9, 2415919042
flw f15, 9(x9)
csrrs x20, fflags, x0
mul x20, x18, x18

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