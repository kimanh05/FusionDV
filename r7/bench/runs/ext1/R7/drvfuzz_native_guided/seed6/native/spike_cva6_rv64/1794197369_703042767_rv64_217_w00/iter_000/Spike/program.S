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
li x13, 0x943d597b97c880c4
li x14, 0x695f61e29f6065ee
li x15, 0x656489100462c9c
li x16, 0x4e1797aafc506746
li x17, 0xd0e67b5a1b0543c2
li x18, 0xbc7f39d4f7b00c7e
li x19, 0x62f84cb1840deb8d
li x20, 0xbcd515a6ed68bc75
li x8, 0xfb38038949921a51
fmv.d.x f13, x8
li x8, 0x46d74317f5ff6f96
fmv.d.x f14, x8
li x8, 0xae7de2c9c24806c0
fmv.d.x f15, x8
li x8, 0x65ab39ce06c2994d
fmv.d.x f16, x8
li x8, 0xd23d41dc219ba69c
fmv.d.x f17, x8
li x8, 0x199d8783f3bd4e2a
fmv.d.x f18, x8
li x8, 0xe334ac5c3327a83e
fmv.d.x f19, x8
li x8, 0xdb4fd7e0faceb79e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x85c4863277affc5a
sd x10, 0(x9)
li x10, 0x82eba59d4be9d63e
sd x10, 8(x9)
li x10, 0x9b95ca5884a4bcdb
sd x10, 16(x9)
li x10, 0x5459418d7a56537e
sd x10, 24(x9)
li x10, 0x645ec5a275a22453
sd x10, 32(x9)
li x10, 0xb938996db2931508
sd x10, 40(x9)
li x10, 0x909388dd1656ff28
sd x10, 48(x9)
li x10, 0x66e46dde15f6a104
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
divuw x13, x17, x15
fli.s f16, 0.875
csrrs x17, fflags, x0
csrrsi x13, dpc, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.sub x14, x14
fclass.d x14, f14
csrrs x17, fflags, x0
fence.i
li x2, 2415919045
c.ldsp x14, 0(sp)
fcvt.d.l f14, x15, rtz
csrrs x18, fflags, x0
fli.d f18, 2.5
csrrs x15, fflags, x0
c.srli x15, 19
fclass.s x17, f17
csrrs x19, fflags, x0
c.ebreak
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 12(x10)
fcvt.d.wu f14, x16
csrrs x20, fflags, x0
fleq.d x19, f17, f15
csrrs x14, fflags, x0
fence.i
fcvt.lu.d x19, f19, rne
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, dyn
csrrs x18, fflags, x0
sra x16, x20, x13
fsgnjn.s f13, f18, f19
csrrs x15, fflags, x0
csrrsi x15, mcause, 10
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x13
fcvt.l.d x16, f18, rmm
csrrs x20, fflags, x0
li x2, 2415919052
c.swsp x14, 8(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, dyn
csrrs x14, fflags, x0
fminm.s f14, f16, f18
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x17
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
c.li x18, -3
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x12, 2415919048
lwu x16, 5(x12)
fence.i
fmsub.s f16, f18, f19, f14, rne
csrrs x19, fflags, x0
fence.i
li x2, 2415919067
c.sdsp x15, 8(sp)
fence.i
c.nop
fsgnj.s f20, f19, f19
csrrs x15, fflags, x0
li x15, 2365651713331221951
csrrs x19, time, x15
froundnx.s f14, f13, dyn
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.addi x14, 2
div x19, x18, x18
c.slli x18, 29
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x17, x19
fcvt.d.lu f19, x20, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi16sp sp, 16
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x20, x14
c.nop
fmax.s f14, f18, f18
csrrs x17, fflags, x0
fdiv.d f18, f16, f14, dyn
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f17, f14, f16, f17, rtz
csrrs x14, fflags, x0
fence.i
ori x18, x13, -1063
srliw x20, x18, 16
fence.i
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x15, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x18
li x14, -1692839770988127868
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x13, instret, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x15, x16, x17
fnmsub.s f20, f15, f16, f15, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x18, x15, x13
li x11, 2415919069
lwu x16, 16(x11)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 6(x9)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
fltq.s x18, f15, f20
csrrs x14, fflags, x0
fcvt.s.l f19, x15, rup
csrrs x17, fflags, x0
fltq.d x19, f16, f17
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7297585417007619473 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7133786493006035640 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
and x14, x16, x15
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 7(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x12)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 13(x11)
csrrs x15, fflags, x0
srliw x16, x14, 18
fdiv.s f16, f17, f14, dyn
csrrs x17, fflags, x0
remu x13, x17, x19
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 7(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5427282154412265920 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7660462485220402730 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f18, f17, f15
csrrs x14, fflags, x0
fence r, orw
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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