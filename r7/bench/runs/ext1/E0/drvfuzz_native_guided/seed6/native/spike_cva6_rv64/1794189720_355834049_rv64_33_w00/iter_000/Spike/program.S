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
li x13, 0xf09c24e4166b0c7b
li x14, 0xcd9df0dc1c8e3798
li x15, 0xa014e3400af84f99
li x16, 0x5a3873c48116a4a7
li x17, 0x93b3a3273e37798e
li x18, 0x16bec9e157b3654
li x19, 0x3121b1b3c5a59dd4
li x20, 0xf569f2f3110e95ca
li x8, 0x27aed5fc2ccf35d4
fmv.d.x f13, x8
li x8, 0x5319fe1e3d6ce4bd
fmv.d.x f14, x8
li x8, 0xa8c3ada9ea74caab
fmv.d.x f15, x8
li x8, 0xa408c20faf8a3c65
fmv.d.x f16, x8
li x8, 0xc041c79d2c866d6d
fmv.d.x f17, x8
li x8, 0xcbb35405379f3717
fmv.d.x f18, x8
li x8, 0x6e85b283fb370f28
fmv.d.x f19, x8
li x8, 0xf0147b4199b35395
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xafe9433df35b431a
sd x10, 0(x9)
li x10, 0x78d6db9c10ce0f92
sd x10, 8(x9)
li x10, 0xd7c738c14e9abfa8
sd x10, 16(x9)
li x10, 0xed08cf7af2e041bd
sd x10, 24(x9)
li x10, 0xbce7d88600c97f3e
sd x10, 32(x9)
li x10, 0x3438417145a605a2
sd x10, 40(x9)
li x10, 0x5d55be08b16cd466
sd x10, 48(x9)
li x10, 0xf5cd57d7ca87c223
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
fcvt.s.l f20, x15, rmm
csrrs x15, fflags, x0
li x9, 2415919052
flw f19, 0(x9)
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x18, f20, f16
csrrs x18, fflags, x0
fmsub.s f19, f13, f16, f13, rtz
csrrs x16, fflags, x0
addiw x19, x18, 260
addiw x18, x20, 1334
fleq.d x15, f13, f16
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x15
divuw x15, x16, x17
c.srai x14, 54
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 12(x11)
div x19, x17, x15
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x19, x15
fltq.d x14, f14, f15
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x15, fflags, x0
andi x14, x15, 1747
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
fsgnjn.d f15, f19, f14
csrrs x18, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
c.nop
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
remu x14, x20, x17
addiw x19, x13, -1389
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x16, x20, x17
fmsub.d f16, f17, f17, f13, dyn
csrrs x13, fflags, x0
li x10, 2415919050
lwu x17, 4(x10)
slti x17, x14, -825
fmv.w.x f18, x16
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x9)
remw x13, x18, x15
divuw x15, x20, x19
fence.i
froundnx.s f14, f14, rdn
csrrs x20, fflags, x0
sll x13, x20, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x15
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 3(x8)
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x20, 28
fmsub.d f14, f19, f19, f19, rup
csrrs x19, fflags, x0
fmv.w.x f18, x15
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 242048860768332694 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1753871163673785448 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f15, f17, rdn
csrrs x16, fflags, x0
sraw x19, x18, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x15, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x13, 48
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2181797362334966740
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval2, x15
fltq.s x16, f16, f18
csrrs x16, fflags, x0
fadd.d f20, f15, f15, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x18, x18, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
li x10, 2415919048
lwu x20, 7(x10)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 11(x11)
remu x16, x18, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x16, x20
fle.d x14, f15, f16
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f15, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x15, fflags, x0
fle.d x16, f17, f18
csrrs x16, fflags, x0
fdiv.s f17, f18, f16, dyn
csrrs x13, fflags, x0
csrrci x13, cycle, 0
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 20
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x20
mul x15, x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, 11
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
fcvt.wu.s x19, f17, rtz
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x17, -3472214072230881414
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.d f14, f20, rup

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