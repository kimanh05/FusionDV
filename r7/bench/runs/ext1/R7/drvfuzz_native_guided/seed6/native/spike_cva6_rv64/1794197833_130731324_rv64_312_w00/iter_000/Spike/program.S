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
li x13, 0x4520ebb3f7a4b8c9
li x14, 0x86e6b8a31832066e
li x15, 0x2e3d8158af923cd5
li x16, 0x47995953b1f6af15
li x17, 0xdebfbfc99045a292
li x18, 0x976155131bb0280d
li x19, 0x2a32a3edd40bf65
li x20, 0xe6fdd9e31e50a6e3
li x8, 0x42f7d95cf9e2a15a
fmv.d.x f13, x8
li x8, 0x7d0848f347a7747a
fmv.d.x f14, x8
li x8, 0x92f92bee2802dece
fmv.d.x f15, x8
li x8, 0xf12312af2758a916
fmv.d.x f16, x8
li x8, 0xeec37bf8d800fa70
fmv.d.x f17, x8
li x8, 0x95f737d16d619bde
fmv.d.x f18, x8
li x8, 0xbe5433077b7368b7
fmv.d.x f19, x8
li x8, 0x9624f630e5e4a929
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf821b24db726ead4
sd x10, 0(x9)
li x10, 0x4c2ee72dc12c87f
sd x10, 8(x9)
li x10, 0xfc787a6a344d78ef
sd x10, 16(x9)
li x10, 0x22281f29e293aee4
sd x10, 24(x9)
li x10, 0x6c7fd4d6f73a3273
sd x10, 32(x9)
li x10, 0x2936092da03cc7d0
sd x10, 40(x9)
li x10, 0xf530b0ebb366186f
sd x10, 48(x9)
li x10, 0x86b02ab4068fa4c9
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f16, f16, f18, dyn
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
fence.i
fmaxm.s f14, f14, f17
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x17, fflags, x0
csrrsi x19, mtval, 16
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x19, x17
c.lui x18, 0x6
fcvt.s.lu f15, x17, dyn
csrrs x13, fflags, x0
fleq.d x17, f18, f15
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x19, f13, f20
csrrs x15, fflags, x0
mul x16, x19, x18
csrrci x18, dpc, 30
fnmadd.d f19, f20, f15, f15, rtz
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rtz
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x19, x15, 63
fli.s f20, 65536.0
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x14, -15
fmul.s f19, f16, f14, rup
csrrs x13, fflags, x0
fence.tso
mul x15, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.d f15, f15, rmm
csrrs x20, fflags, x0
lui x20, 16384
fence.i
li x12, 2415919054
c.sd x13, 16(x12)
slti x19, x13, -882
div x14, x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x15
fence.i
fence.i
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 3(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x18
fltq.d x14, f17, f19
csrrs x20, fflags, x0
fmax.d f20, f15, f16
csrrs x15, fflags, x0
li x2, 2415919054
c.ldsp x20, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x14, -1339
li x9, 2415919060
sw x15, 5(x9)
fltq.d x14, f19, f20
csrrs x19, fflags, x0
c.li x17, 6
fmaxm.d f18, f14, f17
csrrs x19, fflags, x0
fmv.w.x f18, x20
csrrs x15, fflags, x0
fence.i
c.sub x14, x14
c.addi x14, 18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x17, -1630
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rne
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -21
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f14, f19, f20, f18, dyn
csrrs x16, fflags, x0
c.add x13, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
sub x17, x17, x17
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x17
remu x14, x17, x20
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x9)
c.sub x13, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f20, f13, f19
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 0(x10)
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1464318621 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2611557612 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
mulhu x16, x15, x19
fcvt.d.lu f16, x16, rmm
csrrs x19, fflags, x0
fence.i
li x11, 2415919056
lh x20, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
and x19, x19, x18
li x8, 2415919068
fsw f20, 12(x8)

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