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
li x13, 0x1189ca6ce1672eff
li x14, 0xcf90e85a5874874d
li x15, 0x2b6aefc1f4d47a15
li x16, 0x9d91a5af925161f5
li x17, 0xabe9204a3b2838fc
li x18, 0x78c00a429d5727ed
li x19, 0x3232dc8a2f0e3429
li x20, 0x35960397f973f45
li x8, 0x93bc454ba5b29a04
fmv.d.x f13, x8
li x8, 0xfe4219a6244a177f
fmv.d.x f14, x8
li x8, 0x35d52e458a71b0bf
fmv.d.x f15, x8
li x8, 0x2819fd69f4df9efc
fmv.d.x f16, x8
li x8, 0xe8efa8f5fbaa7b02
fmv.d.x f17, x8
li x8, 0x5da5a9b525030193
fmv.d.x f18, x8
li x8, 0xdf5fbaddccc06a51
fmv.d.x f19, x8
li x8, 0x12413f40218634a8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7984dff85ae36de2
sd x10, 0(x9)
li x10, 0xa1315fddba1aacc5
sd x10, 8(x9)
li x10, 0xa76a0d01b5559c31
sd x10, 16(x9)
li x10, 0x497348b675bd392e
sd x10, 24(x9)
li x10, 0x16d1b7140f69bc36
sd x10, 32(x9)
li x10, 0x8cdb74d11ebe1954
sd x10, 40(x9)
li x10, 0x168b70ee94c688c9
sd x10, 48(x9)
li x10, 0x6a780ed30f23837a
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
li x9, 2415919066
sd x13, 8(x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x14, x18, 1407
li x20, 2912402968518564212
csrrs x15, mscratch, x20
fmul.d f16, f20, f14, rmm
csrrs x19, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x19
fence.i
li x8, 2415919035
c.sw x13, 8(x8)
fmadd.d f18, f13, f20, f20, rtz
csrrs x13, fflags, x0
c.subw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sra x19, x19, x18
li x9, 2415919058
c.sd x13, 0(x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
add x13, x18, x17
fmin.d f17, f13, f19
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f15, x18, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6079821248871372139 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x16, x14, x15
li x14, 1090527688
csrrs x20, dcsr, x14
li x10, 2415919072
c.sw x14, 8(x10)
remw x16, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f19, f14, f14
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fminm.s f17, f16, f15
csrrs x13, fflags, x0
froundnx.d f16, f19, dyn
csrrs x15, fflags, x0
fcvt.d.wu f20, x20
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.d x18, f14
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x12)
divw x14, x19, x19
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
sub x18, x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fcvt.wu.s x20, f13, rne
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 1(x11)
csrrs x15, fflags, x0
fence.i
fsgnj.s f15, f15, f13
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x17
fcvt.l.s x16, f16, rne
csrrs x14, fflags, x0
sllw x16, x14, x18
fsgnj.d f13, f14, f15
csrrs x14, fflags, x0
fsgnj.d f18, f16, f14
csrrs x15, fflags, x0
csrrci x17, dscratch1, 24
c.addi x17, -23
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x18
c.addw x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
slliw x16, x19, 10
fmin.d f18, f18, f20
csrrs x20, fflags, x0
fsgnjx.s f17, f13, f14
csrrs x15, fflags, x0
li x11, 2415919063
ld x17, 6(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8862223512342672551 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -6496984434504347156 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
fround.d f14, f16, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x14, x13, x19
fence.i
mul x20, x13, x18
divu x17, x20, x20
li x8, 2415919050
fld f16, 8(x8)
csrrs x18, fflags, x0
fmaxm.s f20, f14, f17
csrrs x19, fflags, x0
fleq.s x17, f20, f17
csrrs x15, fflags, x0
fence.tso
add x17, x13, x15
li x12, 2415919066
lwu x15, 7(x12)
fround.s f19, f15, rdn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032
sh x13, 2(x11)
divu x14, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x15, x20, x15
fence.i
li x15, 49
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x18, fcsr, x15
fadd.s f18, f13, f15, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f18, f17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9202001395203731002 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4147146483789223459 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f15, f19, rtz # Post data-sensitive cleanup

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