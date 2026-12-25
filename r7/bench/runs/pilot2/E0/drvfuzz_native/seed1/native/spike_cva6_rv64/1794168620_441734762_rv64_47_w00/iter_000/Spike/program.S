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
li x13, 0xfbc0d115a6baf2b3
li x14, 0x84ff5e9bddfc00ff
li x15, 0x2e643e340ae3f19e
li x16, 0xf84e0d9fc632a035
li x17, 0xce3249ab996d7fa2
li x18, 0x109a715b367a72e
li x19, 0xa29de027f0e71cd4
li x20, 0xa158a38ac9406658
li x8, 0xf8ac624efe2f8463
fmv.d.x f13, x8
li x8, 0x63b10ecdc58d154e
fmv.d.x f14, x8
li x8, 0xbd820a6f7b47c2c5
fmv.d.x f15, x8
li x8, 0x612b9367432b8f6c
fmv.d.x f16, x8
li x8, 0xa0a2bbb06ac1f03c
fmv.d.x f17, x8
li x8, 0x911ae060d786e0ba
fmv.d.x f18, x8
li x8, 0x39f339d5874e3657
fmv.d.x f19, x8
li x8, 0x3a9fe1f14eb303e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb1289c5d4c58a1a0
sd x10, 0(x9)
li x10, 0x31127b4941efde59
sd x10, 8(x9)
li x10, 0xde775f49449e342
sd x10, 16(x9)
li x10, 0x3c7559f7ad5430cb
sd x10, 24(x9)
li x10, 0xde14e274f255498d
sd x10, 32(x9)
li x10, 0x8fc67978392ae78e
sd x10, 40(x9)
li x10, 0x388e64b1b9f35cb8
sd x10, 48(x9)
li x10, 0x2088063a081fff88
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fadd.d f13, f20, f20, rmm
csrrs x20, fflags, x0
sra x17, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f17, x20, rdn
csrrs x18, fflags, x0
fsgnjn.s f17, f16, f16
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
and x17, x14, x15
fclass.d x17, f17
csrrs x15, fflags, x0
li x9, 2415919055
fsw f20, 13(x9)
csrrs x17, fflags, x0
divw x15, x20, x16
fence.i
fence.i
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x18
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 15(x10)
fadd.d f16, f18, f20, dyn
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 21
csrrwi x14, instret, 11
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x13, x18
xori x14, x18, -1791
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f13, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x17
fsqrt.s f20, f15, dyn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addiw x15, 2
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x19, 54
xor x15, x20, x14
li x8, 2415919039
c.lw x14, 8(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 10(x11)
fcvtmod.w.d x14, f14, rtz
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x19, x19, -284
fence.i
c.ebreak
fli.d f14, 1.5
csrrs x14, fflags, x0
c.lui x17, 0xb
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x16
fdiv.s f15, f16, f19, rup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x12)
fli.d f19, 0x1.0p-4
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x13, 0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x19, fflags, x13
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
fence.i
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x17, x14
fcvt.l.s x19, f13, dyn
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fmsub.s f15, f20, f14, f19, dyn
csrrs x18, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x13, dyn
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 2(x9)
csrrs x14, fflags, x0
fmul.s f16, f20, f15, dyn
csrrs x13, fflags, x0
fnmadd.d f19, f18, f20, f20, rne
csrrs x17, fflags, x0
fence.i
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x16
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x14
fmsub.d f19, f13, f14, f19, dyn
csrrs x16, fflags, x0
fence r, i
subw x15, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x17, x20, x19
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x16, 14
fcvt.d.w f14, x19
csrrs x13, fflags, x0
flt.d x19, f18, f16
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, dyn
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 11
fcvt.d.lu f20, x19, dyn
csrrs x18, fflags, x0
fence.tso
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f14, f14, f20, f20, dyn
csrrs x16, fflags, x0
fcvt.s.d f20, f13, rmm
csrrs x19, fflags, x0
fcvt.s.wu f16, x14, rne
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x2, 2415919064
c.swsp x15, 16(sp)
fltq.d x15, f18, f15
csrrs x15, fflags, x0
li x15, 5732796317825045216
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, instret, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x13, f17, f16
csrrs x15, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x20
fence.i
divw x13, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x14, f15, dyn
csrrs x18, fflags, x0
fcvt.wu.s x19, f19, rtz
csrrs x19, fflags, x0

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