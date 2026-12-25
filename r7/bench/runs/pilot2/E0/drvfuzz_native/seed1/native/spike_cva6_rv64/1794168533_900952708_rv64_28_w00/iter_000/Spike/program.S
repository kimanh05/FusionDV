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
li x13, 0x2b193c570a9c7d11
li x14, 0x216d04c967fa4add
li x15, 0xd96583aa5a7f0d28
li x16, 0xfada431c920c7bf2
li x17, 0xe36f60f9e0e2ffc5
li x18, 0x48b36959c18ef848
li x19, 0x829ef996178aaf15
li x20, 0x153746326ede0d9
li x8, 0x522a223f547984ba
fmv.d.x f13, x8
li x8, 0xacf60a088b0e17a5
fmv.d.x f14, x8
li x8, 0x92b4d2e6be24a307
fmv.d.x f15, x8
li x8, 0x3356002996c2d34a
fmv.d.x f16, x8
li x8, 0xd37d40f69da4a69c
fmv.d.x f17, x8
li x8, 0x87cd0a20a73c6baa
fmv.d.x f18, x8
li x8, 0x67c76d360526e39
fmv.d.x f19, x8
li x8, 0x2bc2b03259fce1ef
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe37664a24956b338
sd x10, 0(x9)
li x10, 0xd25a8b413a5b2b2c
sd x10, 8(x9)
li x10, 0x880bfcc143cc19
sd x10, 16(x9)
li x10, 0x61d140c92b643c2c
sd x10, 24(x9)
li x10, 0xc90600a98df061d7
sd x10, 32(x9)
li x10, 0x75711e6d2ed8405e
sd x10, 40(x9)
li x10, 0x56a280a02f0aeebd
sd x10, 48(x9)
li x10, 0x8574be1b914e9ab4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.d x19, f13
csrrs x18, fflags, x0
fmadd.d f14, f18, f14, f14, rtz
csrrs x19, fflags, x0
mulh x16, x15, x14
li x2, 2415919037
c.lwsp x19, 8(sp)
fli.s f17, 0x1.0p-3
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrwi x15, mscratch, 2
fltq.d x17, f14, f14
csrrs x14, fflags, x0
fnmsub.d f14, f18, f15, f13, rne
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x17, x16, 878
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 360342900 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 340087210 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slti x14, x18, 147
lui x20, 991232
sraiw x17, x15, 17
sraw x16, x17, x13
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 9(x11)
csrrs x13, fflags, x0
fsqrt.d f14, f20, dyn
csrrs x14, fflags, x0
fleq.d x13, f15, f17
csrrs x18, fflags, x0
fclass.d x14, f19
csrrs x13, fflags, x0
li x12, 2415919032
lbu x16, 13(x12)
c.or x13, x14
rem x14, x15, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 46
slt x13, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7858394003552279297 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 487646751168494474 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919062
flw f15, 11(x8)
csrrs x17, fflags, x0
divw x16, x20, x16
c.and x14, x14
slliw x20, x17, 19
feq.d x16, f17, f16
csrrs x17, fflags, x0
c.subw x15, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
mulh x20, x16, x17
fmv.d.x f15, x13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.mv x14, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919036
fsw f14, 0(x8)
csrrs x14, fflags, x0
sub x13, x20, x20
li x2, 2415919048
c.sdsp x13, 8(sp)
fminm.d f15, f16, f15
csrrs x20, fflags, x0
fmin.d f17, f15, f15
csrrs x14, fflags, x0
fence.i
li x11, 2415919032
lw x19, 15(x11)
li x12, 2415919059
ld x20, 15(x12)
li x8, 2415919055
fsw f13, 6(x8)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, 1009
li x2, 2415919061
c.sdsp x15, 0(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x20, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -3
fli.s f19, nan
csrrs x19, fflags, x0
fmv.x.w x17, f14
csrrs x14, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 6(x9)
fence.i
fleq.s x16, f16, f15
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 32
fdiv.s f14, f19, f17, dyn
csrrs x19, fflags, x0
fnmadd.s f15, f14, f14, f14, rmm
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, rne
csrrs x17, fflags, x0
fcvt.d.wu f13, x20
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
c.lui x18, 0xffffb
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 6(x11)
csrrs x19, fflags, x0
sra x19, x16, x18
fmaxm.d f20, f14, f19
csrrs x15, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x15, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x20, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x18
remuw x20, x20, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x20
li x8, 2415919042
c.sd x13, 8(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.d x18, f15, dyn
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f17, f17, dyn
csrrs x13, fflags, x0
c.xor x14, x13
csrrsi x13, dscratch0, 25
fleq.s x15, f13, f14
csrrs x18, fflags, x0
sltiu x19, x18, 273
mulh x17, x13, x19
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x20, x13
mulhu x14, x14, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 1533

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