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
li x13, 0x41837a3f3b232d8d
li x14, 0xd267693f46a56c69
li x15, 0x56f4ba6f454e7e25
li x16, 0xd4102d8e236aa065
li x17, 0xaa8f5475acaa6f5e
li x18, 0x31c61cb72561c748
li x19, 0xd0ce6eac7c406783
li x20, 0x6197755c52d34f77
li x8, 0x3f2f5df5471cc00a
fmv.d.x f13, x8
li x8, 0xe2fd10eadc0749be
fmv.d.x f14, x8
li x8, 0x4c350a761d79cb70
fmv.d.x f15, x8
li x8, 0x3bfb05ca1b3b1dd8
fmv.d.x f16, x8
li x8, 0xbde31c8b44659b93
fmv.d.x f17, x8
li x8, 0x8dcd4ffbe512f20f
fmv.d.x f18, x8
li x8, 0x7b04a22222a4df7b
fmv.d.x f19, x8
li x8, 0x70be45a33f067bdf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcc78d0da40cc99d3
sd x10, 0(x9)
li x10, 0xf08e4ef5e85e2714
sd x10, 8(x9)
li x10, 0x2c73b1077c41356b
sd x10, 16(x9)
li x10, 0x253aece63dac06b
sd x10, 24(x9)
li x10, 0x20b95f8cfde87a5
sd x10, 32(x9)
li x10, 0xd1c870ae0faa8d0b
sd x10, 40(x9)
li x10, 0x25889ed6e96d22fe
sd x10, 48(x9)
li x10, 0x9ec714e9adf6c50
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x13, -1605
c.srli x14, 23
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
add x17, x20, x18
fence.i
fcvt.s.d f18, f18, rup
csrrs x13, fflags, x0
mulhsu x16, x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 52
fcvt.w.d x20, f18, rne
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f18, f19, f19, f18, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x14, 432
fmv.x.d x20, f20
csrrs x14, fflags, x0
li x19, -9203380813922470425
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval, x19
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x19, x18, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f13, f18, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.or x13, x14
c.srai x13, 24
csrrwi x16, time, 6
and x20, x18, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
sltu x20, x15, x14
fadd.s f13, f20, f20, rne
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f14, f17, f16
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
mul x15, x14, x16
li x2, 2415919060
c.ldsp x16, 8(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x8)
fcvt.d.w f19, x14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -202692063046219918 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -560132573914898444 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x19
c.sub x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.andi x13, 7
fence.i
li x2, 2415919072
c.lwsp x17, 4(sp)
mulhu x16, x14, x17
feq.s x14, f14, f15
csrrs x17, fflags, x0
fltq.s x15, f16, f17
csrrs x20, fflags, x0
fcvt.lu.s x17, f14, dyn
csrrs x17, fflags, x0
fmax.d f20, f15, f19
csrrs x14, fflags, x0
srai x20, x18, 29
fli.s f20, 65536.0
csrrs x13, fflags, x0
mul x16, x14, x16
fence.i
fcvtmod.w.d x19, f19, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 264238579 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1359424599 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x13
fsub.d f14, f19, f13, rne
csrrs x13, fflags, x0
fround.s f14, f17, rne
csrrs x20, fflags, x0
fclass.d x15, f17
csrrs x17, fflags, x0
li x11, 2415919057
c.lw x13, 4(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 29
mulw x18, x14, x13
fmul.d f13, f18, f18, rmm
csrrs x20, fflags, x0
srai x13, x14, 4
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x19, 48
xor x14, x17, x13
fence.i
divu x15, x14, x18
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x13, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 0
fleq.s x19, f15, f18
csrrs x20, fflags, x0
fminm.s f18, f15, f16
csrrs x18, fflags, x0
flt.d x16, f20, f17
csrrs x19, fflags, x0
fcvt.w.s x14, f17, rdn
csrrs x14, fflags, x0
fnmsub.s f20, f20, f16, f13, rne
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, dyn
csrrs x18, fflags, x0
froundnx.d f18, f19, rtz
csrrs x20, fflags, x0
sll x15, x14, x19
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0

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