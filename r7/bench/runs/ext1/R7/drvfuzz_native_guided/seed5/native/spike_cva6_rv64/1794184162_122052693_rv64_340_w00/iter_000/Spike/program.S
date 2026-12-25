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
li x13, 0xe61b94dfb58dc7a5
li x14, 0x8f3bafea44a0e03c
li x15, 0x43b1d8728507646e
li x16, 0x6eeaea5eea3a95f8
li x17, 0x27581c0e58e84d35
li x18, 0x682cc1ac35cf4821
li x19, 0x63f065562b4dab6c
li x20, 0x2a9344b0a5a26124
li x8, 0x3b3111cf996b6053
fmv.d.x f13, x8
li x8, 0x11211d1a90a0589b
fmv.d.x f14, x8
li x8, 0x31973c8ecacd0d02
fmv.d.x f15, x8
li x8, 0x7a9c623f532881aa
fmv.d.x f16, x8
li x8, 0xb4f143574cf5ed2f
fmv.d.x f17, x8
li x8, 0x60b207227ba9e8fe
fmv.d.x f18, x8
li x8, 0xd6e4d1158739a70c
fmv.d.x f19, x8
li x8, 0xdf79a232347c2d27
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3dd0102cf349271e
sd x10, 0(x9)
li x10, 0x482f813f6e0ad6ae
sd x10, 8(x9)
li x10, 0xc4319646889e77ba
sd x10, 16(x9)
li x10, 0xf3f636e85a924307
sd x10, 24(x9)
li x10, 0xb9fde83f24c0aef1
sd x10, 32(x9)
li x10, 0xc25ae1cc87f2d6bf
sd x10, 40(x9)
li x10, 0x449c4888d27656ff
sd x10, 48(x9)
li x10, 0xc5dd9f712c347d7e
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
flt.d x15, f17, f19
csrrs x19, fflags, x0
c.subw x14, x15
remu x18, x18, x14
c.addi16sp sp, 16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919072
fld f16, 11(x8)
csrrs x17, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x8)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, dyn
csrrs x14, fflags, x0
li x8, 2415919039
c.sw x15, 8(x8)
andi x15, x17, 1527
fence.i
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x8)
flt.d x15, f17, f14
csrrs x15, fflags, x0
c.andi x14, -13
fence.i
csrrwi x13, dpc, 20
mul x19, x18, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f15, f14, f14
csrrs x18, fflags, x0
c.li x16, 0
fleq.d x20, f15, f17
csrrs x16, fflags, x0
lui x13, 962560
fcvt.s.l f14, x16, rmm
csrrs x14, fflags, x0
lui x15, 499712
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -16
remuw x18, x16, x17
or x20, x14, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x17, x20
divu x19, x14, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f15, f19, f19, f20, rup
csrrs x17, fflags, x0
fli.d f14, 256.0
csrrs x13, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, 0
c.lui x19, 0xfffe5
slliw x15, x13, 16
fmadd.s f15, f20, f19, f19, dyn
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x19, x17
fcvt.d.l f14, x13, rmm
csrrs x19, fflags, x0
fcvt.wu.s x19, f19, rup
csrrs x13, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 15(x11)
c.nop
fcvt.lu.s x14, f19, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvt.wu.s x19, f14, rne
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srl x17, x15, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3887095829577399954 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9131271644369111107 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f15, f20, f14, rup
csrrs x13, fflags, x0
c.mv x15, x16
divu x14, x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, dyn
csrrs x17, fflags, x0
fli.d f20, 3.0
csrrs x20, fflags, x0
c.mv x20, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, -19
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 3(x10)
fence.i
li x9, 2415919067
sb x17, 0(x9)
fmsub.s f14, f16, f16, f18, rne
csrrs x17, fflags, x0
csrrwi x19, mcause, 19
fence.i
fle.d x17, f20, f14
csrrs x17, fflags, x0
sltu x14, x16, x15
fmaxm.d f14, f17, f19
csrrs x16, fflags, x0
fcvt.s.lu f18, x14, rne
csrrs x14, fflags, x0
fcvt.lu.s x18, f15, dyn
csrrs x16, fflags, x0
mulh x16, x20, x17
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 8(x8)
csrrs x14, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 12(x11)
csrrs x15, fflags, x0
csrrwi x13, frm, 14
li x11, 2415919047
fsd f16, 13(x11)
csrrs x13, fflags, x0
fleq.s x20, f18, f17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x19
fence.i
fltq.s x17, f18, f19
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x14
sraiw x18, x19, 18
and x14, x16, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, dyn
csrrs x15, fflags, x0
divuw x18, x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, dyn
csrrs x16, fflags, x0
c.li x15, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup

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