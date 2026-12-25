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
li x13, 0xcda666262d9a6e2
li x14, 0x7a0453680b35bd94
li x15, 0x505eb4b12e49b0e6
li x16, 0xeb37abf9e1dd3d0c
li x17, 0x80539fc15fbc75eb
li x18, 0xbc66c77d9736bc85
li x19, 0xcb0511dc7aeda7bd
li x20, 0x705e3f4c15184f69
li x8, 0x53ffe1b8435f93ae
fmv.d.x f13, x8
li x8, 0xe3aef3780f9780f9
fmv.d.x f14, x8
li x8, 0xcd91af30a44c2161
fmv.d.x f15, x8
li x8, 0x2404d552819e4acf
fmv.d.x f16, x8
li x8, 0xbd073f0b5fb712b2
fmv.d.x f17, x8
li x8, 0xd8040c69716775f
fmv.d.x f18, x8
li x8, 0xa00b552da2127c0d
fmv.d.x f19, x8
li x8, 0x5c14b65bfd511f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2d80d1e33e708ba6
sd x10, 0(x9)
li x10, 0xd48e03be1da3e887
sd x10, 8(x9)
li x10, 0xa44a4c50b0e006c5
sd x10, 16(x9)
li x10, 0x611b204e30f35896
sd x10, 24(x9)
li x10, 0x61b6de78e4ae22df
sd x10, 32(x9)
li x10, 0xb985e75ffaf32018
sd x10, 40(x9)
li x10, 0xd116864cb341b18e
sd x10, 48(x9)
li x10, 0xeadcf344d01a5a5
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.w x18, f14
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f17, f14, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x14, 60
fence iw, r
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x14, x19, x14
csrrci x17, fflags, 8
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x19, -54
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x18, x19
fminm.s f18, f18, f18
csrrs x19, fflags, x0
fmsub.s f13, f18, f14, f19, rtz
csrrs x13, fflags, x0
rem x13, x19, x20
li x8, 2415919041
lb x13, 12(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
or x13, x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x19, x13
sllw x16, x20, x17
fence.i
fround.d f15, f13, rup
csrrs x17, fflags, x0
c.subw x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1942721739 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3566658953 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x13, x17
li x2, 2415919034
c.lwsp x13, 4(sp)
fround.d f16, f16, dyn
csrrs x14, fflags, x0
li x8, 2415919050
c.lw x13, 8(x8)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919061
sb x15, 15(x10)
li x8, 2415919038
sb x14, 2(x8)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 14(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 5
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x16, x19
fmv.d.x f17, x16
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, -11
flt.d x13, f17, f16
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, 807
fcvt.d.wu f19, x15
csrrs x18, fflags, x0
fence.i
sllw x19, x15, x17
mulh x15, x13, x19
fcvt.d.l f16, x17, dyn
csrrs x20, fflags, x0
xori x14, x20, -1722
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4301243744324735355 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1819254551449226672 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f19, f15, f17
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 36
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, rne
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x17
c.add x18, x13
xori x20, x19, -897
li x9, 2415919054
flw f16, 2(x9)
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f19, f13, f16
csrrs x16, fflags, x0
fence.i
fcvt.d.s f16, f14
csrrs x18, fflags, x0
c.andi x13, 31
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f15, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x17, x17, x14
li x2, 2415919040
c.swsp x14, 4(sp)
fcvt.w.d x13, f17, rne
csrrs x19, fflags, x0
fcvt.wu.d x16, f13, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -19
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 7(x8)
fence.i
fence.i
c.ebreak
fmul.d f14, f18, f17, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x18, x17, x20
fsgnjn.s f14, f13, f18
csrrs x19, fflags, x0
fcvt.s.w f20, x14, dyn
csrrs x19, fflags, x0
fmv.x.d x17, f18
csrrs x14, fflags, x0
fence.i
remu x17, x18, x17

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