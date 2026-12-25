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
li x13, 0x64d7f80044ab8630
li x14, 0xbb54f348450abd83
li x15, 0x3de62bf06fbcf789
li x16, 0x65314655d337feec
li x17, 0x9d464dc1a0bffa24
li x18, 0x25dbb42224ffd572
li x19, 0xccc20360e90684a2
li x20, 0x1b79cfa96106bc0
li x8, 0xf1dab08bfeb1f09d
fmv.d.x f13, x8
li x8, 0x808d9b7af43a64bc
fmv.d.x f14, x8
li x8, 0xcad05f7ab7ab863f
fmv.d.x f15, x8
li x8, 0x5add521d087a4b69
fmv.d.x f16, x8
li x8, 0x6e21f7eb10c9be15
fmv.d.x f17, x8
li x8, 0x345dc01f0ef37f9
fmv.d.x f18, x8
li x8, 0xb4b85af9c1b250fb
fmv.d.x f19, x8
li x8, 0x5fab976ebc1473d0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x70307e19644627c8
sd x10, 0(x9)
li x10, 0x3f61b77fcc99175a
sd x10, 8(x9)
li x10, 0x8fe44b27b5f4eeec
sd x10, 16(x9)
li x10, 0x1f68d8279745f09
sd x10, 24(x9)
li x10, 0x46dd5501454ecb57
sd x10, 32(x9)
li x10, 0x3ede0db07b885e7b
sd x10, 40(x9)
li x10, 0xa0e9521aec3e6e57
sd x10, 48(x9)
li x10, 0x2d2b224f9524ed02
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fle.d x15, f15, f14
csrrs x18, fflags, x0
fence o, orw
fcvt.d.l f16, x13, rup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x19, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8946923706301221882 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8061120806057750574 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.d f18, f16, f13
csrrs x14, fflags, x0
fence.i
c.and x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
srlw x19, x13, x20
subw x17, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f17, f16, f20
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x13, x14
li x10, 2415919063
c.sw x13, 0(x10)
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -5
c.lui x13, 0x13
fcvt.l.d x19, f16, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f14, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
mul x13, x15, x20
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 16(x12)
csrrs x14, fflags, x0
mulhu x17, x20, x14
remuw x19, x16, x14
fsub.d f15, f19, f18, dyn
csrrs x15, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f16, f19, dyn
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, dyn
csrrs x19, fflags, x0
fltq.s x19, f14, f15
csrrs x19, fflags, x0
li x14, -5253895970191265848
csrrc x14, mscratch, x14
li x2, 2415919057
c.sdsp x18, 8(sp)
rem x18, x18, x16
fcvtmod.w.d x13, f13, rtz
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 16(sp)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x14, 729088
csrrwi x20, mtval2, 21
fence o, r
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x18, x17, x19
fcvt.w.s x13, f17, rdn
csrrs x16, fflags, x0
fmsub.s f18, f20, f20, f14, dyn
csrrs x20, fflags, x0
fence.i
c.addw x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.d f15, f19, rne
csrrs x15, fflags, x0
slt x15, x20, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x15
fmv.d.x f14, x15
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x16
fsqrt.s f15, f15, rtz
csrrs x14, fflags, x0
fcvt.s.lu f20, x18, rup
csrrs x13, fflags, x0
sraiw x20, x18, 0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 16(x9)
slti x17, x20, -1182
c.lui x16, 0x16
fsub.d f20, f19, f13, rmm
csrrs x14, fflags, x0
fcvt.s.wu f14, x13, dyn
csrrs x13, fflags, x0
fnmadd.d f13, f18, f15, f18, rup
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f14, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
divw x20, x16, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6721881340433684283
csrrc x15, mscratch, x17
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x19, x20
fence.i
fmv.x.w x13, f15
csrrs x14, fflags, x0
fminm.d f15, f17, f18
csrrs x18, fflags, x0
fence.i
fence.i
or x13, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.or x15, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x18, x19
c.srai x14, 59
lui x14, 294912
fsgnj.s f20, f20, f17
csrrs x16, fflags, x0
feq.s x15, f14, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x16, x20, x15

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