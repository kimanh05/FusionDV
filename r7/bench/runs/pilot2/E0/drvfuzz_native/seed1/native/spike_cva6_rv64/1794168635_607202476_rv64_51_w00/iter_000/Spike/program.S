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
li x13, 0x3847b97c0699e0c5
li x14, 0x10b237eb12c8d4e9
li x15, 0x256560d254b9aa90
li x16, 0x83714e0f48018ad8
li x17, 0x5be66e2403204235
li x18, 0x1011f7d87dbfa9ed
li x19, 0x88276da42d2d5ea2
li x20, 0xefd6fdb551398916
li x8, 0x40fef5af6b293104
fmv.d.x f13, x8
li x8, 0x1681f59051b82ff1
fmv.d.x f14, x8
li x8, 0x9199b86f7ee5b113
fmv.d.x f15, x8
li x8, 0xfb2c85bfcfe6fb92
fmv.d.x f16, x8
li x8, 0xec1bc1b45c72c65a
fmv.d.x f17, x8
li x8, 0xfe6ddcc4e4c5a032
fmv.d.x f18, x8
li x8, 0x9973754ae16a89e
fmv.d.x f19, x8
li x8, 0x9dd5aecb4fc60c99
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x446f6bcea866389c
sd x10, 0(x9)
li x10, 0xa3acfa5b5527dea
sd x10, 8(x9)
li x10, 0x800315a115702e77
sd x10, 16(x9)
li x10, 0x33db0f983efdb6a3
sd x10, 24(x9)
li x10, 0xb201955de68932d8
sd x10, 32(x9)
li x10, 0xdfe1671615b74ad5
sd x10, 40(x9)
li x10, 0xa3e38945727cb6b9
sd x10, 48(x9)
li x10, 0x164379adb9b1e06c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.wu.d x13, f15, rne
csrrs x15, fflags, x0
c.lui x13, 0xfffe3
fnmadd.s f15, f13, f16, f16, dyn
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -1554
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f13, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
li x2, 2415919060
c.ldsp x16, 16(sp)
fence.i
fsgnjn.d f14, f15, f15
csrrs x20, fflags, x0
fcvt.s.l f15, x16, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsqrt.s f17, f17, rup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, dyn
csrrs x16, fflags, x0
divw x17, x19, x18
fcvt.w.d x15, f16, rup
csrrs x15, fflags, x0
divw x13, x15, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 1837
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x20, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
li x9, 2415919034
lb x13, 7(x9)
remuw x16, x17, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
sllw x19, x19, x16
li x17, 1125910949156241052
csrrc x14, instret, x17
fleq.s x18, f17, f19
csrrs x15, fflags, x0
li x8, 2415919064
lh x16, 12(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x13, x14
mulw x14, x20, x14
fsgnj.s f19, f15, f15
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
subw x16, x16, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
c.xor x13, x14
fence.i
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x14, fflags, x0
mul x18, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x13, 0xd
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x18
froundnx.d f14, f16, rdn
csrrs x20, fflags, x0
fminm.d f20, f20, f13
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x19, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.andi x13, -7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
addiw x17, x17, 1624
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3136194887027968391 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6021162381466107599 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, 108
fmv.w.x f17, x13
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f18, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 13(x8)
remuw x20, x19, x13
fnmsub.s f17, f14, f20, f18, rmm
csrrs x13, fflags, x0
fminm.d f19, f19, f19
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775795
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x15, mcause, x18
fcvt.l.d x15, f19, rtz
csrrs x16, fflags, x0
c.nop
fcvt.l.s x15, f19, rne
csrrs x19, fflags, x0
c.sub x14, x14
fence.i
li x19, -715547797095067648
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, dpc, x19
srl x14, x15, x16
sltu x17, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fnmadd.s f14, f18, f20, f19, rtz
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x9)
srli x15, x20, 39
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f14, f18, f17, f16, rne
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x17, x18
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 1(x11)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x15, 881
fsgnj.s f14, f16, f14
csrrs x14, fflags, x0
fleq.s x16, f18, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x16, x16, x19
fclass.s x14, f17
csrrs x14, fflags, x0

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