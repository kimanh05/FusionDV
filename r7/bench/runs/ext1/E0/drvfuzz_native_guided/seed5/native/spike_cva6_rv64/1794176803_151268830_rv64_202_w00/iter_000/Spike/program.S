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
li x13, 0x4bdc642a9e1778a0
li x14, 0x12cec63b48d9b85b
li x15, 0xf976f57101968551
li x16, 0x2e9784192a748904
li x17, 0x8da62c3015a0f631
li x18, 0x9d656186f0202a4f
li x19, 0x56a253e6eb3381bc
li x20, 0x728f0a5e84957051
li x8, 0x38d46ea943b499b4
fmv.d.x f13, x8
li x8, 0x60ba762c5a9a0175
fmv.d.x f14, x8
li x8, 0x8b12e645abe25189
fmv.d.x f15, x8
li x8, 0xd71f51053a421fc3
fmv.d.x f16, x8
li x8, 0xea3d8da3f9f48f2f
fmv.d.x f17, x8
li x8, 0x49e4cb1d421c99b0
fmv.d.x f18, x8
li x8, 0x5f1abfdc07fd6388
fmv.d.x f19, x8
li x8, 0xff8378c5098ceda5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9980c3b9a41ac1e
sd x10, 0(x9)
li x10, 0x7b688f3c881206b4
sd x10, 8(x9)
li x10, 0x28bcd48f167888d5
sd x10, 16(x9)
li x10, 0xcaaa0b94ebb45270
sd x10, 24(x9)
li x10, 0x1e04d6240919c330
sd x10, 32(x9)
li x10, 0xa79aa5e33308758e
sd x10, 40(x9)
li x10, 0x14f44e1a4d76f160
sd x10, 48(x9)
li x10, 0xf7d7d5338330a9e3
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
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -8
fnmsub.s f20, f18, f17, f14, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f20, f18, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x17, x18, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x17, fflags, x0
fmaxm.s f19, f15, f19
csrrs x18, fflags, x0
csrrci x15, mtval2, 18
fmaxm.s f13, f17, f20
csrrs x19, fflags, x0
divw x19, x16, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x18
c.srai x14, 52
fleq.d x13, f19, f14
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
fmaxm.s f20, f20, f18
csrrs x19, fflags, x0
c.addw x15, x14
c.sub x14, x13
mul x19, x14, x19
fminm.s f15, f16, f15
csrrs x16, fflags, x0
fence.i
fcvt.wu.d x15, f13, dyn
csrrs x16, fflags, x0
fmv.w.x f18, x19
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x16, x17, x18
c.or x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919039
flw f14, 13(x11)
csrrs x15, fflags, x0
fence.i
csrrsi x17, fcsr, 28
li x8, 2415919054
flw f13, 13(x8)
csrrs x17, fflags, x0
fcvt.wu.s x14, f16, rtz
csrrs x16, fflags, x0
c.addw x14, x13
fle.d x19, f16, f19
csrrs x15, fflags, x0
fcvt.d.wu f15, x18
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7812339544024874776 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2131689594367741249 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmv.x.w x20, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 16
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x16, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f17, x19, rup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x15, f15, f18
csrrs x19, fflags, x0
fence.i
or x18, x13, x17
div x17, x13, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x19, x20
c.nop
fsgnj.d f14, f13, f15
csrrs x20, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f20, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.s f13, f14, rne
csrrs x16, fflags, x0
fcvt.wu.s x17, f14, rup
csrrs x13, fflags, x0
addiw x16, x18, -678
fcvt.s.l f14, x17, dyn
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x17
fmadd.d f15, f20, f20, f15, rne
csrrs x15, fflags, x0
fence.i
sra x16, x16, x20
feq.d x14, f14, f19
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919060
c.swsp x13, 12(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f18, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f20, f17, rtz
csrrs x18, fflags, x0
c.addw x15, x15
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 3(x11)
csrrs x19, fflags, x0
li x17, 8567664966557980488
csrrw x17, dpc, x17
c.lui x20, 0xffff7
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x13
andi x17, x14, -390
fence.i
mulhsu x19, x14, x16
fmadd.d f18, f17, f17, f16, rdn
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919068
ld x19, 10(x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup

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