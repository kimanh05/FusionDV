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
li x13, 0xbf46c98208ceb2b7
li x14, 0xf61957ae0c1c4b38
li x15, 0xc485fcdf2c04e690
li x16, 0x5116018da93254a6
li x17, 0xe44ad7bc8813ffd9
li x18, 0x4a733777df57168c
li x19, 0xde7cb3dcf108b5e6
li x20, 0xdbcb6b785610cc5b
li x8, 0xd4567d72186e4712
fmv.d.x f13, x8
li x8, 0x161e49b0702f5126
fmv.d.x f14, x8
li x8, 0xee6759a48829d7f4
fmv.d.x f15, x8
li x8, 0x41fe6f7cb378db98
fmv.d.x f16, x8
li x8, 0xeb7c244b35704c59
fmv.d.x f17, x8
li x8, 0x2e9360b4e4b255e0
fmv.d.x f18, x8
li x8, 0x6285f20a25448534
fmv.d.x f19, x8
li x8, 0xe3e9b0ebbe997d49
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x677a1023fe7749d6
sd x10, 0(x9)
li x10, 0xfe12d5d68e4faae0
sd x10, 8(x9)
li x10, 0x8b026fcf47c9c1c5
sd x10, 16(x9)
li x10, 0x212747a91d7b8e72
sd x10, 24(x9)
li x10, 0x3c0807f6b5c4d019
sd x10, 32(x9)
li x10, 0x6c16686137cfd96
sd x10, 40(x9)
li x10, 0x63cf98612939efee
sd x10, 48(x9)
li x10, 0xa03921b940ce637a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x16, x18
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
fltq.d x20, f16, f13
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x16
c.li x16, 5
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x13, 24
fminm.s f15, f14, f15
csrrs x18, fflags, x0
fcvt.s.l f13, x16, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi16sp sp, 16
remw x18, x20, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 14(x12)
li x18, -3062380444017224413
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval, x18
fence.i
lui x13, 958464
fsgnjx.d f14, f14, f16
csrrs x18, fflags, x0
slt x18, x19, x16
fmsub.s f14, f17, f13, f18, rup
csrrs x16, fflags, x0
divu x13, x13, x14
fcvt.w.s x13, f14, dyn
csrrs x18, fflags, x0
fdiv.d f20, f19, f16, rne
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x18, x14, x18
fence.i
fcvt.s.l f16, x13, rup
csrrs x18, fflags, x0
divw x15, x13, x19
fence.i
divw x20, x14, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.addiw x18, -28
remw x17, x20, x19
mul x13, x17, x20
feq.s x15, f15, f20
csrrs x13, fflags, x0
li x16, 6342679564710693270
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval2, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.w f15, x14
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x20, fflags, x0
fnmadd.s f20, f14, f20, f14, dyn
csrrs x14, fflags, x0
fcvt.lu.d x19, f14, dyn
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x19, x18
fmaxm.s f17, f14, f20
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
slti x16, x20, 40
li x10, 2415919042
lh x16, 4(x10)
fmaxm.s f16, f13, f18
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x20, fflags, x0
c.and x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
c.srai x14, 14
froundnx.d f15, f17, rne
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
fdiv.s f14, f19, f13, rmm
csrrs x13, fflags, x0
c.slli x20, 55
fence.i
fence.i
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.add x13, x15
fleq.d x14, f15, f20
csrrs x19, fflags, x0
fmaxm.s f20, f15, f19
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x20
fence.i
srl x19, x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f18, 0.3125
csrrs x14, fflags, x0
slti x18, x17, 1681
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f16, f15, f15
csrrs x20, fflags, x0
fence.tso
fmax.s f14, f13, f17
csrrs x20, fflags, x0
li x2, 2415919048
c.swsp x14, 8(sp)
slliw x18, x19, 1
li x2, 2415919071
c.ldsp x14, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -1248
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 19
fsqrt.d f16, f16, dyn
csrrs x18, fflags, x0
rem x14, x18, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x18
fence.i
fsub.s f18, f17, f18, rup
csrrs x18, fflags, x0
fsgnj.d f16, f17, f17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup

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