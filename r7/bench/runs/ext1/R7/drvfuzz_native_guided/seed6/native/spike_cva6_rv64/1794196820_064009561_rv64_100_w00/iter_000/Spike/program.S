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
li x13, 0x2ee55081a9d596b4
li x14, 0xc7f9e619ce15d299
li x15, 0x8b57af56e655703f
li x16, 0x3971ca6ad7d20db6
li x17, 0x74f536ecd17be96
li x18, 0xa95ee554e345c921
li x19, 0x76596777cb8537a7
li x20, 0x33014e28e96bcf21
li x8, 0xd61958e237120c8d
fmv.d.x f13, x8
li x8, 0x16c4b9d31fb62cb6
fmv.d.x f14, x8
li x8, 0x58c74b33a29b1216
fmv.d.x f15, x8
li x8, 0xcc2a78bd80a219a5
fmv.d.x f16, x8
li x8, 0x7e13b19b8c24b716
fmv.d.x f17, x8
li x8, 0x924a284610e4c547
fmv.d.x f18, x8
li x8, 0xb604422f2620beb3
fmv.d.x f19, x8
li x8, 0xf4afcca8769a09f8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcdfd5174c73653fb
sd x10, 0(x9)
li x10, 0x546871a49fed104c
sd x10, 8(x9)
li x10, 0xd0db068dc8d336d7
sd x10, 16(x9)
li x10, 0x6f5197a83653143f
sd x10, 24(x9)
li x10, 0x9d90965e903326b3
sd x10, 32(x9)
li x10, 0x731bdf67cbd9f6f3
sd x10, 40(x9)
li x10, 0x561069305d23c63b
sd x10, 48(x9)
li x10, 0x9e8624d7372ab0b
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
fence.i
fence.i
fcvt.wu.s x16, f20, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x17
fsub.d f13, f20, f20, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 5018248669043999573
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval2, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x19, 0xfffe8
fround.s f14, f14, rmm
csrrs x14, fflags, x0
c.slli x16, 48
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f14, f16, f15, dyn
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x14
fence.i
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 7(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f16, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x18
c.nop
c.add x18, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x13, x20, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, rmm
csrrs x20, fflags, x0
froundnx.d f13, f13, dyn
csrrs x17, fflags, x0
fsub.s f17, f18, f14, dyn
csrrs x17, fflags, x0
fence.i
fence.i
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 13(x10)
fence.i
sraiw x18, x14, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f18, f16, f20, f15, rdn
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x12)
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
fsgnjx.s f14, f19, f13
csrrs x15, fflags, x0
c.mv x16, x14
fminm.s f17, f19, f20
csrrs x19, fflags, x0
div x17, x18, x17
li x12, 2415919066
lhu x17, 6(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x20, x14
li x20, -3147014108613411214
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x13, dscratch1, x20
fround.s f19, f15, rtz
csrrs x13, fflags, x0
fmaxm.d f20, f13, f17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f15, f13, f15
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x15, x18, x16
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 10(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x16, x16, x13
li x9, 2415919062
lwu x17, 15(x9)
lui x18, 614400
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 6
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.s f20, f15, f13, dyn
csrrs x18, fflags, x0
li x8, 2415919053
c.sd x14, 8(x8)
fcvt.d.wu f19, x19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f14, 0.25
csrrs x17, fflags, x0
fence.i
c.sub x14, x14
divuw x13, x18, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, -1204
remw x18, x17, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775782
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x19, mcause, x18
li x12, 2415919049
c.ld x15, 0(x12)
li x13, 7016175241490494625
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrs x13, instret, x13
fmaxm.d f20, f13, f19
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x19
fcvt.d.wu f13, x13
csrrs x17, fflags, x0
fcvt.d.s f19, f15
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x14, x14
fmax.s f14, f18, f13
csrrs x15, fflags, x0
fli.d f18, 2.0
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x20
fnmsub.s f16, f14, f19, f17, rup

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