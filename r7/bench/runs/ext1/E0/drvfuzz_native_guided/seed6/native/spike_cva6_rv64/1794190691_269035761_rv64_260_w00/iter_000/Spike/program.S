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
li x13, 0x3a6e4cd45e44b61d
li x14, 0xc176730882972c35
li x15, 0xbdde47eb3c9e5fb
li x16, 0xebb938642d6d471d
li x17, 0xf372318cb82ebdfa
li x18, 0x4a2495e5605bf222
li x19, 0xf2452941a0e92e74
li x20, 0xf47708527f0b5366
li x8, 0xbfd85a78058ff139
fmv.d.x f13, x8
li x8, 0xdf80c107c9626280
fmv.d.x f14, x8
li x8, 0x6967a24cb1449eb6
fmv.d.x f15, x8
li x8, 0xdb486b02cc90e447
fmv.d.x f16, x8
li x8, 0xf643300bf0c4deee
fmv.d.x f17, x8
li x8, 0xdd3479fa2357db88
fmv.d.x f18, x8
li x8, 0xf68e860b5cea1bb
fmv.d.x f19, x8
li x8, 0x5714c72c00489b69
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb65912d9b6b4ebf5
sd x10, 0(x9)
li x10, 0x14bafd1798d6fcd7
sd x10, 8(x9)
li x10, 0x3adfa2fb83bcba5a
sd x10, 16(x9)
li x10, 0x78cd2f22575bcef2
sd x10, 24(x9)
li x10, 0xa6ee6f0a61f336af
sd x10, 32(x9)
li x10, 0x1c45b87bcf4ba705
sd x10, 40(x9)
li x10, 0xbcc946971cf2fac9
sd x10, 48(x9)
li x10, 0xe085d1293061f713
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
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 15(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rne
csrrs x18, fflags, x0
froundnx.s f20, f13, rtz
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x15, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 610
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x16
xori x16, x14, -1912
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x10)
lui x19, 1024000
sraw x15, x20, x14
csrrsi x13, mtval2, 4
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
xor x17, x18, x16
fence.i
c.addi x17, -17
fence.i
fnmadd.s f16, f19, f19, f20, rne
csrrs x19, fflags, x0
lui x14, 524288
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919042
ld x20, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
srl x18, x16, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x19
fclass.s x15, f15
csrrs x18, fflags, x0
froundnx.d f14, f17, dyn
csrrs x19, fflags, x0
mulhu x14, x17, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, -14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x13, x14, x14
fdiv.d f17, f13, f18, rtz
csrrs x18, fflags, x0
fsgnj.s f15, f16, f20
csrrs x13, fflags, x0
li x14, 649550504041964510
csrrc x17, dscratch0, x14
fcvt.s.lu f18, x19, rne
csrrs x13, fflags, x0
fli.d f16, 2.5
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x17, x15, x19
fltq.d x19, f14, f16
csrrs x19, fflags, x0
andi x17, x18, -1838
fence.i
fcvt.d.lu f13, x18, dyn
csrrs x13, fflags, x0
fence.i
li x15, 6162525571770278790
csrrc x13, instret, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x18, fflags, x0
fence.i
flt.d x19, f17, f17
csrrs x14, fflags, x0
fsgnjn.s f18, f17, f13
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rdn
csrrs x13, fflags, x0
fdiv.d f15, f15, f15, rne
csrrs x13, fflags, x0
remuw x13, x20, x14
fence.i
feq.s x16, f13, f19
csrrs x19, fflags, x0
c.add x15, x17
c.ebreak
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rdn
csrrs x18, fflags, x0
csrrwi x20, mtval2, 1
c.mv x14, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x20, x14
c.and x14, x13
fence.i
fround.d f15, f13, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x20, x14, x18
mulhu x13, x20, x17
rem x20, x20, x14
remuw x17, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x18, -2
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x18, x20, x13
mulhu x19, x13, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x16, fflags, x0
fcvt.d.lu f20, x20, rne
csrrs x15, fflags, x0
rem x19, x13, x17
fsqrt.d f18, f19, rtz
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.d x14, f13, rmm
csrrs x17, fflags, x0
fmsub.d f20, f13, f13, f19, rdn
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fmax.d f13, f14, f13
csrrs x16, fflags, x0
fsqrt.s f13, f20, rne
csrrs x15, fflags, x0
fmin.d f18, f14, f19
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x14, x15, x17
fmv.w.x f14, x16
csrrs x14, fflags, x0
fcvt.s.wu f14, x14, rtz
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x16
fence.i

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