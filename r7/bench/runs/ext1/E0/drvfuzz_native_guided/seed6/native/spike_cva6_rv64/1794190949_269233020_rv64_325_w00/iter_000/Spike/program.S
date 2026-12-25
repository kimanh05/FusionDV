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
li x13, 0x1cbfedf78c07db28
li x14, 0xc1dd737290177497
li x15, 0x21df22b7a3819ff3
li x16, 0x530ba10312b98e2b
li x17, 0x98f3baa938211638
li x18, 0x8584172139e80efb
li x19, 0xd50010f70661da76
li x20, 0x7f910956bce926f4
li x8, 0xb04b4d5e9b3e127a
fmv.d.x f13, x8
li x8, 0xe6486ea61641635d
fmv.d.x f14, x8
li x8, 0x667491c71d764751
fmv.d.x f15, x8
li x8, 0x8b1ad52a9951da24
fmv.d.x f16, x8
li x8, 0xc9628cd622de7815
fmv.d.x f17, x8
li x8, 0x77236a5f5392467e
fmv.d.x f18, x8
li x8, 0xa81ae9b21960da78
fmv.d.x f19, x8
li x8, 0xb69559a3106ce504
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc26daf42dbf8b20a
sd x10, 0(x9)
li x10, 0xc40618e8ad9501df
sd x10, 8(x9)
li x10, 0xabe1516ba728c7b2
sd x10, 16(x9)
li x10, 0xb4a8f86ce543b2e0
sd x10, 24(x9)
li x10, 0x88fb78abb91dd651
sd x10, 32(x9)
li x10, 0x36b9edd7427e8bb0
sd x10, 40(x9)
li x10, 0x59f467fea9e482d8
sd x10, 48(x9)
li x10, 0xbca24ef6cc42301d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x8, 2415919034
lbu x16, 8(x8)
fence.i
fence.tso
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 10(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f13, f15, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.d f20, f18, rne
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x17, x13, 61
fmv.w.x f20, x14
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addw x15, x14
li x9, 2415919053
c.sw x15, 16(x9)
li x8, 2415919057
c.sw x14, 4(x8)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 13(x11)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mul x20, x18, x20
fsgnjx.s f18, f17, f19
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
remu x13, x14, x15
fleq.s x20, f13, f19
csrrs x17, fflags, x0
div x16, x18, x16
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
fmaxm.s f13, f13, f19
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2284390047 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 10435747 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fli.s f16, 0.3125
csrrs x15, fflags, x0
fcvt.s.d f16, f13, dyn
csrrs x14, fflags, x0
c.lui x16, 0x1
csrrci x14, mtval, 22
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x14, x15
li x11, 2415919050
fsd f19, 2(x11)
csrrs x19, fflags, x0
fence.i
fcvt.d.s f20, f15
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f15, f13, f13, f16, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8459026953421949158 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8893536633522143948 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
subw x16, x20, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x15, x19, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 30
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 9(x11)
fcvt.s.w f17, x20, rmm
csrrs x14, fflags, x0
c.andi x13, -6
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x19
li x2, 2415919052
c.sdsp x18, 8(sp)
fcvt.w.s x15, f19, dyn
csrrs x17, fflags, x0
add x18, x19, x18
li x9, 2415919055
lhu x17, 4(x9)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 5(x9)
li x8, 2415919042
c.sw x13, 16(x8)
div x20, x16, x13
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 12(x9)
csrrs x16, fflags, x0
fence.i
fence.i
fcvt.s.wu f15, x17, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f13, f18, f15
csrrs x20, fflags, x0
fcvt.s.lu f20, x17, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x19, 1005
fltq.s x16, f18, f13
csrrs x13, fflags, x0
fleq.s x20, f20, f17
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f13, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fnmadd.d f20, f20, f17, f17, rtz
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x17, x19
fence.i
remw x16, x15, x16
csrrci x13, time, 19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x14
fnmsub.s f18, f19, f19, f19, dyn
csrrs x17, fflags, x0
add x18, x13, x18
c.addi x17, 13
mul x16, x15, x13
c.li x15, 25
divuw x13, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 2(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand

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