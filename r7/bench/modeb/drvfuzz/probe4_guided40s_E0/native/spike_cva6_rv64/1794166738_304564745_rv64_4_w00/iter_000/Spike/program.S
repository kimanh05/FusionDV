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
li x13, 0x7fffab7946726415
li x14, 0xb9a91a4bd734d363
li x15, 0x7ac7647db8a9cbe7
li x16, 0xe195fbfb748049f2
li x17, 0x61c96566030f9969
li x18, 0xf1aa507b7044f39e
li x19, 0x57b52d937b98d339
li x20, 0xc61338a5662658e3
li x8, 0x4e129484c02f3357
fmv.d.x f13, x8
li x8, 0xdeb7e32c90b833e7
fmv.d.x f14, x8
li x8, 0xa6e8f90bf0809fa1
fmv.d.x f15, x8
li x8, 0x2231e493aaf8db34
fmv.d.x f16, x8
li x8, 0xb3ff61c523c5e8f2
fmv.d.x f17, x8
li x8, 0x88b1c0034c8df08c
fmv.d.x f18, x8
li x8, 0xb922c79337634829
fmv.d.x f19, x8
li x8, 0xbf81638862b9fd07
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x69d59babd433ad30
sd x10, 0(x9)
li x10, 0xaa3770dd511fe2e6
sd x10, 8(x9)
li x10, 0x4b1a173ac24c1daf
sd x10, 16(x9)
li x10, 0x4b2fff510c538646
sd x10, 24(x9)
li x10, 0x3dd00481fe50eddf
sd x10, 32(x9)
li x10, 0x41747a1584912914
sd x10, 40(x9)
li x10, 0x6200f290c28e591b
sd x10, 48(x9)
li x10, 0x7b29dd97c4bfc4f1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, -5993465014147685669
csrrs x18, dscratch1, x18
fence.i
li x8, 2415919064
lb x16, 6(x8)
c.lui x20, 0x1e
mulhsu x19, x13, x13
fcvt.d.w f20, x15
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
fdiv.d f16, f17, f13, rtz
csrrs x17, fflags, x0
fence.i
fmin.s f18, f18, f15
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence or, orw
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
or x13, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f20, f16, f13
csrrs x20, fflags, x0
fmadd.s f13, f17, f13, f13, rdn
csrrs x16, fflags, x0
fmadd.s f17, f13, f14, f19, dyn
csrrs x20, fflags, x0
divuw x20, x20, x15
slliw x20, x19, 14
rem x17, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f17, f19, f18
csrrs x14, fflags, x0
li x12, 2415919051
sw x19, 16(x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slt x19, x13, x18
c.ebreak
li x8, 2415919039
lh x14, 8(x8)
srl x16, x16, x16
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 166755498 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1974363485 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
slli x16, x18, 39
mul x18, x15, x17
remw x16, x16, x14
fence.i
fmaxm.s f14, f20, f20
csrrs x15, fflags, x0
c.subw x13, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x14, x20
fcvt.lu.d x16, f13, rmm
csrrs x17, fflags, x0
c.slli x19, 45
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x12)
li x15, 6725879884230935946
csrrs x16, mscratch, x15
c.li x20, -23
fence.i
fsqrt.s f20, f13, dyn
csrrs x20, fflags, x0
rem x19, x20, x13
froundnx.s f17, f15, rmm
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x14
csrrs x17, fflags, x0
c.li x19, 21
mulh x16, x13, x18
c.nop
fence.i
fence.i
li x8, 2415919035
lw x16, 2(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x15
li x10, 2415919070
c.lw x14, 12(x10)
fcvt.l.s x20, f20, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 15(x11)
csrrs x14, fflags, x0
c.andi x15, -2
li x13, 13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, fflags, x13
slti x17, x16, 1444
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
srlw x14, x18, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rmm
csrrs x20, fflags, x0
li x20, 3171275624592645161
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, mscratch, x20
c.addiw x13, 28
fence.tso
xori x18, x18, 591
fmadd.s f15, f16, f16, f18, dyn
csrrs x17, fflags, x0
remu x16, x14, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x15
fcvt.l.d x13, f16, dyn
csrrs x14, fflags, x0
fence.i
fnmsub.d f13, f19, f19, f19, rdn
csrrs x18, fflags, x0
c.andi x13, -3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f20, f13, f13, dyn
csrrs x16, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
fsub.s f16, f13, f13, rmm
csrrs x18, fflags, x0
fence.i
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x16, fcsr, 6
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x17, x19
fsgnjx.s f20, f20, f16
csrrs x14, fflags, x0
csrrci x13, time, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f20, f16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.lu.d x19, f20, rne
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x19, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fcvt.d.s f20, f13
csrrs x20, fflags, x0
froundnx.d f18, f13, rup
csrrs x14, fflags, x0
li x11, 2415919055
fld f16, 13(x11)
csrrs x14, fflags, x0
fcvt.lu.d x16, f13, rup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup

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