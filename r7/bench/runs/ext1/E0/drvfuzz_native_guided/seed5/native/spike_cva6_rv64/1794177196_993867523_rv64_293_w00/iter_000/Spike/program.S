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
li x13, 0xd429bc8a406e4234
li x14, 0x1479fe04bc262b75
li x15, 0x15f559a3240ad06a
li x16, 0x6718a450587b1c46
li x17, 0x9797c0dbb8e2c84b
li x18, 0xad6f14f6a2c43de9
li x19, 0xf19ab3c43fff7ff
li x20, 0xd90f5e8a42076f3f
li x8, 0x2b9213c9b20175a1
fmv.d.x f13, x8
li x8, 0x5a9e4aedcce55bbc
fmv.d.x f14, x8
li x8, 0xf0d7d38bdadfa81b
fmv.d.x f15, x8
li x8, 0x5606cab0c3e9b46c
fmv.d.x f16, x8
li x8, 0xa94914a41f2805ed
fmv.d.x f17, x8
li x8, 0xc3412e478cc2d359
fmv.d.x f18, x8
li x8, 0xb66fef47ce5c7ef5
fmv.d.x f19, x8
li x8, 0xa66af94cb265491e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1dd9e304f1e7eeea
sd x10, 0(x9)
li x10, 0x4f7be767744cc806
sd x10, 8(x9)
li x10, 0x296caf7a606ec016
sd x10, 16(x9)
li x10, 0xa415b6777f57ba4b
sd x10, 24(x9)
li x10, 0x32902553053fbe9d
sd x10, 32(x9)
li x10, 0x917406ac39ea9738
sd x10, 40(x9)
li x10, 0xb4118970cb8dc91b
sd x10, 48(x9)
li x10, 0xfd2411f89e4f37d5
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
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x14, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x20, x17, x16
fence.i
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x14, x13
li x11, 2415919063
lhu x16, 16(x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x15
li x13, 1
csrrw x19, fflags, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x13, x13
csrrci x20, time, 27
fmsub.s f18, f13, f13, f19, rmm
csrrs x15, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 12(x10)
csrrs x19, fflags, x0
fence.i
fadd.s f15, f18, f18, rmm
csrrs x14, fflags, x0
sub x17, x16, x15
li x10, 2415919071
fsw f19, 10(x10)
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2818720034 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 291391934 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x17, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f13, x19, rtz
csrrs x15, fflags, x0
fcvt.wu.d x15, f19, dyn
csrrs x17, fflags, x0
li x15, 6112656010483464250
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x13, instret, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x16, x19, x15
fmul.d f19, f14, f13, rmm
csrrs x14, fflags, x0
divw x20, x14, x18
fdiv.d f17, f13, f17, rup
csrrs x17, fflags, x0
sltu x19, x13, x16
fsgnjn.s f15, f15, f15
csrrs x18, fflags, x0
c.slli x15, 32
fence iw, io
fsgnjx.s f18, f16, f16
csrrs x18, fflags, x0
li x10, 2415919052
lw x19, 8(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x19, f15, f15
csrrs x20, fflags, x0
mulh x15, x15, x17
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x15
fnmsub.d f13, f16, f15, f16, rmm
csrrs x13, fflags, x0
fleq.d x17, f18, f18
csrrs x19, fflags, x0
sub x18, x18, x20
fence.i
fnmadd.s f19, f16, f16, f18, rup
csrrs x18, fflags, x0
li x11, 2415919044
sd x16, 6(x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, dyn
csrrs x18, fflags, x0
li x11, 2415919070
lh x20, 14(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -31
fround.s f16, f14, rmm
csrrs x16, fflags, x0
fsqrt.d f20, f13, rdn
csrrs x17, fflags, x0
c.sub x14, x14
csrrsi x19, dcsr, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fadd.s f13, f16, f17, dyn
csrrs x18, fflags, x0
fence.i
li x19, 4
csrrw x16, frm, x19
fli.s f14, 65536.0
csrrs x14, fflags, x0
fmin.s f15, f19, f15
csrrs x18, fflags, x0
mulhu x19, x18, x17
c.xor x14, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 31
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 27
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x2, 2415919069
c.lwsp x15, 8(sp)
fcvtmod.w.d x17, f20, rtz
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f17, f20, f16
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, 31
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, rne
csrrs x19, fflags, x0
c.or x14, x14
fmin.s f13, f18, f15
csrrs x17, fflags, x0
fsgnjn.d f20, f14, f18
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 1(x8)
fence.i
divuw x18, x13, x19
remu x13, x14, x18
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
mulw x20, x14, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
c.or x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1334425561 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3631243546 # Pseudo instruction for data-sensitive setup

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