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
li x13, 0x93b1bf0932911788
li x14, 0x6c3d99ceffd6dbb1
li x15, 0xdda74f3fbfd91bfd
li x16, 0x28b4c9538028e78
li x17, 0x726417fa65191765
li x18, 0x1da1d8c39a3bcd60
li x19, 0x8ef81d2e349bc601
li x20, 0x68a259af5e0f7537
li x8, 0x55d8cfe32988fbd8
fmv.d.x f13, x8
li x8, 0x5d5cebe6c7ce6f0c
fmv.d.x f14, x8
li x8, 0xdf4c79a33ac32399
fmv.d.x f15, x8
li x8, 0xaabdbee7eee08665
fmv.d.x f16, x8
li x8, 0xe1be074c7e19fd2c
fmv.d.x f17, x8
li x8, 0xd0ee0df8fc089862
fmv.d.x f18, x8
li x8, 0x44303839d6e79550
fmv.d.x f19, x8
li x8, 0xbdd4d41cb9774401
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa0ea0baf440f71a2
sd x10, 0(x9)
li x10, 0x5da8284f10b0ecc5
sd x10, 8(x9)
li x10, 0x8338ded861bfb495
sd x10, 16(x9)
li x10, 0xbfea5d66e11a577b
sd x10, 24(x9)
li x10, 0xb0f776c76cd70e16
sd x10, 32(x9)
li x10, 0xbc4af0d5b017f031
sd x10, 40(x9)
li x10, 0x700f63f0dff7fadb
sd x10, 48(x9)
li x10, 0x2f1819b8bbb0ad3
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2121578491 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1798568425 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x13, x20, x17
divuw x16, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x16, x18, x20
c.subw x13, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 11
fsgnj.d f13, f18, f13
csrrs x13, fflags, x0
srliw x13, x19, 0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
fence.i
fmax.d f19, f19, f13
csrrs x20, fflags, x0
addw x19, x20, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x13, x17
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x10)
c.mv x16, x14
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 7(x9)
fence.i
fmadd.s f19, f17, f14, f19, rmm
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x20
fence.i
c.subw x13, x14
remuw x14, x16, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x16, fflags, x0
li x12, 2415919068
fsd f15, 12(x12)
csrrs x13, fflags, x0
slli x19, x16, 0
c.subw x14, x15
fmadd.s f16, f20, f14, f14, rne
csrrs x14, fflags, x0
fsgnjn.s f20, f17, f16
csrrs x14, fflags, x0
fence.i
fmaxm.s f15, f15, f15
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 9(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x14, 276
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 494
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f17, f19, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x14, x14, x19
fence.i
fmaxm.s f15, f17, f17
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x16, fflags, x0
fcvt.w.d x14, f16, rmm
csrrs x16, fflags, x0
li x20, 1140858564
csrrc x15, dcsr, x20
mulhu x20, x16, x13
fcvt.w.d x13, f18, rmm
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x20, fflags, x0
c.xor x15, x14
fence.i
c.mv x15, x17
srliw x19, x16, 31
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
c.nop
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x17, 1966
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -5
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x16, x14, x15
fli.d f20, 0.4375
csrrs x17, fflags, x0
fsgnjn.s f17, f20, f13
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 13(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rdn
csrrs x19, fflags, x0
fcvt.w.s x17, f19, rmm
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x17
fcvt.wu.s x13, f16, dyn
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 0(x12)
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
divu x18, x20, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x19, f19, f17
csrrs x13, fflags, x0
fmax.s f19, f18, f20
csrrs x16, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.or x14, x13
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x20, x18
sub x16, x15, x19
srai x18, x18, 33
fmv.w.x f18, x14
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x14, x15
li x20, 7458610688023985622
csrrc x19, time, x20
fminm.d f20, f19, f20
csrrs x13, fflags, x0
sltu x14, x14, x15
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x14, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, -17
fence.i
fmax.s f13, f13, f13
csrrs x18, fflags, x0
fence.i
fcvtmod.w.d x14, f14, rtz
csrrs x13, fflags, x0
li x2, 2415919058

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