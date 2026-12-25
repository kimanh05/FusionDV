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
li x13, 0x22f39a4ec3cc5692
li x14, 0x1173b3a659039644
li x15, 0x6c9752009db9cb16
li x16, 0x397b27c06c4b87f8
li x17, 0x7585fecb84706aa9
li x18, 0xcaa5a09f75a14b4a
li x19, 0x1ef97779476b322f
li x20, 0xce7904df2101b5a9
li x8, 0x304db33da20db28a
fmv.d.x f13, x8
li x8, 0x245d7d35e3219525
fmv.d.x f14, x8
li x8, 0x2d99def003523c57
fmv.d.x f15, x8
li x8, 0x6f2a468d8ea4138
fmv.d.x f16, x8
li x8, 0x60789a1a9b96e9f6
fmv.d.x f17, x8
li x8, 0x677421caa726d3ee
fmv.d.x f18, x8
li x8, 0x996e7431f30ddb94
fmv.d.x f19, x8
li x8, 0x11692a9ce78aa2ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x75f1a49fbd5adbd
sd x10, 0(x9)
li x10, 0x338584bc01eb1c11
sd x10, 8(x9)
li x10, 0x3bca772e25ac7bf6
sd x10, 16(x9)
li x10, 0x3e0d08fa095e7df
sd x10, 24(x9)
li x10, 0x27f96074c337974
sd x10, 32(x9)
li x10, 0xc29284f1c8aab034
sd x10, 40(x9)
li x10, 0x3ef340b183e17adc
sd x10, 48(x9)
li x10, 0x1db8c1e3bcc3b8bf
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
fle.d x13, f19, f17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1049043493 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f17, f13, f15
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
csrrwi x13, mtval2, 1
c.ebreak
fence.i
fcvt.s.l f13, x20, dyn
csrrs x17, fflags, x0
remu x13, x13, x16
andi x17, x18, -190
froundnx.s f18, f15, rmm
csrrs x20, fflags, x0
fence.i
fmin.d f16, f14, f16
csrrs x13, fflags, x0
li x8, 2415919063
lw x13, 16(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 641872227250906876 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -7195326691315011101 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.slli x15, 61
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 55
mulhu x19, x19, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rup
csrrs x17, fflags, x0
lui x16, 831488
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 11(x10)
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x13
remw x17, x13, x19
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x14
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x19, 5
sub x13, x19, x14
fence.i
mul x16, x14, x18
fence.i
csrrsi x20, dscratch1, 24
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x20, -8773326281153223484
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x17, time, x20
lui x18, 8192
fli.s f14, 0.4375
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 5(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.d x16, f14, rdn
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
div x18, x20, x18
fence.i
fence.i
li x17, -2663137776431588002
csrrc x19, time, x17
fmsub.s f20, f20, f19, f13, rtz
csrrs x14, fflags, x0
fsgnjn.s f15, f17, f16
csrrs x18, fflags, x0
fmadd.d f20, f15, f19, f16, rmm
csrrs x18, fflags, x0
fminm.s f13, f19, f18
csrrs x18, fflags, x0
srai x15, x15, 60
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 16(x8)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f20, f15, rtz
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x15, x13, x13
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 15(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -7
li x8, 2415919042
ld x20, 5(x8)
fclass.d x14, f20
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, -8
divw x16, x19, x17
fcvt.s.w f16, x17, dyn
csrrs x14, fflags, x0
fmaxm.d f15, f18, f19
csrrs x18, fflags, x0
fence.i
fle.d x15, f16, f16
csrrs x19, fflags, x0
fmv.x.w x18, f13
csrrs x15, fflags, x0
mulhu x13, x14, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x19, 61
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x18, x17, -1095
slti x15, x16, 1291
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x16, 0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 39
fmadd.d f20, f15, f15, f17, rdn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x18, 0xffff5
fdiv.s f19, f13, f14, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032
lb x19, 1(x12)
fmin.s f18, f19, f20
csrrs x20, fflags, x0
csrrci x18, mtval2, 10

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