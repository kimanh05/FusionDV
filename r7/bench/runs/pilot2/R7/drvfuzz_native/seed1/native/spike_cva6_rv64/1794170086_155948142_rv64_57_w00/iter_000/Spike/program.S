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
li x13, 0x94946aad8798eb90
li x14, 0xd1b00c80ede3da2e
li x15, 0x992435f01010d896
li x16, 0x34b87371c53f8181
li x17, 0xa68e97fb4cb4ff9
li x18, 0xb40b196f36861842
li x19, 0x5459a483dd4f519
li x20, 0xb1d57dff289a36ed
li x8, 0x1e6fc9d788a2a41e
fmv.d.x f13, x8
li x8, 0xdf7b7b9b448e2bc8
fmv.d.x f14, x8
li x8, 0xad41c70fd1a83a7c
fmv.d.x f15, x8
li x8, 0xbaf4132f181f9d96
fmv.d.x f16, x8
li x8, 0x9112da1da06c621a
fmv.d.x f17, x8
li x8, 0xfbd67c2f3bca72c8
fmv.d.x f18, x8
li x8, 0x7a16a6897e33a588
fmv.d.x f19, x8
li x8, 0xb2bdf56476901eb6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfa9dc77c00d3903c
sd x10, 0(x9)
li x10, 0x6c9778490074d6a7
sd x10, 8(x9)
li x10, 0x1c8ff67bbeee3b2
sd x10, 16(x9)
li x10, 0x84fb3696216c39b8
sd x10, 24(x9)
li x10, 0xe193331aab7002dd
sd x10, 32(x9)
li x10, 0xb4b0368a050be996
sd x10, 40(x9)
li x10, 0x94dced76152d91da
sd x10, 48(x9)
li x10, 0x6e22b881c114db9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x14, x13, x18
li x12, 2415919058
fsw f16, 3(x12)
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x18, x13
slli x18, x13, 14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x13
fence.i
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fsgnj.s f19, f16, f14
csrrs x15, fflags, x0
sra x16, x20, x14
fleq.s x19, f14, f14
csrrs x18, fflags, x0
srli x17, x15, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x17
fleq.d x18, f19, f14
csrrs x19, fflags, x0
fli.d f18, inf
csrrs x14, fflags, x0
fcvt.l.s x16, f13, rup
csrrs x16, fflags, x0
srli x14, x15, 50
fli.d f15, 0x1.0p-16
csrrs x20, fflags, x0
fcvt.w.s x15, f13, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f16, f15, f17
csrrs x20, fflags, x0
li x8, 2415919064
fsd f19, 0(x8)
csrrs x13, fflags, x0
mulhu x16, x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919053
c.lw x15, 8(x9)
li x17, -4466855033433938635
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x19, time, x17
c.srli x15, 56
fsub.s f15, f18, f18, dyn
csrrs x17, fflags, x0
fmin.d f13, f15, f20
csrrs x13, fflags, x0
fcvt.d.l f16, x20, rtz
csrrs x14, fflags, x0
fcvt.s.d f20, f19, dyn
csrrs x20, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 3(x12)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 16(x12)
c.li x18, 6
fcvt.wu.d x16, f16, dyn
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x20
li x11, 2415919046
fsd f15, 16(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2465265370188749441 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -900609091724744211 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.or x15, x13
slliw x14, x15, 15
rem x14, x18, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x18
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, dyn
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f19, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x18, x20, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x20, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
ori x17, x17, 857
fltq.d x19, f19, f16
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 36
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x18
csrrci x13, frm, 7
fence.i
fmv.w.x f20, x19
csrrs x17, fflags, x0
fltq.d x19, f20, f15
csrrs x19, fflags, x0
fence.i
c.or x14, x13
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x18, x14
fence.i
fmadd.s f19, f14, f14, f14, rdn
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x16, x17, 2
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x15, x20, x19
fltq.s x16, f19, f16
csrrs x20, fflags, x0
fence.i
feq.d x13, f19, f14
csrrs x15, fflags, x0
fence.i
c.srai x15, 13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x18, x17, -1335
fmin.s f18, f19, f17
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x16, x20, x20
fleq.s x16, f13, f15
csrrs x14, fflags, x0
fence.i
fltq.s x20, f19, f20
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x17, 0x14
remu x13, x15, x13
csrrsi x18, frm, 15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 8
sltu x15, x15, x19
fsgnjx.s f15, f19, f20
csrrs x19, fflags, x0
fminm.s f17, f16, f18
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x15
srli x15, x13, 48
li x11, 2415919061
ld x14, 2(x11)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x15, f17, f19
csrrs x14, fflags, x0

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