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
li x13, 0x3e43876cc238602e
li x14, 0x54c00a316135751f
li x15, 0x1e177dd1ccfadcf6
li x16, 0xb6f6809f7c505a61
li x17, 0xa02122caf159cbf5
li x18, 0x6570294d1fa8d46f
li x19, 0x4bfd1ede445fc1a6
li x20, 0xdec13e390e54220f
li x8, 0xef84716a439f407f
fmv.d.x f13, x8
li x8, 0xa658bf5637444b2a
fmv.d.x f14, x8
li x8, 0x3e038960643ca864
fmv.d.x f15, x8
li x8, 0xe4eb5b4fa8d20d94
fmv.d.x f16, x8
li x8, 0xf2320310309cc72c
fmv.d.x f17, x8
li x8, 0x5bbc124c72f9cbe7
fmv.d.x f18, x8
li x8, 0x2a27e3e38321a2dc
fmv.d.x f19, x8
li x8, 0xbde582764a5ae8a2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4b05fad8b98e9c4e
sd x10, 0(x9)
li x10, 0x8dd0f5fb80352461
sd x10, 8(x9)
li x10, 0x19c4b3f130695033
sd x10, 16(x9)
li x10, 0x8310b161c6d4d56c
sd x10, 24(x9)
li x10, 0x86109bd7a6d4760e
sd x10, 32(x9)
li x10, 0xa54a82c96c6820ae
sd x10, 40(x9)
li x10, 0x89f5f55f7936bb25
sd x10, 48(x9)
li x10, 0x90eed3d9d233df4e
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
fltq.s x17, f19, f17
csrrs x14, fflags, x0
fmax.d f16, f14, f19
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 18
sltu x14, x17, x13
fmaxm.s f16, f14, f19
csrrs x18, fflags, x0
fmax.d f18, f13, f19
csrrs x13, fflags, x0
remw x18, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
c.add x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
fcvt.l.d x18, f18, rtz
csrrs x15, fflags, x0
fminm.s f17, f14, f20
csrrs x15, fflags, x0
froundnx.s f16, f16, dyn
csrrs x14, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 2(x8)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 1(x8)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f17, f14, f19
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x17
xori x15, x16, -428
li x14, 3
csrrc x18, frm, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 229901912 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3644777529 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.add x20, x14
fcvt.s.lu f14, x16, dyn
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 5(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulhsu x14, x18, x14
fence.i
fle.d x15, f15, f15
csrrs x13, fflags, x0
fence.i
c.addiw x13, -2
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rne
csrrs x20, fflags, x0
mulh x17, x19, x20
and x15, x16, x18
fcvtmod.w.d x16, f15, rtz
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x17, x19
fcvt.l.s x17, f18, dyn
csrrs x13, fflags, x0
divu x14, x14, x13
mulw x16, x14, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x13, 0
fcvt.s.d f13, f15, rtz
csrrs x17, fflags, x0
mul x15, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x14, x19, x14
fmsub.s f14, f14, f20, f14, dyn
csrrs x15, fflags, x0
fmsub.d f16, f19, f16, f20, dyn
csrrs x16, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 8(x8)
li x18, 2655906685149397122
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x14, cycle, x18
li x11, 2415919034
lw x19, 4(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x14, x16
sllw x19, x18, x16
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x17
c.add x18, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, rtz
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x17, x16, 84
remw x14, x20, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fnmsub.s f14, f17, f13, f13, dyn
csrrs x17, fflags, x0
lui x17, 339968
li x2, 2415919060
c.swsp x16, 4(sp)
fcvt.s.wu f13, x16, dyn
csrrs x14, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnjn.d f14, f13, f13
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
c.nop
fmv.d.x f16, x13
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x15
fmsub.d f14, f16, f17, f14, rmm
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x18
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
c.ebreak
mulhsu x15, x16, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x17, x17, 187
fltq.s x18, f18, f16
csrrs x13, fflags, x0
fclass.d x16, f20
csrrs x16, fflags, x0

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