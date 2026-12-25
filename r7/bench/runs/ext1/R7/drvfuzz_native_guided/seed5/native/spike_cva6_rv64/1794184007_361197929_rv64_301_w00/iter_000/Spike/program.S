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
li x13, 0xd9d071e6cbf767d8
li x14, 0xeee19b9a9dc67b3
li x15, 0x41d914d2b77d888f
li x16, 0xb3ccfe49fba1401c
li x17, 0x9a33c18efcbd2f30
li x18, 0xa288511e6bea33a8
li x19, 0x830d87b266ed2891
li x20, 0xcd3dddc6901dd37
li x8, 0x9ce51d21e38d14d9
fmv.d.x f13, x8
li x8, 0xf943a0ac93d61103
fmv.d.x f14, x8
li x8, 0x1e83376671576048
fmv.d.x f15, x8
li x8, 0x24253c86952c5f0e
fmv.d.x f16, x8
li x8, 0x755e6d8c5d246190
fmv.d.x f17, x8
li x8, 0x2a31b695e00308f9
fmv.d.x f18, x8
li x8, 0x65c3b97a2aacd3b5
fmv.d.x f19, x8
li x8, 0x115595f498c72bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd272d88d4a0626a2
sd x10, 0(x9)
li x10, 0x718fa25af93506ba
sd x10, 8(x9)
li x10, 0x3847982283fa308b
sd x10, 16(x9)
li x10, 0x1e7519bb6e10319
sd x10, 24(x9)
li x10, 0x7173ddd25adffb71
sd x10, 32(x9)
li x10, 0xc9a3b0645b45e2dc
sd x10, 40(x9)
li x10, 0x5c5f0529d8c9d6b8
sd x10, 48(x9)
li x10, 0x1905787a5dbbea58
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
fsqrt.s f19, f20, rne
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x20
lui x17, 196608
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x15, x17, x17
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x14
flt.d x18, f15, f13
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f14, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvtmod.w.d x13, f14, rtz
csrrs x16, fflags, x0
sub x13, x17, x13
fsgnjx.s f15, f19, f19
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
csrrci x18, dscratch0, 26
mulw x16, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919065
c.ldsp x15, 16(sp)
fminm.s f20, f13, f18
csrrs x17, fflags, x0
fsgnjx.s f19, f13, f16
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f14, f19, f20
csrrs x15, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rtz
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
or x14, x18, x18
c.andi x13, -11
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
fence.i
remu x16, x17, x18
c.ebreak
fcvt.d.w f17, x19
csrrs x18, fflags, x0
li x11, 2415919057
c.sd x13, 0(x11)
remw x16, x15, x18
fnmsub.d f19, f19, f14, f14, rdn
csrrs x13, fflags, x0
fnmsub.s f14, f17, f14, f14, rne
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
addi x15, x16, 82
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, rdn
csrrs x20, fflags, x0
fmul.d f18, f18, f19, rmm
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x14, 4
csrrw x17, fflags, x14
c.subw x14, x14
fmul.d f16, f15, f13, dyn
csrrs x14, fflags, x0
divw x15, x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 48631481380973521 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7838036262616395854 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 0(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -23
sltu x19, x19, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x20, f15, f13
csrrs x20, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 14(x11)
c.srai x13, 55
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9022416430503415476
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval2, x18
mul x16, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
subw x14, x19, x17
li x8, 2415919072
c.sd x15, 16(x8)
c.slli x19, 16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x14, x13
fmsub.d f16, f13, f18, f16, rtz
csrrs x14, fflags, x0
divu x15, x14, x14
fsub.d f14, f20, f15, dyn
csrrs x13, fflags, x0
fcvt.wu.s x17, f14, rmm
csrrs x19, fflags, x0
fadd.s f13, f18, f18, dyn
csrrs x14, fflags, x0
rem x18, x15, x19
fence.i
xori x17, x20, -1693
fence.i
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 13(x8)
srliw x16, x13, 27
c.slli x18, 4
sltu x20, x14, x16
c.nop
li x8, 2415919057
lhu x16, 7(x8)
fsqrt.s f17, f16, dyn
csrrs x16, fflags, x0
mulw x13, x19, x19
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 3(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x19, x15, x17
li x10, 2415919043
c.sw x15, 0(x10)
fmin.d f15, f17, f19
csrrs x15, fflags, x0
fmv.d.x f17, x14
csrrs x18, fflags, x0
fadd.d f20, f20, f20, rtz
csrrs x13, fflags, x0
fsgnj.d f17, f18, f19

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