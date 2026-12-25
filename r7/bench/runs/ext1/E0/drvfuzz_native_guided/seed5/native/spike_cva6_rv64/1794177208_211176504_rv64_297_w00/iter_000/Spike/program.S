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
li x13, 0xc939026a250499aa
li x14, 0x83332bfaf012e2e1
li x15, 0x7c11835865692ae
li x16, 0x9bb926e112594b28
li x17, 0x29636eb706e98e2f
li x18, 0xc4d677eaa43b040b
li x19, 0xb3e189af42491efd
li x20, 0x7904a56b3babb05b
li x8, 0xf8a2f3ee8eda8cba
fmv.d.x f13, x8
li x8, 0xd5941f16037c2628
fmv.d.x f14, x8
li x8, 0xc2e179ec072fb7ba
fmv.d.x f15, x8
li x8, 0x1238aa211c79dc19
fmv.d.x f16, x8
li x8, 0xf34a08ca0ee84d60
fmv.d.x f17, x8
li x8, 0x4a7495c62ff65c6
fmv.d.x f18, x8
li x8, 0xbd8f4008309afe77
fmv.d.x f19, x8
li x8, 0x928db0223c911817
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x82dbb75ee17d98b9
sd x10, 0(x9)
li x10, 0x8516390c14a9b9c5
sd x10, 8(x9)
li x10, 0x68f18078061b2efb
sd x10, 16(x9)
li x10, 0x57d80f14113a8c19
sd x10, 24(x9)
li x10, 0xb7c914fe1beb567c
sd x10, 32(x9)
li x10, 0xfbebbf767559a3b2
sd x10, 40(x9)
li x10, 0x42a9abd3ce392229
sd x10, 48(x9)
li x10, 0x4170db2cbe032c53
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x16, x17, x16
sltiu x15, x16, 1603
xori x14, x14, -223
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f19, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.d f14, f19, f16
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919037
lhu x13, 2(x11)
fence.i
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 7(x8)
c.xor x13, x15
fence.i
div x14, x15, x20
fnmsub.d f13, f15, f17, f19, dyn
csrrs x16, fflags, x0
csrrwi x19, fcsr, 24
csrrci x19, frm, 2
fclass.s x16, f19
csrrs x19, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 11(x9)
c.sub x14, x13
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x19, x15
flt.s x18, f20, f16
csrrs x20, fflags, x0
sra x20, x18, x13
c.addw x13, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x17, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f18, f15, f20, f20, dyn
csrrs x17, fflags, x0
c.lui x13, 0x1f
fence.i
fmul.s f20, f14, f15, dyn
csrrs x14, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
divuw x18, x18, x18
fleq.d x20, f15, f16
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 0(x9)
li x11, 2415919048
lwu x20, 3(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 244055828 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 4(x8)
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x18, 434
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
li x14, 4608655540928951105
csrrs x13, mtval, x14
fminm.d f15, f13, f17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
srl x14, x17, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7796336518473247426 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1145472694890783978 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x17, x17, x19
csrrci x17, cycle, 27
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, dyn
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1314111035 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3527133696 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x19, cycle, 14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f18, f17, f15, f14, rne
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x13
fnmsub.d f20, f13, f17, f14, dyn
csrrs x18, fflags, x0
c.andi x13, 28
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.sub x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -2
fle.d x15, f19, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 15(x12)
fli.s f19, 0.875
csrrs x14, fflags, x0
c.lui x17, 0xfffe7
fsqrt.d f13, f19, dyn
csrrs x16, fflags, x0
li x17, 15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x20, fflags, x17
fle.s x15, f16, f19
csrrs x15, fflags, x0
c.li x18, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x14
fminm.s f14, f20, f13
csrrs x15, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 7(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x14, 639
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 51
fcvt.d.lu f14, x18, rtz
csrrs x20, fflags, x0
fence.i
fnmadd.s f19, f16, f13, f20, dyn
csrrs x14, fflags, x0
mulh x20, x19, x20
remuw x13, x13, x20
remuw x15, x18, x18
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x17, x18
li x8, 2415919058
fsd f15, 2(x8)
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup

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