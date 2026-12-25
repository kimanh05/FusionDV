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
li x13, 0x4a53e0aa2e99bf59
li x14, 0x441441125cd3bb41
li x15, 0xbc7905f7f5366995
li x16, 0x69fafeef270b6844
li x17, 0x270bd7d545c7caa8
li x18, 0x604b00b278bbf767
li x19, 0x6f64fdfc0da53a45
li x20, 0x40b3235f7c8ff771
li x8, 0x60e638387da25107
fmv.d.x f13, x8
li x8, 0xa44d5c1e8221ddcf
fmv.d.x f14, x8
li x8, 0xa8c5dde5a35e5c6a
fmv.d.x f15, x8
li x8, 0x32117f334dbd8261
fmv.d.x f16, x8
li x8, 0x8d6a4c8f3ecff39f
fmv.d.x f17, x8
li x8, 0xe5bd03cfca9037ba
fmv.d.x f18, x8
li x8, 0x45cde0ad3ffa3694
fmv.d.x f19, x8
li x8, 0xcfae3546b0873823
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x52cfddc25567b677
sd x10, 0(x9)
li x10, 0xa5d6a31d19dd24f6
sd x10, 8(x9)
li x10, 0xc7ea1c1879da6d01
sd x10, 16(x9)
li x10, 0xfa8247d66ad56508
sd x10, 24(x9)
li x10, 0xda980f20c1e94a2b
sd x10, 32(x9)
li x10, 0xe706a19d40f94179
sd x10, 40(x9)
li x10, 0x838a309863d48bbb
sd x10, 48(x9)
li x10, 0xf23b5cb19596c767
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.slli x19, 25
li x10, 2415919058
sh x13, 11(x10)
fround.s f18, f18, dyn
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x17, x20
fmax.s f17, f20, f17
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
c.nop
li x8, 2415919062
lb x16, 15(x8)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 11(x10)
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f17, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f15, f16, f17, f13, dyn
csrrs x15, fflags, x0
fence.i
fround.d f17, f20, dyn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, dyn
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x18
fsgnjn.s f16, f17, f16
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1757856171 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2439522673 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919041
c.ld x14, 16(x9)
fcvt.s.l f17, x19, rne
csrrs x15, fflags, x0
c.add x14, x15
c.nop
fcvt.d.l f14, x19, dyn
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fmv.x.w x20, f20
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f18, x13, rdn
csrrs x19, fflags, x0
fsub.d f16, f15, f19, dyn
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x19, x14
fence.i
fadd.d f19, f15, f17, rdn
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f13, f20, f16, f18, rtz
csrrs x15, fflags, x0
mulh x14, x14, x19
fmsub.s f14, f15, f15, f20, rtz
csrrs x13, fflags, x0
li x12, 2415919057
lw x15, 15(x12)
fcvt.l.s x14, f18, rmm
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
csrrwi x17, mcause, 8
li x16, 0 # SDModel boundary_value: integer boundary operand
add x15, x16, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x15
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x15
fsgnjn.d f18, f16, f17
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f16, x19, rmm
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 13(x10)
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
fence.i
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 10(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fmv.d.x f14, x18
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 8
c.subw x13, x13
fence.tso
fcvt.lu.s x15, f14, dyn
csrrs x19, fflags, x0
fsqrt.s f19, f18, rdn
csrrs x20, fflags, x0
c.or x13, x15
fcvt.d.lu f13, x20, rdn
csrrs x20, fflags, x0
feq.s x19, f18, f14
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3191445048104388677 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -2837856180406846466 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x15
fence.i
csrrsi x17, mtval, 4
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x16, x18, 13
srli x18, x16, 51
fle.d x20, f14, f14
csrrs x16, fflags, x0
fence.i
fence.i
li x12, 2415919046
fsd f15, 16(x12)
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addiw x14, x14, 1932
lui x20, 303104
remw x13, x20, x14
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x15, x14
sub x16, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x18, x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, -1910
c.slli x19, 49
fdiv.d f13, f14, f14, dyn
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x14
fence.i
c.li x13, -29
fleq.s x20, f16, f18
csrrs x13, fflags, x0
c.addi x19, -14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x14, -1184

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