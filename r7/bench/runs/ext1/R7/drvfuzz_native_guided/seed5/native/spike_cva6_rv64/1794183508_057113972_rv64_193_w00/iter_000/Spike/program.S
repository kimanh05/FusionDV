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
li x13, 0xd5315b49dc19441f
li x14, 0xe72954cc8b8f59b
li x15, 0x70769638f131a1e2
li x16, 0xc6c8643ac0a4de83
li x17, 0x290929c0c4eef553
li x18, 0x66c373786333cb23
li x19, 0x6c903f7643dc6d4b
li x20, 0xebce759fb990478c
li x8, 0xc7b6d1cd0fc68e9e
fmv.d.x f13, x8
li x8, 0xf3660f96bb2dabbf
fmv.d.x f14, x8
li x8, 0x80bef54b38a9751a
fmv.d.x f15, x8
li x8, 0x8412631914c66607
fmv.d.x f16, x8
li x8, 0x5d2323eef3643cab
fmv.d.x f17, x8
li x8, 0xe45c2c613ac6e15f
fmv.d.x f18, x8
li x8, 0xe4079e49eb5f7f8
fmv.d.x f19, x8
li x8, 0xb2598f00ae10972a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3c68016c24cd1822
sd x10, 0(x9)
li x10, 0x70386fd7934a8ccc
sd x10, 8(x9)
li x10, 0x1ac0047e6366efe4
sd x10, 16(x9)
li x10, 0x9b2d612b1abd4a42
sd x10, 24(x9)
li x10, 0x70066a52dd47b155
sd x10, 32(x9)
li x10, 0x8ffbc208eaa115b6
sd x10, 40(x9)
li x10, 0x832e93e3e8f8bdcd
sd x10, 48(x9)
li x10, 0x17f9729f07371478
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x15, x13, x18
mul x19, x13, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4040124555 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3242428088 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 4
div x18, x20, x16
srlw x20, x15, x15
fltq.s x20, f19, f14
csrrs x16, fflags, x0
fnmadd.d f17, f18, f13, f15, rtz
csrrs x17, fflags, x0
fence.i
divuw x14, x20, x19
fmul.s f15, f18, f18, rne
csrrs x19, fflags, x0
fence.i
slti x14, x15, 1873
c.xor x13, x15
fmin.s f15, f20, f15
csrrs x20, fflags, x0
c.ebreak
li x9, 2415919034
lh x13, 15(x9)
sraw x17, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 14(x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rtz
csrrs x13, fflags, x0
csrrsi x15, mscratch, 24
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f13, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 13(x12)
c.xor x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x14, x13
fsgnjn.d f20, f14, f13
csrrs x15, fflags, x0
fcvtmod.w.d x13, f13, rtz
csrrs x18, fflags, x0
fcvt.d.wu f16, x16
csrrs x14, fflags, x0
divu x19, x16, x18
c.ebreak
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x18
c.and x13, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x19
li x9, 2415919059
sb x20, 4(x9)
csrrsi x19, time, 31
fminm.d f18, f18, f16
csrrs x16, fflags, x0
fleq.s x14, f17, f15
csrrs x16, fflags, x0
fmaxm.d f19, f15, f13
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x17, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
or x16, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x13, x17, x19
fmaxm.d f18, f13, f15
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -7
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x18
c.ebreak
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x15, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x19, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f20, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
csrrs x19, fflags, x0
fence.i
fminm.s f20, f15, f13
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 7(x12)
fsub.d f15, f19, f18, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f17, f18, f15, f18, dyn
csrrs x19, fflags, x0
c.lui x19, 0x1b
csrrci x18, dpc, 28
fleq.d x17, f20, f14
csrrs x13, fflags, x0
fsqrt.s f18, f13, rup
csrrs x15, fflags, x0
feq.d x20, f14, f15
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.d x20, f16, rmm
csrrs x13, fflags, x0
slt x13, x20, x13
c.li x15, -17
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x20, 45
c.nop
li x2, 2415919067
c.swsp x14, 8(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x10)
li x8, 2415919044
c.sd x13, 16(x8)
c.and x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f18 # Post data-sensitive cleanup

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