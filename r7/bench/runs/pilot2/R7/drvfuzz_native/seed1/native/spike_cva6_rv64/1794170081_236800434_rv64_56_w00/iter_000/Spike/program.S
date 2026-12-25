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
li x13, 0x5e518c82c280e125
li x14, 0x55ef90259ac3947f
li x15, 0x1c1e9a93c2edfb0
li x16, 0xc4c695c4d9af55d5
li x17, 0x388104055b4f9f37
li x18, 0xe5618810c60758ba
li x19, 0x52a1321e27ac9a6c
li x20, 0x9317920f34efd5
li x8, 0x264e79a61044cc2
fmv.d.x f13, x8
li x8, 0x722b36192f97d65f
fmv.d.x f14, x8
li x8, 0x64d30c85e16f4d43
fmv.d.x f15, x8
li x8, 0x2b5d1789994fd1ff
fmv.d.x f16, x8
li x8, 0x71f81d59cfbe4e5d
fmv.d.x f17, x8
li x8, 0x8eac841b05e59f83
fmv.d.x f18, x8
li x8, 0x49638fff8675b79b
fmv.d.x f19, x8
li x8, 0xa293d35e40e8c6bb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc5c7573fa888b2f1
sd x10, 0(x9)
li x10, 0x5ad5cfaba0767a2b
sd x10, 8(x9)
li x10, 0x141b2590c870d70c
sd x10, 16(x9)
li x10, 0x828ab6e1e8735ed3
sd x10, 24(x9)
li x10, 0x3d8e457f3a831196
sd x10, 32(x9)
li x10, 0xfb344c43440059d1
sd x10, 40(x9)
li x10, 0x5e701ad122f453f6
sd x10, 48(x9)
li x10, 0x95b7db20130ec3b3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.lu.d x13, f18, rtz
csrrs x19, fflags, x0
rem x18, x20, x13
fmax.s f16, f20, f20
csrrs x14, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 4(x9)
fsgnj.d f19, f17, f16
csrrs x13, fflags, x0
c.srli x13, 42
fleq.d x13, f20, f15
csrrs x16, fflags, x0
lui x15, 868352
li x10, 2415919060
c.ld x13, 0(x10)
div x16, x19, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f14, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919047
sb x19, 12(x9)
fence.i
fence.i
remuw x17, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x17, f14, f14
csrrs x15, fflags, x0
fdiv.s f13, f16, f13, dyn
csrrs x13, fflags, x0
li x2, 2415919057
c.sdsp x15, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x15, 31
fcvtmod.w.d x13, f19, rtz
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x16, x14, x17
fsqrt.d f18, f20, dyn
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x15, x15, 268
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rdn
csrrs x15, fflags, x0
fence.i
fcvt.s.d f13, f17, rtz
csrrs x18, fflags, x0
li x19, 1073873112
csrrw x20, dcsr, x19
fence.i
fli.s f15, 2.5
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 10126507933835494 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7603379065695765541 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919064
c.sdsp x16, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x18, x16, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x19, x16, x13
mulhsu x16, x16, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x15, 36
csrrwi x14, dcsr, 20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2264205337666134569
csrrs x18, mscratch, x13
csrrwi x14, mtval2, 13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x19
fsqrt.d f17, f15, rne
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fsub.s f16, f20, f18, rup
csrrs x14, fflags, x0
fcvt.d.l f13, x14, dyn
csrrs x17, fflags, x0
c.lui x19, 0x16
li x2, 2415919056
c.swsp x13, 0(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fadd.s f15, f19, f18, rmm
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
li x10, 2415919066
flw f18, 6(x10)
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, dyn
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.s f18, f15, f14, rtz
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x18, -1982
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x19, x16, x18
c.addiw x20, 11
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x17, -1520
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x14, x17
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 10(x10)
li x10, 2415919069
c.ld x13, 8(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 15(x9)
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 3(x11)
fcvt.s.d f20, f13, dyn
csrrs x15, fflags, x0
fltq.s x20, f19, f18
csrrs x18, fflags, x0
fence.i
c.andi x14, 30
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x17, 22
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.s x18, f16, f16
csrrs x15, fflags, x0
remuw x15, x14, x14
fminm.d f19, f16, f14
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rdn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x15, x19, x15
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 15(x11)
c.srai x14, 32
flt.d x14, f15, f15
csrrs x20, fflags, x0
fence.i
c.ebreak
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6932250147746049967 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6597023736925264162 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.d f15, f18, f16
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