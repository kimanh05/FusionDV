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
li x13, 0xf67f4ac8b6e1fb8
li x14, 0x9639c2a211698346
li x15, 0xfc6e78487e06ba29
li x16, 0xde397236dd0880b0
li x17, 0xf434464cad82fe7c
li x18, 0xcb9cd030f1b27dcc
li x19, 0x12a16a9ac100793a
li x20, 0x6a7a1d95e57f0e6c
li x8, 0x934cdd1a1d88b052
fmv.d.x f13, x8
li x8, 0xeb7271048bd89db8
fmv.d.x f14, x8
li x8, 0x1b7244b04fb56963
fmv.d.x f15, x8
li x8, 0xc0484ee13b39b25c
fmv.d.x f16, x8
li x8, 0x66f4760f1b4bad1f
fmv.d.x f17, x8
li x8, 0xa76169ef9bc74235
fmv.d.x f18, x8
li x8, 0x5814d36b68c5dd28
fmv.d.x f19, x8
li x8, 0x103633aed00a0fa4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1fed702db6cee1fc
sd x10, 0(x9)
li x10, 0xb06a34406a28b426
sd x10, 8(x9)
li x10, 0xdfc91f673004c5ee
sd x10, 16(x9)
li x10, 0x4aaf3ab4bf8d8a60
sd x10, 24(x9)
li x10, 0x16555f43d7df0689
sd x10, 32(x9)
li x10, 0x6b417e1bb7051e44
sd x10, 40(x9)
li x10, 0x8fe8fdce6862e49d
sd x10, 48(x9)
li x10, 0x8e632b259762eb1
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
fmsub.s f18, f14, f17, f16, rdn
csrrs x17, fflags, x0
li x14, -3962596684464576572
csrrs x16, mscratch, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x17, x17, 114
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x2, 2415919036
c.lwsp x16, 16(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f16, f20, f20, rup
csrrs x13, fflags, x0
li x10, 2415919060
c.ld x15, 16(x10)
lui x15, 544768
c.addiw x19, 5
fnmsub.d f19, f15, f16, f14, rdn
csrrs x18, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 14(x9)
li x8, 2415919053
sb x20, 6(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fmul.d f16, f13, f13, rmm
csrrs x19, fflags, x0
divu x17, x14, x20
divw x17, x16, x16
li x12, 2415919060
c.ld x13, 0(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x14
slliw x16, x17, 29
fleq.d x13, f19, f17
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, 23
fmadd.s f18, f19, f19, f15, dyn
csrrs x16, fflags, x0
fence.i
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 13(x10)
csrrs x18, fflags, x0
fence.i
sltiu x19, x16, -585
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x18
fsub.d f14, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x15, -8
fmul.s f13, f18, f16, dyn
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x18, x19
div x18, x13, x15
fence.i
fnmsub.s f14, f13, f20, f15, rne
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x8)
fdiv.d f14, f15, f17, rdn
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x20
mulh x19, x20, x15
fminm.s f14, f13, f20
csrrs x15, fflags, x0
c.xor x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x15
fence.i
froundnx.d f20, f14, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 3190656198206788087
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x14, mscratch, x16
li x18, 9119150797011466371
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x20, time, x18
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x19, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fround.d f20, f15, dyn
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x13, x13, -682
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f18, f20, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x13, x13, -364
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
fcvt.s.wu f20, x18, rmm
csrrs x13, fflags, x0
csrrwi x16, dscratch1, 6
fmax.s f13, f14, f17
csrrs x15, fflags, x0
fli.d f16, 8.0
csrrs x18, fflags, x0
fnmadd.s f15, f20, f20, f20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f13, 0x1.0p-3
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x15, x14
fcvt.s.w f16, x13, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f13, f19, f19, f20, rup
csrrs x15, fflags, x0
fence.i
fmadd.s f17, f15, f14, f18, dyn
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 10
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4731903500073590427 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4900597587236109429 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x15, -560
fmaxm.d f17, f16, f19
csrrs x14, fflags, x0
srl x15, x16, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x20, x14
fcvt.d.s f17, f18
csrrs x17, fflags, x0
fmsub.s f14, f17, f15, f20, rne
csrrs x14, fflags, x0
li x2, 2415919046
c.lwsp x13, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f14, f19, f13, f17, rne
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
remuw x19, x19, x13
fence.i
fence.i
fdiv.d f15, f17, f20, rne
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x12)
li x11, 2415919069
lw x14, 4(x11)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fmax.s f15, f13, f18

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