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
li x13, 0xe2b8d9729f28e716
li x14, 0x51b1ce8d6718e4c5
li x15, 0x42efb31734527152
li x16, 0xdb5de4b65860cb37
li x17, 0x7a442a835e8937a7
li x18, 0x8fa22c78f0dd8e10
li x19, 0x63504128f9019121
li x20, 0xa2485dda65c5c7aa
li x8, 0x29e33b7afd2ca2cb
fmv.d.x f13, x8
li x8, 0x8761dd50cc532698
fmv.d.x f14, x8
li x8, 0xbe256e52367cb0b5
fmv.d.x f15, x8
li x8, 0x6882b1e13579ec32
fmv.d.x f16, x8
li x8, 0xfcba6bb104eb2574
fmv.d.x f17, x8
li x8, 0x12ff372ac972919d
fmv.d.x f18, x8
li x8, 0xf342c8b6aebcdfe4
fmv.d.x f19, x8
li x8, 0x9b271d327aa7ea24
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3853da09e2ccdd01
sd x10, 0(x9)
li x10, 0x77143796aebc9745
sd x10, 8(x9)
li x10, 0x53be12baf894432d
sd x10, 16(x9)
li x10, 0xb7dc4b1d1a141081
sd x10, 24(x9)
li x10, 0x1bcd9162f0b76727
sd x10, 32(x9)
li x10, 0x47b76d8ec5eb1650
sd x10, 40(x9)
li x10, 0x1445b2e3186b87d1
sd x10, 48(x9)
li x10, 0x9adc11dd9cca8408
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x13, f19, f20
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x15, fflags, x0
remuw x20, x13, x20
sraw x17, x17, x13
fmul.s f16, f20, f13, rne
csrrs x14, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 1(x10)
li x11, 2415919043
sh x13, 14(x11)
fcvt.lu.d x13, f14, rdn
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.wu f19, x13
csrrs x16, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
divw x20, x16, x19
fsgnjn.d f17, f15, f13
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, rup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x12, 2415919069
fsw f16, 14(x12)
csrrs x15, fflags, x0
li x14, -8178140085426707167
csrrs x13, dscratch0, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x15, x19
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 12(x10)
csrrs x14, fflags, x0
addw x18, x18, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x14
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 4(x9)
rem x17, x17, x16
fcvt.lu.s x20, f15, dyn
csrrs x19, fflags, x0
fltq.s x15, f19, f17
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x16
fence.i
srli x17, x20, 14
fcvt.d.wu f14, x13
csrrs x20, fflags, x0
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
li x11, 2415919037
fld f13, 8(x11)
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fnmadd.d f20, f17, f16, f17, dyn
csrrs x14, fflags, x0
mulw x15, x14, x13
addw x14, x13, x16
fnmsub.d f14, f18, f15, f19, rne
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 25
addw x15, x14, x13
sub x16, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x16, x18, x19
fence.i
fadd.d f19, f14, f17, rdn
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 12(x10)
fmaxm.s f14, f14, f19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x14
li x8, 2415919038
sd x19, 15(x8)
li x12, 2415919054
sb x17, 10(x12)
fence.i
li x12, 2415919052
lhu x18, 14(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x15, 0xffff7
fltq.s x13, f18, f16
csrrs x16, fflags, x0
fli.s f17, 0.875
csrrs x18, fflags, x0
fminm.s f17, f13, f13
csrrs x13, fflags, x0
fcvt.s.l f13, x20, rup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
c.slli x18, 21
fmv.w.x f18, x19
csrrs x15, fflags, x0
c.addw x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x20, rne
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x2, 2415919070
c.ldsp x19, 8(sp)
fcvt.s.w f18, x19, dyn
csrrs x18, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x12)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
sllw x15, x18, x15
fence.i
xori x14, x14, 1271
fence.i
fsgnjx.d f17, f14, f18
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, dyn
csrrs x18, fflags, x0
addi x15, x17, -1979
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
srai x18, x18, 12
c.ebreak
rem x18, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2210011194317447210 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1253140708147657075 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup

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