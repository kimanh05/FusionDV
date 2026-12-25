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
li x13, 0x5327eb99e82c4056
li x14, 0xa1fca14b040ecc54
li x15, 0x5b3e7785fd6ef19b
li x16, 0xc34c120c379e66a2
li x17, 0xe74e28f356089300
li x18, 0xbc7db8caaa3634a
li x19, 0x5ee8a67c4c42219f
li x20, 0x1deed8d0dde020f7
li x8, 0xbbfb76a8f985656c
fmv.d.x f13, x8
li x8, 0xfc62e7d8025b7feb
fmv.d.x f14, x8
li x8, 0x318d64faf43a7e86
fmv.d.x f15, x8
li x8, 0xcd972f1f2ea757c0
fmv.d.x f16, x8
li x8, 0xca7f5c879ca677da
fmv.d.x f17, x8
li x8, 0x848459fb4e04953f
fmv.d.x f18, x8
li x8, 0x1eedc63032d8f087
fmv.d.x f19, x8
li x8, 0x55be38f4fa5fdff
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc452df86068056a1
sd x10, 0(x9)
li x10, 0x761c5d0de82d7c89
sd x10, 8(x9)
li x10, 0x67124975dbf57a58
sd x10, 16(x9)
li x10, 0xbc06363d0b92e572
sd x10, 24(x9)
li x10, 0x68ce5d79ce2550d7
sd x10, 32(x9)
li x10, 0x5a5930f934a68077
sd x10, 40(x9)
li x10, 0xae4f97c0d94a2e0a
sd x10, 48(x9)
li x10, 0xf0de95f19a0fdf80
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fle.s x14, f16, f13
csrrs x19, fflags, x0
fli.d f18, -1.0
csrrs x15, fflags, x0
fli.s f16, -1.0
csrrs x18, fflags, x0
fence or, or
fence i, or
and x19, x17, x15
li x8, 2415919055
sd x15, 7(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1414011933322391373 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 49
fmax.d f19, f18, f19
csrrs x14, fflags, x0
fleq.d x19, f14, f17
csrrs x14, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
sltu x13, x18, x15
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 14(x8)
csrrs x15, fflags, x0
fmadd.d f14, f17, f20, f15, dyn
csrrs x13, fflags, x0
divuw x17, x15, x19
c.slli x15, 58
li x17, 0 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 17
fround.s f15, f16, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f16, f20, f17, rup
csrrs x15, fflags, x0
fleq.d x14, f17, f13
csrrs x18, fflags, x0
add x18, x18, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x14
fle.d x13, f13, f20
csrrs x18, fflags, x0
mul x17, x17, x15
divu x17, x14, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.add x17, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 10
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x18, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x16, -27
fmv.x.w x16, f15
csrrs x14, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.d x19, f15
csrrs x13, fflags, x0
li x19, 4597111233724575000
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, dscratch1, x19
addw x14, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x18, x16
c.or x14, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x13
mulh x13, x15, x16
div x17, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x13
c.and x13, x13
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x19
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 14(x11)
fence.i
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 2(x12)
sltu x17, x16, x16
c.lui x14, 0xd
fltq.d x18, f20, f14
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
add x18, x19, x17
fence.i
sltiu x18, x13, 555
fence.i
fmin.s f17, f19, f16
csrrs x17, fflags, x0
fence.i
fcvt.s.l f14, x13, dyn
csrrs x15, fflags, x0
li x11, 2415919067
flw f16, 2(x11)
csrrs x20, fflags, x0
fcvt.d.w f17, x19
csrrs x17, fflags, x0
fminm.d f16, f14, f19
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3497759113881390091 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 220518293588577461 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919054
c.lwsp x13, 0(sp)
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x15, x18
fmax.d f15, f16, f20
csrrs x18, fflags, x0
fmv.d.x f13, x20
csrrs x15, fflags, x0
fcvt.d.l f19, x17, dyn
csrrs x19, fflags, x0
c.sub x14, x15
froundnx.s f18, f20, dyn
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x16, x19
fadd.d f13, f17, f18, dyn
csrrs x14, fflags, x0
csrrsi x15, time, 15
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x19, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, -10
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x15, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rne
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f15, f14, f13
csrrs x13, fflags, x0
csrrsi x19, mcause, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f20, f19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f17, f16, f13, f17, rmm
csrrs x15, fflags, x0
froundnx.d f20, f19, dyn
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
fence.i
csrrsi x19, instret, 16
fence.i
sllw x15, x18, x19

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