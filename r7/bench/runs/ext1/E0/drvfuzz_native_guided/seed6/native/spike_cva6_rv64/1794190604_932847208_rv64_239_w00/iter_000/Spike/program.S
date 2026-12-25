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
li x13, 0x10b9a89f9929115b
li x14, 0x5deaf4e3b8b94e21
li x15, 0xbc868be48630a377
li x16, 0xb36bbe21f82b8888
li x17, 0xdc76ae28d159c0d3
li x18, 0xa49d08792381126a
li x19, 0x98711c13d3112e5c
li x20, 0x3c071d11380f5c9f
li x8, 0x8397380d1a75b11f
fmv.d.x f13, x8
li x8, 0xaa41e434ebdd227
fmv.d.x f14, x8
li x8, 0xbb90796de61b6c98
fmv.d.x f15, x8
li x8, 0xf6421cca6de92277
fmv.d.x f16, x8
li x8, 0x37bcf3035b25be4
fmv.d.x f17, x8
li x8, 0xfd16c36757e8e2e2
fmv.d.x f18, x8
li x8, 0xa3b03520cb98f833
fmv.d.x f19, x8
li x8, 0xc17ad508864ca0e0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x50906780be128a4d
sd x10, 0(x9)
li x10, 0xfcb36e0d807f1c87
sd x10, 8(x9)
li x10, 0x3397da528033449a
sd x10, 16(x9)
li x10, 0xbc28511e3a3594d0
sd x10, 24(x9)
li x10, 0xe6328200b321385d
sd x10, 32(x9)
li x10, 0x3c8a78960bb2af3a
sd x10, 40(x9)
li x10, 0x9757f68124dd61d7
sd x10, 48(x9)
li x10, 0xef45ae6a93ae5978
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
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x20, -1194
fcvt.s.wu f14, x16, dyn
csrrs x18, fflags, x0
froundnx.s f16, f13, rtz
csrrs x18, fflags, x0
li x19, -5139908564966847342
csrrc x16, mscratch, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f13, f15, rdn
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f20, f13, f16, f17, rtz
csrrs x18, fflags, x0
mulh x19, x17, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x17, x20
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x9)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 8(x8)
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x13, 0x6
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x15, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x19, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fdiv.d f13, f18, f15, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x13, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f15, f20, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f19, f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 1496
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fadd.s f13, f14, f15, dyn
csrrs x18, fflags, x0
c.andi x14, -25
c.slli x16, 18
csrrwi x15, fflags, 9
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.d x20, f13, rup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x18, 0x2
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, -1810
fence.i
fence.i
li x2, 2415919067
c.sdsp x17, 0(sp)
mulw x16, x13, x18
c.li x15, 10
li x9, 2415919038
fld f19, 1(x9)
csrrs x18, fflags, x0
srl x14, x18, x14
fmul.d f15, f17, f16, rup
csrrs x15, fflags, x0
srl x16, x16, x15
fence.i
c.slli x13, 63
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi x18, -31
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x15
c.srli x15, 35
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x16, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x14, x20, x16
li x12, 2415919065
flw f19, 1(x12)
csrrs x18, fflags, x0
fence.i
c.ebreak
fli.d f18, 0.4375
csrrs x15, fflags, x0
lui x20, 671744
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 0(x12)
fence.i
c.or x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f14, f15, f20
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x15
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x17, x14, x17
fcvt.s.l f17, x20, dyn
csrrs x14, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 12(x9)
fmaxm.d f20, f16, f15
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x17, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
slliw x17, x14, 26
fminm.s f18, f14, f15
csrrs x14, fflags, x0
fence.tso
mul x17, x19, x20
fcvt.w.d x17, f18, rne
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x14, x14, x19
mulh x14, x13, x15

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