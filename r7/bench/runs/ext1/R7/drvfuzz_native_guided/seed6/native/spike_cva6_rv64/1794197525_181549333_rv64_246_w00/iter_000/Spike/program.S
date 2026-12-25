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
li x13, 0xa387c782d3f6c848
li x14, 0xc199303c0c090aff
li x15, 0x6053e2ddea424a8f
li x16, 0x92469b1bac4eecef
li x17, 0xf8ff17ad230e746e
li x18, 0xc9018296f2b9692c
li x19, 0xc2a814cc363b9e
li x20, 0x3843cbf331ed6910
li x8, 0x6ed7f2f0854da6e2
fmv.d.x f13, x8
li x8, 0xd436f5b238da07bd
fmv.d.x f14, x8
li x8, 0x8857d6c07e0f776c
fmv.d.x f15, x8
li x8, 0x754c62979f830ce
fmv.d.x f16, x8
li x8, 0x67d7f8da91a06c44
fmv.d.x f17, x8
li x8, 0xee652d01f3024e6
fmv.d.x f18, x8
li x8, 0xe1b3c0cf82aabea3
fmv.d.x f19, x8
li x8, 0x47a5403cb1717083
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4533ed465d3e84c7
sd x10, 0(x9)
li x10, 0x1751dec6b8b5f601
sd x10, 8(x9)
li x10, 0x7d5bd393ae13eb47
sd x10, 16(x9)
li x10, 0x91f039257673e324
sd x10, 24(x9)
li x10, 0x259b624e4164bbf
sd x10, 32(x9)
li x10, 0x1565870bcaa87699
sd x10, 40(x9)
li x10, 0x1192ca215028c441
sd x10, 48(x9)
li x10, 0x7d6c93a3909230d0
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
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slliw x14, x20, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
add x14, x13, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rdn
csrrs x17, fflags, x0
c.mv x20, x15
li x2, 2415919037
c.lwsp x17, 16(sp)
flt.s x15, f20, f15
csrrs x14, fflags, x0
fclass.d x19, f14
csrrs x13, fflags, x0
c.or x14, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x15, x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.d f15, f17, f17
csrrs x17, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 2(x10)
csrrs x16, fflags, x0
c.xor x15, x14
fcvtmod.w.d x16, f16, rtz
csrrs x19, fflags, x0
xori x19, x17, 687
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 1(x11)
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x13, x15
c.lui x13, 0xffff5
lui x15, 110592
fcvt.d.lu f20, x14, dyn
csrrs x18, fflags, x0
c.lui x20, 0xc
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x13, x14
sllw x16, x16, x18
fcvt.d.wu f16, x18
csrrs x14, fflags, x0
and x19, x18, x16
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x19, x17
fminm.d f15, f16, f14
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x17
fadd.s f17, f17, f17, dyn
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x19
csrrwi x15, time, 9
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x18, x20
fence.i
fli.s f13, 0.5
csrrs x13, fflags, x0
fli.d f20, 1.75
csrrs x20, fflags, x0
li x12, 2415919061
fsw f15, 10(x12)
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x15
fmul.s f19, f15, f15, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x18, f18, f16
csrrs x13, fflags, x0
csrrwi x16, mcause, 9
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x15, x15
li x12, 2415919038
lb x18, 11(x12)
remu x14, x15, x15
fsgnjx.d f14, f16, f20
csrrs x17, fflags, x0
flt.s x20, f20, f19
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x16, x19, x19
remu x16, x14, x16
c.sub x13, x14
divw x20, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x16, x17
fmaxm.s f13, f19, f15
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x10)
li x2, 2415919070
c.lwsp x19, 12(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x19, fflags, x0
fence.i
c.subw x15, x13
fence.tso
li x19, 1903738335808223791
csrrc x19, dscratch1, x19
li x9, 2415919070
fld f15, 8(x9)
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x20
mulw x15, x20, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, -31
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x19, x16
fence.i
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x17, x18
fnmadd.s f18, f18, f18, f20, rup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, dyn
csrrs x20, fflags, x0
sub x17, x20, x20
li x2, 2415919069
c.lwsp x18, 12(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2693155346 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup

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