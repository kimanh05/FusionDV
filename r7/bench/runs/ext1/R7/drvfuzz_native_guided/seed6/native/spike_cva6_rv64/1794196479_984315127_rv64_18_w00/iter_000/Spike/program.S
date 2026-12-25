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
li x13, 0xb6a50a812b941651
li x14, 0xdc6723494692cf75
li x15, 0xbd0d8171dcf08757
li x16, 0x8667f90fcc399441
li x17, 0x6d4e7fa25b16f3cf
li x18, 0xbef2198e44462158
li x19, 0x10a7e10c01548353
li x20, 0x45c03192cf378b04
li x8, 0x17868075f30d1cf6
fmv.d.x f13, x8
li x8, 0xf5d2c46c5ef4e250
fmv.d.x f14, x8
li x8, 0x86a90dc9b9b2215f
fmv.d.x f15, x8
li x8, 0x6a16e441a4dae1e6
fmv.d.x f16, x8
li x8, 0x3ed471b43b42c6df
fmv.d.x f17, x8
li x8, 0xbc25ed37671bbeaf
fmv.d.x f18, x8
li x8, 0xdad9ca188c586241
fmv.d.x f19, x8
li x8, 0x4e0931efd6ef1291
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x94b66c767106825f
sd x10, 0(x9)
li x10, 0x8cdff01146e91bfa
sd x10, 8(x9)
li x10, 0xaaeaa32f1a811126
sd x10, 16(x9)
li x10, 0xc072aa621108a2a5
sd x10, 24(x9)
li x10, 0x7f84e962433b0c51
sd x10, 32(x9)
li x10, 0x53765683d5c058a4
sd x10, 40(x9)
li x10, 0xe2b34b4fb7e6e6ab
sd x10, 48(x9)
li x10, 0x60d42a2a0e48060d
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
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 5(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x14, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x18, x14, -1176
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x17, fflags, x0
fence.i
fence.i
fnmsub.d f14, f16, f20, f16, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x18
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f20, f14, f18
csrrs x14, fflags, x0
fence.i
fli.d f13, min
csrrs x19, fflags, x0
remw x14, x16, x16
fsub.s f16, f17, f16, rne
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, 18
divw x13, x14, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, dyn
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x20
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 4(x9)
csrrs x13, fflags, x0
c.ebreak
sraiw x13, x14, 15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrwi x18, frm, 13
fleq.d x13, f14, f19
csrrs x14, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
mulh x17, x16, x20
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x18, x19, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x18, 220
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rtz
csrrs x14, fflags, x0
fnmadd.d f14, f20, f15, f20, rne
csrrs x13, fflags, x0
xori x19, x20, -672
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x15, x17
li x9, 2415919049
lhu x17, 15(x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2524068840349015051 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x19, f16, f15
csrrs x15, fflags, x0
fcvt.s.l f16, x13, rtz
csrrs x14, fflags, x0
fcvt.s.lu f20, x20, dyn
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
c.nop
li x12, 2415919032
sh x18, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x14, x18, x19
div x19, x14, x15
li x14, 4721804402864083881
csrrc x14, dscratch0, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x12)
mul x18, x20, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.xor x15, x14
li x2, 2415919055
c.lwsp x17, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5663361049338467190 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 5094731329496620089 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.s f13, f20
csrrs x16, fflags, x0
fcvt.d.lu f19, x14, dyn
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f18, x16, rne
csrrs x17, fflags, x0
fsqrt.s f17, f13, dyn
csrrs x16, fflags, x0
fcvt.s.w f15, x20, rtz
csrrs x13, fflags, x0
li x18, 1236313182690204964
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, mtval, x18
li x8, 2415919071
lb x19, 7(x8)
fmax.s f14, f15, f17
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x15
fence.i
fcvt.l.d x20, f13, dyn
csrrs x18, fflags, x0
fle.d x15, f16, f17
csrrs x20, fflags, x0
andi x17, x15, 1235
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x13, -1285
sraiw x20, x18, 24
fmsub.s f14, f17, f14, f14, rmm
csrrs x20, fflags, x0
sra x18, x18, x13
fence.i
fcvt.s.w f17, x16, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f16, x15, rtz
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
mul x15, x16, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rne
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x14
fcvt.s.wu f18, x14, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 329374825762203387 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x13, 2
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 8(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x11)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access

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