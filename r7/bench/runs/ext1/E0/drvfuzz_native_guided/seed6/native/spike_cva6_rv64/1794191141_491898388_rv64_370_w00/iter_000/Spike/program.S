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
li x13, 0x9540c54ef60a041f
li x14, 0xf38ec167223b8c17
li x15, 0x4cb89c6e64d727a3
li x16, 0xe6fe400bea71ed30
li x17, 0x4a75f7c50744ee99
li x18, 0x315321dba1ca83b3
li x19, 0x91c6b7becd055b33
li x20, 0x979ab33fee33ec3
li x8, 0x33e98d99102c3868
fmv.d.x f13, x8
li x8, 0x5061f51ff5581aa
fmv.d.x f14, x8
li x8, 0xa5f83a7d85553503
fmv.d.x f15, x8
li x8, 0x6396987aa6b93c73
fmv.d.x f16, x8
li x8, 0xac15663eeccfa8ba
fmv.d.x f17, x8
li x8, 0x9cde39cb7defb5e2
fmv.d.x f18, x8
li x8, 0x74b0d819785738c3
fmv.d.x f19, x8
li x8, 0xc4220781ecbffe40
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb5bb2d76492317a8
sd x10, 0(x9)
li x10, 0x357e9b45d94e9412
sd x10, 8(x9)
li x10, 0xd3f29ebfdba7d8d1
sd x10, 16(x9)
li x10, 0x2682651433a263d
sd x10, 24(x9)
li x10, 0xd42b25d434addeb6
sd x10, 32(x9)
li x10, 0x9f6fe1684b49ae65
sd x10, 40(x9)
li x10, 0x22cda708cd17d6fb
sd x10, 48(x9)
li x10, 0x2696570faf0e1548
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -7849906868415474656
csrrs x17, mscratch, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srai x13, x18, 56
li x11, 2415919038
flw f16, 3(x11)
csrrs x13, fflags, x0
fclass.d x16, f14
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x17, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x19, x17, x19
li x11, 2415919045
c.lw x13, 8(x11)
flt.d x20, f14, f19
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x19
srliw x15, x19, 13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x13, x15, -649
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 15(x11)
fmul.d f20, f13, f20, rne
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x16
fle.s x14, f18, f18
csrrs x20, fflags, x0
srl x19, x19, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x16, fflags, x0
srlw x13, x16, x18
froundnx.d f18, f13, dyn
csrrs x15, fflags, x0
c.addi x20, 20
fence.i
c.add x18, x19
li x8, 2415919043
fsw f14, 0(x8)
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x13, 2
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, dyn
csrrs x19, fflags, x0
c.or x14, x15
c.li x18, 26
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x14, 0xfffe4
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
xor x18, x13, x18
fence.i
li x11, 2415919033
c.lw x14, 0(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x16, x13, x16
remuw x17, x20, x15
csrrwi x19, instret, 11
fround.s f18, f14, dyn
csrrs x16, fflags, x0
fsub.s f14, f19, f19, rup
csrrs x18, fflags, x0
fence.i
fle.d x16, f14, f16
csrrs x18, fflags, x0
c.sub x13, x14
fsqrt.d f19, f18, dyn
csrrs x13, fflags, x0
fminm.s f13, f13, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x15, x19, x19
fcvt.d.s f17, f17
csrrs x19, fflags, x0
fsgnj.s f19, f13, f14
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x19, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x13
fence.i
or x16, x13, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1585312350 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2229396527 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slli x13, x16, 41
fcvt.wu.d x20, f18, rup
csrrs x17, fflags, x0
li x2, 2415919037
c.ldsp x16, 0(sp)
fmv.w.x f14, x14
csrrs x19, fflags, x0
subw x13, x14, x14
flt.s x17, f18, f14
csrrs x20, fflags, x0
li x9, 2415919068
c.sw x14, 12(x9)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi16sp sp, 16
remuw x15, x14, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 14(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, -2
fence.i
fclass.d x19, f20
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f13, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x19
li x20, -3968129153495267276
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
slt x18, x17, x20
csrrwi x18, dcsr, 22
fmsub.s f14, f17, f14, f20, rdn
csrrs x16, fflags, x0
fence.i
div x17, x15, x14
fence.i
li x11, 2415919051
sw x18, 12(x11)
csrrsi x15, frm, 11
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x17, x15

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