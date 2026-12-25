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
li x13, 0x8796fcb06bfa48ea
li x14, 0x8b81e62527c897bb
li x15, 0x8df8b21d10c3d20b
li x16, 0x1fc970f29ca5b7ce
li x17, 0x378eb068d949d1da
li x18, 0xae90b6131fbd102e
li x19, 0xdd04c9efa77697f7
li x20, 0xf9f464a9f721878d
li x8, 0x3b67f87f042a5aa4
fmv.d.x f13, x8
li x8, 0xbd1b1b0bc0d41186
fmv.d.x f14, x8
li x8, 0xdeb6182f667d5821
fmv.d.x f15, x8
li x8, 0xf82c545450551ebe
fmv.d.x f16, x8
li x8, 0x1620f594ef148eb3
fmv.d.x f17, x8
li x8, 0x28ef89b32b42bbe9
fmv.d.x f18, x8
li x8, 0x8f4f21172146d97d
fmv.d.x f19, x8
li x8, 0x56d81d987aca8f0b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5fb6b8f4326177d4
sd x10, 0(x9)
li x10, 0x49ec5ae9b18e0602
sd x10, 8(x9)
li x10, 0xc319979918e39e55
sd x10, 16(x9)
li x10, 0xa3110400297a723e
sd x10, 24(x9)
li x10, 0x6d58e5e3b83f457
sd x10, 32(x9)
li x10, 0x134c023a647d62d1
sd x10, 40(x9)
li x10, 0x8183e515a78a1cf
sd x10, 48(x9)
li x10, 0x7e872d73095c25e5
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
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fsqrt.d f19, f20, dyn
csrrs x19, fflags, x0
fmaxm.d f16, f14, f17
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, rne
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x18, -1853
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x18, x20, x13
c.slli x18, 25
li x2, 2415919038
c.lwsp x13, 0(sp)
fnmadd.s f15, f18, f14, f20, dyn
csrrs x16, fflags, x0
fnmsub.s f17, f15, f16, f16, rup
csrrs x14, fflags, x0
li x9, 2415919050
sw x14, 16(x9)
remuw x19, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x17, x14
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f16, 2.0
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x20
fcvt.wu.s x16, f14, dyn
csrrs x13, fflags, x0
fclass.s x14, f20
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f17, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f14, f19, f16
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x14, -1000
li x16, 5920236623039798900
csrrw x14, dpc, x16
fcvt.d.w f17, x19
csrrs x15, fflags, x0
xori x13, x13, 140
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
fminm.s f13, f18, f20
csrrs x19, fflags, x0
li x11, 2415919058
sw x18, 2(x11)
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x15, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 613881248 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1413902434 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x13, x20
fmax.s f15, f18, f14
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x19, f13, f19
csrrs x17, fflags, x0
mul x15, x13, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x13
li x12, 2415919056
sh x19, 2(x12)
fence.i
c.srli x15, 41
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x19
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 8(x10)
c.li x15, -17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fsgnjn.d f13, f13, f17
csrrs x14, fflags, x0
mulhsu x17, x14, x16
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
fence.i
mulhu x16, x17, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x16
fsub.d f19, f16, f14, dyn
csrrs x13, fflags, x0
andi x20, x14, 484
fence.i
slt x17, x18, x19
fmin.d f14, f16, f20
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 18
fence.i
fence.i
li x8, 2415919044
c.sw x13, 4(x8)
feq.s x19, f17, f14
csrrs x14, fflags, x0
fence.i
c.ebreak
and x17, x17, x16
fminm.d f17, f20, f18
csrrs x17, fflags, x0
csrrsi x16, dcsr, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 7503484784726009218 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, dyn
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x19, 393
fli.s f19, 16.0
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access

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