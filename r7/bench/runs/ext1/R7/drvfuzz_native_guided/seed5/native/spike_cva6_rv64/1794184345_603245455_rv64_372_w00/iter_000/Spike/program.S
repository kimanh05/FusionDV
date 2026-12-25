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
li x13, 0x80de88f16822477f
li x14, 0xed9b4c99423cc845
li x15, 0x42ab20420453b15f
li x16, 0xf73f80f67d9d836c
li x17, 0x73cdb917e7a078f5
li x18, 0xad66d0d0b812c8c5
li x19, 0xccf71dc4d5e62a9f
li x20, 0x2e6152b482d0a433
li x8, 0x106863d179551b51
fmv.d.x f13, x8
li x8, 0x55917379cb2afc1a
fmv.d.x f14, x8
li x8, 0xa7100c6e28840bf9
fmv.d.x f15, x8
li x8, 0xf6ec6754fa51aadf
fmv.d.x f16, x8
li x8, 0x357af5374c1e0336
fmv.d.x f17, x8
li x8, 0x4015fc8d9f11f503
fmv.d.x f18, x8
li x8, 0x3a5d0849548a1c9e
fmv.d.x f19, x8
li x8, 0xb43e691c49cb7cde
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1791c6722e302e46
sd x10, 0(x9)
li x10, 0xc980a7f14ec9fbf9
sd x10, 8(x9)
li x10, 0xb1e659c431da8acc
sd x10, 16(x9)
li x10, 0xc6c0c9b9cfbadd4e
sd x10, 24(x9)
li x10, 0xb2bbbde1353f45d4
sd x10, 32(x9)
li x10, 0xbdcab3ca8ecde508
sd x10, 40(x9)
li x10, 0xc32052d395dde378
sd x10, 48(x9)
li x10, 0x2241e6a589099de1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x15
c.srai x14, 24
fcvt.s.d f16, f16, rtz
csrrs x20, fflags, x0
slli x17, x14, 7
sltiu x13, x13, 1081
li x2, 2415919072
c.ldsp x14, 0(sp)
c.lui x17, 0xffffa
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x20
fmsub.d f14, f14, f16, f13, rne
csrrs x16, fflags, x0
fli.s f16, 3.0
csrrs x17, fflags, x0
li x16, 3972430431353130689
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrs x18, cycle, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f20, f15, f13
csrrs x14, fflags, x0
li x11, 2415919069
flw f13, 12(x11)
csrrs x18, fflags, x0
li x2, 2415919066
c.sdsp x15, 0(sp)
fcvt.wu.s x19, f14, rdn
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 0(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
or x19, x20, x14
divw x17, x20, x16
sll x20, x20, x15
fcvt.w.d x20, f17, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.s f15, f16, rdn
csrrs x15, fflags, x0
mulhu x20, x18, x13
fence.i
fcvt.w.d x17, f18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x13, x18, x16
li x10, 2415919055
sd x20, 10(x10)
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 30
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
fsgnjx.d f19, f13, f15
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x13
fli.s f19, -1.0
csrrs x13, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x16, x14, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, dyn
csrrs x15, fflags, x0
fsgnjx.s f13, f14, f19
csrrs x16, fflags, x0
li x10, 2415919061
fld f13, 3(x10)
csrrs x18, fflags, x0
srliw x13, x17, 26
c.mv x17, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f14, f16, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
csrrci x19, mcause, 8
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 4(x11)
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 8(x12)
fdiv.d f15, f17, f13, rdn
csrrs x19, fflags, x0
li x19, 938009699440074289
csrrc x19, time, x19
c.ebreak
fmaxm.s f16, f15, f15
csrrs x20, fflags, x0
mulhsu x19, x15, x13
fcvt.s.lu f19, x14, rmm
csrrs x15, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f20, x19, rmm
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 8(x11)
divw x16, x19, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmv.d.x f19, x16
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x16, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x18, x14, x15
div x18, x19, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x16, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x13, x15
fence.i
li x10, 2415919062
lwu x19, 1(x10)
li x2, 2415919062
c.ldsp x17, 0(sp)
xori x14, x14, 403
fsgnj.s f15, f20, f16
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 16(x12)
c.srai x13, 55
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner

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