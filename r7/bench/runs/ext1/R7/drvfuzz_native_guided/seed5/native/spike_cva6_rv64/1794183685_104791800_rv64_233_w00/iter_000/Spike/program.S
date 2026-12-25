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
li x13, 0x40b8c7432573887
li x14, 0xbc5bd6ba7b80494a
li x15, 0x5c7f974302e59e18
li x16, 0xf14ac42cd47f540f
li x17, 0x4a83935f931c02b9
li x18, 0x74e19d6d286e72e6
li x19, 0xb350fe123af50689
li x20, 0x59967a9f46a149d6
li x8, 0xf0b337d011870099
fmv.d.x f13, x8
li x8, 0xe4573129f3e1fa71
fmv.d.x f14, x8
li x8, 0x285ed9861460fd6e
fmv.d.x f15, x8
li x8, 0x1eb38f0450cebcc9
fmv.d.x f16, x8
li x8, 0x3307de7afcee6e71
fmv.d.x f17, x8
li x8, 0x2751c554b86565bc
fmv.d.x f18, x8
li x8, 0xd172722d9d3d346a
fmv.d.x f19, x8
li x8, 0xa1bde9134969c40f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6c6750a851d0536b
sd x10, 0(x9)
li x10, 0xf46460040060b474
sd x10, 8(x9)
li x10, 0x78f0abc3e1035b81
sd x10, 16(x9)
li x10, 0xb0a504394bcc51f2
sd x10, 24(x9)
li x10, 0xbd9cfc01bb6efd79
sd x10, 32(x9)
li x10, 0x59482e5a589f0349
sd x10, 40(x9)
li x10, 0x63964332928375e1
sd x10, 48(x9)
li x10, 0x812cdad129c123e2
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
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 10(x9)
csrrs x18, fflags, x0
fminm.d f18, f13, f18
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 29
fmv.d.x f17, x20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x14, f15, rne
csrrs x19, fflags, x0
li x2, 2415919033
c.lwsp x20, 12(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x18, x20, 42
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919034
fld f18, 10(x8)
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x17
or x13, x13, x20
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x18, x14
fence.i
fnmadd.s f20, f20, f17, f19, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f16, f20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x20
li x13, 5
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x16, fflags, x13
fcvt.w.s x15, f18, rdn
csrrs x18, fflags, x0
li x2, 2415919070
c.lwsp x18, 8(sp)
slli x19, x19, 28
c.nop
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x17, x16
fmadd.s f15, f16, f16, f13, dyn
csrrs x19, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 10(x11)
csrrs x16, fflags, x0
mul x14, x13, x15
c.andi x13, -10
fsub.d f17, f15, f20, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x20, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x20, x15
csrrsi x18, mscratch, 9
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x15
divw x20, x18, x16
fltq.s x18, f20, f17
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f19, f17, f15
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x14, mtval2, 26
fmsub.s f13, f20, f17, f14, dyn
csrrs x13, fflags, x0
slli x19, x18, 60
div x15, x17, x15
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fsgnjx.d f17, f14, f19
csrrs x18, fflags, x0
fence.i
fminm.d f13, f20, f18
csrrs x18, fflags, x0
rem x14, x18, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
c.xor x14, x13
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f14, f16, f18, f15, rdn
csrrs x19, fflags, x0
fround.s f17, f14, dyn
csrrs x15, fflags, x0
fence.i
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 2(x11)
fli.s f16, 65536.0
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
addw x19, x17, x13
fence.i
fcvt.l.d x13, f14, dyn
csrrs x16, fflags, x0
fdiv.d f14, f17, f17, rdn
csrrs x18, fflags, x0
fence.tso
c.sub x15, x14
add x19, x15, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x14, x14
li x8, 2415919059
fsd f18, 1(x8)
csrrs x16, fflags, x0
fmsub.s f17, f15, f15, f17, rne
csrrs x20, fflags, x0
flt.d x16, f20, f15
csrrs x15, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 12(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 11
c.slli x13, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f16, f18, f18
csrrs x16, fflags, x0
fmv.x.d x18, f13
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f14, f14, f18
csrrs x17, fflags, x0
fltq.d x14, f15, f19
csrrs x17, fflags, x0
rem x20, x17, x15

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